import 'dart:io';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jects/core/Widgets/text_form_field.dart';
import 'package:jects/core/error_handling/error_handler.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/core/utils.dart';
import 'package:jects/features/projects/data/models/model.dart';
import 'package:jects/features/projects/logic/provider.dart';
import 'package:jects/features/projects/views/widgets/project_card.dart';

class UpdateProjectScreen extends ConsumerStatefulWidget {
  final String projectId;
  const UpdateProjectScreen({super.key, required this.projectId});

  @override
  ConsumerState<UpdateProjectScreen> createState() =>
      _UpdateProjectScreenState();
}

class _UpdateProjectScreenState extends ConsumerState<UpdateProjectScreen> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _featuresController;
  late TextEditingController _urlController;
  late TextEditingController _githubController;
  late TextEditingController _technologiesController;
  late TextEditingController _teamController;
  late TextEditingController _roleController;
  late TextEditingController _impactController;

  bool _isLoading = false;
  bool _controllersInitialized = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _nameController = TextEditingController();
    _descriptionController = TextEditingController();
    _featuresController = TextEditingController();
    _urlController = TextEditingController();
    _githubController = TextEditingController();
    _technologiesController = TextEditingController();
    _teamController = TextEditingController();
    _roleController = TextEditingController();
    _impactController = TextEditingController();
  }

  void _populateFromProject(Project project) {
    if (_controllersInitialized) return;
    _nameController.text = project.name;
    _descriptionController.text = project.description;
    _featuresController.text = project.keyFeatures?.join(',') ?? '';
    _urlController.text = project.url ?? '';
    _githubController.text = project.github ?? '';
    _technologiesController.text = project.technologies.join(',');
    _teamController.text = project.team;
    _roleController.text = project.role;
    _impactController.text = project.impact ?? '';
    _controllersInitialized = true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _featuresController.dispose();
    _urlController.dispose();
    _githubController.dispose();
    _technologiesController.dispose();
    _teamController.dispose();
    _roleController.dispose();
    _impactController.dispose();
    super.dispose();
  }

  Future<void> _saveProject() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // Build updated project

      ref
          .read(updateProjectProvider.notifier)
          .setUpdateProjectValues(
            name: _nameController.text.trim(),
            description: _descriptionController.text.trim(),
            keyFeatures: _featuresController.text.trim().isEmpty
                ? []
                : _featuresController.text
                      .trim()
                      .split(',')
                      .map((e) => e.trim())
                      .toList(),
            url: _urlController.text.trim().isEmpty
                ? ''
                : _urlController.text.trim(),
            github: _githubController.text.trim().isEmpty
                ? ''
                : _githubController.text.trim(),
            technologies:
                _technologiesController.text
                    .trim()
                    .split(',')
                    .map((e) => e.trim())
                    .toList()
                    .isEmpty
                ? []
                : _technologiesController.text
                      .trim()
                      .split(',')
                      .map((e) => e.trim())
                      .toList(),
            team: _teamController.text.trim(),
            role: _roleController.text.trim(),
            impact: _impactController.text.trim().isEmpty
                ? ''
                : _impactController.text.trim(),
          );

      // Upload hero image if changed
      if (ref.read(updateProjectProvider.notifier).heroImageChanged) {
        await ref
            .read(projectNotifier.notifier)
            .uploadHeroImage(
              ref.read(updateProjectProvider).heroImage,
              widget.projectId,
            )
            .catchAsyncError('Failed to upload hero image', null, context);
      }

      // Delete removed gallery images
      final deletedGalleryUrls = ref
          .read(updateProjectProvider.notifier)
          .deletedGalleryUrls;
      if (deletedGalleryUrls.isNotEmpty) {
        for (final url in deletedGalleryUrls) {
          if (!mounted) return;
          await ref
              .read(projectNotifier.notifier)
              .deleteGalleryImage(url, widget.projectId)
              .catchAsyncError('Failed to delete gallery image', null, context);
        }
      }

      // Upload new gallery images (local paths only)
      final newGalleryImages = ref
          .read(updateProjectProvider)
          .gallery
          .where(
            (img) => !img.startsWith('http://') && !img.startsWith('https://'),
          )
          .toList();
      if (newGalleryImages.isNotEmpty) {
        if (!mounted) return;
        await ref
            .read(projectNotifier.notifier)
            .uploadGalleryImages(newGalleryImages, widget.projectId)
            .catchAsyncError('Failed to upload gallery images', null, context);
      }

      // Update project
      if (!mounted) return;
      await ref
          .read(updateProjectProvider.notifier)
          .updateProject(ref.read(updateProjectProvider))
          .catchAsyncError(
            'Failed to update project',
            'Project updated successfully',
            context,
          );

      if (mounted) {
        context.pop();
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _deleteProject() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Project'),
        content: const Text(
          'Are you sure you want to delete this project? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isLoading = true);

    try {
      if (!mounted) return;
      await ref
          .read(projectNotifier.notifier)
          .deleteProject(widget.projectId)
          .catchAsyncError(
            'Failed to delete project',
            'Project deleted successfully',
            context,
          );

      if (mounted) {
        context.go('/home');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildDatePicker({
    required String label,
    required DateTime? value,
    required Function(DateTime?) onChanged,
    String? Function(DateTime?)? validator,
  }) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        FormField<DateTime?>(
          autovalidateMode: AutovalidateMode.onUserInteraction,
          initialValue: value,
          validator: validator,
          builder: (field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        content: SizedBox(
                          width: 400,
                          height: 300,
                          child: CalendarDatePicker2(
                            config: CalendarDatePicker2Config(
                              calendarType: CalendarDatePicker2Type.single,
                              disableVibration: true,
                              currentDate: DateTime.now(),
                              calendarViewMode: CalendarDatePicker2Mode.day,
                              useAbbrLabelForMonthModePicker: true,
                              centerAlignModePicker: true,
                              selectedDayTextStyle: const TextStyle(
                                color: AppColors.white,
                              ),
                              selectedMonthTextStyle: const TextStyle(
                                color: AppColors.white,
                              ),
                              selectedYearTextStyle: const TextStyle(
                                color: AppColors.white,
                              ),
                            ),
                            value: field.value != null ? [field.value!] : [],
                            onValueChanged: (dates) {
                              if (dates.isNotEmpty) {
                                field.didChange(dates.first);
                                onChanged(dates.first);
                              }
                              // Unfocus to prevent focus returning to text fields
                              FocusScope.of(context).unfocus();
                              context.pop();
                            },
                          ),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 150,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.offWhite,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Center(
                      child: Text(
                        field.value?.formatDate() ?? 'Select Date',
                        style: const TextStyle(
                          color: AppColors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                if (field.hasError)
                  Padding(
                    padding: const EdgeInsets.only(top: 4, left: 4),
                    child: Text(
                      field.errorText ?? '',
                      style: const TextStyle(
                        color: AppColors.red,
                        fontSize: 12,
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildStatusCard(ProjectStatus status) {
    final updatedProject = ref.watch(updateProjectProvider);
    return GestureDetector(
      onTap: () {
        ref.read(updateProjectProvider.notifier).setState = updatedProject
            .copyWith(status: status);
      },
      child: Container(
        width: 125,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: updatedProject.status == status
              ? AppColors.black
              : AppColors.offWhite,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            status.name.capitalize(),
            style: TextStyle(
              color: updatedProject.status == status
                  ? AppColors.white
                  : AppColors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(ProjectCategory category, {double width = 100}) {
    final updatedProject = ref.watch(updateProjectProvider);
    return GestureDetector(
      onTap: () {
        ref.read(updateProjectProvider.notifier).setState = updatedProject
            .copyWith(category: category);
      },
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: updatedProject.category == category
              ? AppColors.black
              : AppColors.offWhite,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            category.name.capitalize(),
            style: TextStyle(
              color: updatedProject.category == category
                  ? AppColors.white
                  : AppColors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGalleryImageCard(String image, int index) {
    final isNetworkImage = kIsWeb
        ? (image.startsWith('http://') ||
              image.startsWith('https://') ||
              image.startsWith('blob:'))
        : (image.startsWith('http://') || image.startsWith('https://'));

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Stack(
        fit: StackFit.expand,
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.offWhite,
              borderRadius: BorderRadius.circular(10),
            ),
            child: image.isNotEmpty
                ? isNetworkImage
                      ? Image.network(image, fit: BoxFit.cover)
                      : Image.file(File(image), fit: BoxFit.cover)
                : const SizedBox(),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 5,
              children: [
                GestureDetector(
                  onTap: () => ref
                      .read(updateProjectProvider.notifier)
                      .deleteUpdateGalleryImage(index),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.black.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.delete_rounded,
                      color: AppColors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final projects = ref.watch(projectsProvider);
    final updatedProject = ref.watch(updateProjectProvider);

    return projects.when(
      data: (projectsList) {
        final project = projectsList.firstWhere(
          (p) => p.id == widget.projectId,
        );
        _populateFromProject(project);

        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: AppBar(
            leading: IconButton(
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
            ),
            toolbarHeight: 60,
            backgroundColor: Colors.transparent,
            elevation: 0,
            scrolledUnderElevation: 0,
          ),
          body: SafeArea(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 50,
                  children: [
                    // Basic Info Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20,
                      children: [
                        SizedBox(height: 50),
                        const Text(
                          'Let\'s Update Your Project',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        CustomTextFormField(
                          labelText: 'Name of your project',
                          prefixIcon: Icons.title,
                          isPassword: false,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          isObscured: false,
                          borderColor: Colors.transparent,
                          validator: (value) =>
                              value != null && value.isNotEmpty
                              ? null
                              : 'Name is required',
                          controller: _nameController,
                        ),
                        CustomTextFormField(
                          labelText: 'Describe your project',
                          prefixIcon: Icons.description,
                          isPassword: false,
                          maxLines: 5,
                          minLines: 3,
                          isObscured: false,
                          maxLength: 150,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          borderColor: Colors.transparent,
                          validator: (value) =>
                              value != null && value.isNotEmpty
                              ? null
                              : 'Description is required',
                          controller: _descriptionController,
                        ),
                        CustomTextFormField(
                          labelText:
                              'Features of your project (comma separated)',
                          prefixIcon: Icons.star,
                          isPassword: false,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          borderColor: Colors.transparent,
                          validator: (value) =>
                              value != null && value.isNotEmpty
                              ? null
                              : 'Features are required',
                          controller: _featuresController,
                          isObscured: false,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: _buildDatePicker(
                                label: 'Start Date',
                                value: updatedProject.startDate,
                                onChanged: (date) => ref
                                    .read(updateProjectProvider.notifier)
                                    .getState
                                    .copyWith(startDate: date),
                                validator: (value) {
                                  if (value == null) {
                                    return 'Start date is required';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: _buildDatePicker(
                                label: 'End Date',
                                value: updatedProject.endDate,
                                onChanged: (date) => ref
                                    .read(updateProjectProvider.notifier)
                                    .getState
                                    .copyWith(endDate: date),
                                validator: (value) {
                                  if (value == null) {
                                    return 'End date is required';
                                  }
                                  if (updatedProject.startDate != null &&
                                      value.isBefore(
                                        updatedProject.startDate!,
                                      )) {
                                    return 'Invalid End date';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // Images Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20,
                      children: [
                        const Text(
                          'Images',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Column(
                          spacing: 15,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Hero Image',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            GestureDetector(
                              onTap: () async {
                                await ref
                                    .read(updateProjectProvider.notifier)
                                    .pickUpdateHeroImage();
                                // Unfocus to prevent focus returning to text fields
                                if (!context.mounted) return;
                                FocusScope.of(context).unfocus();
                              },
                              child: SizedBox(
                                height: 450,
                                width: double.infinity,
                                child: ProjectCard(
                                  totalProjects: 0,
                                  project: Project(
                                    id: '',
                                    name: project.name,
                                    description: project.description,
                                    heroImage: updatedProject.heroImage,
                                    gallery: [],
                                    technologies: [],
                                    team: project.team,
                                    role: project.role,
                                    status: project.status,
                                    category: project.category,
                                  ),
                                  index: 0,
                                  isPreview: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Column(
                          spacing: 15,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Gallery Images',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            updatedProject.gallery.isEmpty
                                ? GestureDetector(
                                    onTap: () async {
                                      await ref
                                          .read(updateProjectProvider.notifier)
                                          .pickUpdateGalleryImages();
                                      // Unfocus to prevent focus returning to text fields
                                      if (!context.mounted) return;
                                      FocusScope.of(context).unfocus();
                                    },
                                    child: Container(
                                      height: 200,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: AppColors.offWhite,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        spacing: 10,
                                        children: [
                                          const Icon(
                                            CupertinoIcons.photo,
                                            color: AppColors.black,
                                            size: 36,
                                          ),
                                          const Text(
                                            'Tap to add gallery images',
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : GridView.count(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    crossAxisCount: 2,
                                    childAspectRatio: 1,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    children: [
                                      ...updatedProject.gallery
                                          .asMap()
                                          .entries
                                          .map(
                                            (entry) => _buildGalleryImageCard(
                                              entry.value,
                                              entry.key,
                                            ),
                                          ),
                                      GestureDetector(
                                        onTap: () async {
                                          await ref
                                              .read(
                                                updateProjectProvider.notifier,
                                              )
                                              .pickUpdateGalleryImages();
                                          // Unfocus to prevent focus returning to text fields
                                          if (!context.mounted) return;
                                          FocusScope.of(context).unfocus();
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.offWhite,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: const Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            spacing: 10,
                                            children: [
                                              Icon(
                                                Icons.add,
                                                color: AppColors.black,
                                                size: 36,
                                              ),
                                              Text(
                                                'Add more',
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                          ],
                        ),
                      ],
                    ),

                    // Links & Technologies Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20,
                      children: [
                        const Text(
                          'Links & Technologies',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        CustomTextFormField(
                          labelText: 'Project URL (optional)',
                          prefixIcon: Icons.link,
                          isPassword: false,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          isObscured: false,
                          borderColor: Colors.transparent,
                          validator: (value) => null,
                          controller: _urlController,
                        ),
                        CustomTextFormField(
                          labelText: 'Github URL (optional)',
                          prefixIcon: Icons.code,
                          isPassword: false,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          isObscured: false,
                          borderColor: Colors.transparent,
                          validator: (value) => null,
                          controller: _githubController,
                        ),
                        CustomTextFormField(
                          labelText: 'Technologies used (comma separated)',
                          prefixIcon: Icons.build,
                          isPassword: false,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          isObscured: false,
                          borderColor: Colors.transparent,
                          validator: (value) =>
                              value != null && value.isNotEmpty
                              ? null
                              : 'Technologies are required',
                          controller: _technologiesController,
                        ),
                      ],
                    ),

                    // Team & Impact Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20,
                      children: [
                        const Text(
                          'Team & Impact',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        CustomTextFormField(
                          labelText: 'Team',
                          prefixIcon: Icons.people,
                          isPassword: false,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          isObscured: false,
                          borderColor: Colors.transparent,
                          validator: (value) =>
                              value != null && value.isNotEmpty
                              ? null
                              : 'Team is required',
                          controller: _teamController,
                        ),
                        CustomTextFormField(
                          labelText: 'Role',
                          prefixIcon: Icons.person,
                          isPassword: false,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          isObscured: false,
                          borderColor: Colors.transparent,
                          validator: (value) =>
                              value != null && value.isNotEmpty
                              ? null
                              : 'Role is required',
                          controller: _roleController,
                        ),
                        CustomTextFormField(
                          labelText: 'Impact',
                          prefixIcon: Icons.trending_up,
                          isPassword: false,
                          fillColor: AppColors.offWhite,
                          filled: true,
                          isObscured: false,
                          borderColor: Colors.transparent,
                          validator: (value) =>
                              value != null && value.isNotEmpty
                              ? null
                              : 'Impact is required',
                          controller: _impactController,
                        ),
                      ],
                    ),

                    // Status & Category Section
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 20,
                      children: [
                        const Text(
                          'Status & Category',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Column(
                          spacing: 15,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Status',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                _buildStatusCard(ProjectStatus.completed),
                                _buildStatusCard(ProjectStatus.inProgress),
                                _buildStatusCard(ProjectStatus.archived),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          spacing: 15,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Category',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: [
                                _buildCategoryCard(ProjectCategory.mobile),
                                _buildCategoryCard(ProjectCategory.web),
                                _buildCategoryCard(
                                  ProjectCategory.crossPlatform,
                                  width: 150,
                                ),
                                _buildCategoryCard(ProjectCategory.web3),
                                _buildCategoryCard(ProjectCategory.other),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          spacing: 10,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Do you want to make it featured?',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'These projects will be used for your portfolio',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Switch(
                              trackOutlineColor: WidgetStateProperty.all(
                                AppColors.grey,
                              ),
                              activeTrackColor: AppColors.grey,
                              inactiveTrackColor: AppColors.offWhite,
                              inactiveThumbColor: AppColors.grey,
                              activeThumbColor: AppColors.black,
                              value: updatedProject.isFeatured,
                              onChanged: (value) =>
                                  ref
                                      .read(updateProjectProvider.notifier)
                                      .setState = updatedProject.copyWith(
                                    isFeatured: value,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 100), // Space for FABs
                  ],
                ),
              ),
            ),
          ),
          floatingActionButton: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              FloatingActionButton(
                onPressed: _isLoading ? null : _deleteProject,
                backgroundColor: AppColors.red,
                heroTag: 'delete',
                child: const Icon(Icons.delete, color: AppColors.white),
              ),
              const SizedBox(height: 16),
              FloatingActionButton(
                onPressed: _isLoading ? null : _saveProject,
                backgroundColor: AppColors.black,
                heroTag: 'save',
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.white,
                          ),
                        ),
                      )
                    : const Icon(Icons.save, color: AppColors.white),
              ),
            ],
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (error, stackTrace) =>
          Scaffold(body: Center(child: Text('Error loading project: $error'))),
    );
  }
}
