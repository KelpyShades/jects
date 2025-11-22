import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jects/core/Widgets/elevated_button.dart';
import 'package:jects/core/Widgets/text_form_field.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/features/projects/logic/provider.dart';

class Step4 extends ConsumerStatefulWidget {
  const Step4({super.key});

  @override
  ConsumerState<Step4> createState() => _Step4State();
}

class _Step4State extends ConsumerState<Step4> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController urlController = TextEditingController();
  final TextEditingController githubController = TextEditingController();
  final TextEditingController technologiesController = TextEditingController();
  final TextEditingController toolsController = TextEditingController();
  bool _controllersInitialized = false;
  @override
  void dispose() {
    urlController.dispose();
    githubController.dispose();
    technologiesController.dispose();
    toolsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final projectForm = ref.watch(projectFormProvider);

    if (!_controllersInitialized) {
      urlController.text = projectForm.project.url ?? '';
      githubController.text = projectForm.project.github ?? '';
      technologiesController.text = projectForm.project.technologies.join(',');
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
            'Just a few\nmore details!',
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
            labelText: 'Project URL (optional)',
            prefixIcon: Icons.title,
            isPassword: false,
            fillColor: AppColors.offWhite,
            filled: true,
            isObscured: false,
            borderColor: Colors.transparent,
            validator: (value) => null,
            controller: urlController,
          ),
          CustomTextFormField(
            labelText: 'Github URL (optional)',
            prefixIcon: Icons.title,
            isPassword: false,
            fillColor: AppColors.offWhite,
            filled: true,
            isObscured: false,
            borderColor: Colors.transparent,
            validator: (value) => null,
            controller: githubController,
          ),
          CustomTextFormField(
            labelText: 'Technologies used (comma separated)',
            prefixIcon: Icons.title,
            isPassword: false,
            fillColor: AppColors.offWhite,
            filled: true,
            isObscured: false,
            borderColor: Colors.transparent,
            validator: (value) => value != null && value.isNotEmpty
                ? null
                : 'Technologies are required',
            controller: technologiesController,
          ),
          CustomElevatedButton(
            onPressed: () {
              if (!_formKey.currentState!.validate()) return;
              ref
                  .read(projectFormProvider.notifier)
                  .updateProject(
                    projectForm.project.copyWith(
                      url: urlController.text,
                      github: githubController.text,
                      technologies: technologiesController.text.split(','),
                    ),
                  );
              ref.read(projectFormProvider.notifier).nextStep();
            },
            text: 'Next',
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
}
