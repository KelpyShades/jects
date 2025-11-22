import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jects/core/Widgets/elevated_button.dart';
import 'package:jects/core/error_handling/error_handler.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/core/utils.dart';
import 'package:jects/features/projects/data/models/model.dart';
import 'package:jects/features/projects/logic/provider.dart';

class Step6 extends ConsumerStatefulWidget {
  const Step6({super.key});

  @override
  ConsumerState<Step6> createState() => _Step6State();
}

class _Step6State extends ConsumerState<Step6> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final projectForm = ref.watch(projectFormProvider);

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 30,
        children: [
          Text(
            'Let\'s\nfinish it!',
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          Row(
            spacing: 10,
            children: [1, 2, 3, 4, 5, 6]
                .map(
                  (e) => Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: projectForm.step >= e
                          ? AppColors.black
                          : AppColors.offWhite,
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                )
                .toList(),
          ),
          Column(
            spacing: 15,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Status',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.start,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _statusOptionCard(ProjectStatus.completed),
                  _statusOptionCard(ProjectStatus.inProgress),
                  _statusOptionCard(ProjectStatus.archived),
                ],
              ),
            ],
          ),
          Column(
            spacing: 15,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Category',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.start,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _categoryOptionCard(ProjectCategory.mobile),
                  _categoryOptionCard(ProjectCategory.web),
                  _categoryOptionCard(
                    ProjectCategory.crossPlatform,
                    width: 150,
                  ),
                  _categoryOptionCard(ProjectCategory.web3),
                  _categoryOptionCard(ProjectCategory.other),
                ],
              ),
            ],
          ),

          // Featured Toggle
          Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Do you want to make it featured?',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                'These projects will be used for your portfolio',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
              ),
              Switch(
                trackOutlineColor: WidgetStateProperty.all(AppColors.grey),
                activeTrackColor: AppColors.grey,
                inactiveTrackColor: AppColors.offWhite,
                inactiveThumbColor: AppColors.grey,
                activeThumbColor: AppColors.black,
                value: projectForm.project.isFeatured,
                onChanged: (value) {
                  ref
                      .read(projectFormProvider.notifier)
                      .updateProject(
                        projectForm.project.copyWith(isFeatured: value),
                      );
                },
              ),
            ],
          ),
          CustomElevatedButton(
            onPressed: () async {
              if (!_formKey.currentState!.validate()) return;
              // _formKey.currentState!.save();
              await ref
                  .read(projectNotifier.notifier)
                  .createProject(projectForm.project)
                  .catchAsyncError(
                    'Failed to create project',
                    'Project created successfully',
                    context,
                  );

              if (context.mounted) {
                context.pop();
              }
            },
            text: 'Create Project',
          ),
          CustomElevatedButton(
            onPressed: () =>
                ref.read(projectFormProvider.notifier).previousStep(),
            text: 'Previous',
            color: AppColors.offWhite,
            textColor: AppColors.black,
          ),
        ],
      ),
    );
  }

  Widget _statusOptionCard(ProjectStatus status) {
    final projectForm = ref.watch(projectFormProvider);
    return GestureDetector(
      onTap: () {
        ref
            .read(projectFormProvider.notifier)
            .updateProject(projectForm.project.copyWith(status: status));
      },
      child: Container(
        width: 125,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: projectForm.project.status == status
              ? AppColors.black
              : AppColors.offWhite,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            status.name.capitalize(),
            style: TextStyle(
              color: projectForm.project.status == status
                  ? AppColors.white
                  : AppColors.black,
            ),
          ),
        ),
      ),
    );
  }

  Widget _categoryOptionCard(ProjectCategory category, {double width = 100}) {
    final projectForm = ref.watch(projectFormProvider);
    return GestureDetector(
      onTap: () {
        ref
            .read(projectFormProvider.notifier)
            .updateProject(projectForm.project.copyWith(category: category));
      },
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: projectForm.project.category == category
              ? AppColors.black
              : AppColors.offWhite,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            category.name.capitalize(),
            style: TextStyle(
              color: projectForm.project.category == category
                  ? AppColors.white
                  : AppColors.black,
            ),
          ),
        ),
      ),
    );
  }
}



// step 5
//     DateTime? startDate,
//     DateTime? endDate,
//     required ProjectStatus status,
//     required ProjectCategory category,
//     @Default(false) bool isFeatured,
//   })