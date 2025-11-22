import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jects/core/Widgets/date_picker.dart';
import 'package:jects/core/Widgets/elevated_button.dart';
import 'package:jects/core/Widgets/text_form_field.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/features/projects/logic/provider.dart';

class Step1 extends ConsumerStatefulWidget {
  const Step1({super.key});

  @override
  ConsumerState<Step1> createState() => _Step1State();
}

class _Step1State extends ConsumerState<Step1> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController featuresController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _controllersInitialized = false;
  @override
  void dispose() {
    nameController.dispose();
    descriptionController.dispose();
    featuresController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final projectForm = ref.watch(projectFormProvider);

    if (!_controllersInitialized) {
      nameController.text = projectForm.project.name;
      descriptionController.text = projectForm.project.description;
      featuresController.text =
          projectForm.project.keyFeatures?.join(',') ?? '';
      _controllersInitialized = true;
    }

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 30,
        children: [
          Text(
            'Let\'s add\nyour project!',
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
          CustomTextFormField(
            labelText: 'Name of your project',
            prefixIcon: Icons.title,
            isPassword: false,
            fillColor: AppColors.offWhite,
            filled: true,
            isObscured: false,
            borderColor: Colors.transparent,
            validator: (value) =>
                value != null && value.isNotEmpty ? null : 'Name is required',
            controller: nameController,
          ),
          CustomTextFormField(
            labelText: 'Describe your project',
            prefixIcon: Icons.title,
            isPassword: false,
            maxLines: 5,
            minLines: 3,
            isObscured: false,
            maxLength: 150,
            fillColor: AppColors.offWhite,
            filled: true,
            borderColor: Colors.transparent,
            validator: (value) => value != null && value.isNotEmpty
                ? null
                : 'Description is required',
            controller: descriptionController,
          ),
          CustomTextFormField(
            labelText: 'Features of your project (comma separated)',
            prefixIcon: Icons.title,
            isPassword: false,
            fillColor: AppColors.offWhite,
            filled: true,

            borderColor: Colors.transparent,
            validator: (value) => value != null && value.isNotEmpty
                ? null
                : 'Features are required',
            controller: featuresController,
            isObscured: false,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Start Date',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  CustomDatePicker(
                    startOrEnd: 'start',
                    validator: (value) {
                      if (value == null) {
                        return 'Start date is required';
                      }
                      return null;
                    },
                  ),
                ],
              ),
              Column(
                spacing: 10,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'End Date',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  CustomDatePicker(
                    startOrEnd: 'end',
                    startDate: projectForm.project.startDate,
                    validator: (value) {
                      if (value == null) {
                        return 'End date is required';
                      }
                      final startDate = projectForm.project.startDate;
                      if (startDate != null && value.isBefore(startDate)) {
                        return 'Invalid End date';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ],
          ),
          CustomElevatedButton(
            onPressed: () {
              if (!_formKey.currentState!.validate()) return;
              // _formKey.currentState!.save();
              ref
                  .read(projectFormProvider.notifier)
                  .updateProject(
                    projectForm.project.copyWith(
                      name: nameController.text,
                      description: descriptionController.text,
                      keyFeatures: featuresController.text.split(','),
                    ),
                  );
              ref.read(projectFormProvider.notifier).nextStep();
            },
            text: 'Next',
          ),
          CustomElevatedButton(
            onPressed: () {
              nameController.clear();
              descriptionController.clear();
              featuresController.clear();
              ref.read(projectFormProvider.notifier).resetForm();
            },
            text: 'Reset',
            color: AppColors.offWhite,
            textColor: AppColors.black,
          ),
        ],
      ),
    );
  }
}
