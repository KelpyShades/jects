import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jects/core/Widgets/elevated_button.dart';
import 'package:jects/core/Widgets/text_form_field.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/features/projects/logic/provider.dart';

class Step5 extends ConsumerStatefulWidget {
  const Step5({super.key});

  @override
  ConsumerState<Step5> createState() => _Step5State();
}

class _Step5State extends ConsumerState<Step5> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController teamController = TextEditingController();
  final TextEditingController roleController = TextEditingController();
  final TextEditingController impactController = TextEditingController();
  bool _controllersInitialized = false;
  @override
  void dispose() {
    teamController.dispose();
    roleController.dispose();
    impactController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final projectForm = ref.watch(projectFormProvider);

    if (!_controllersInitialized) {
      teamController.text = projectForm.project.team;
      roleController.text = projectForm.project.role;
      impactController.text = projectForm.project.impact ?? '';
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
            'Almost\nDone!',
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
            labelText: 'Team',
            prefixIcon: Icons.title,
            isPassword: false,
            fillColor: AppColors.offWhite,
            filled: true,
            isObscured: false,
            borderColor: Colors.transparent,
            validator: (value) =>
                value != null && value.isNotEmpty ? null : 'Team is required',
            controller: teamController,
          ),
          CustomTextFormField(
            labelText: 'Role',
            prefixIcon: Icons.title,
            isPassword: false,
            fillColor: AppColors.offWhite,
            filled: true,
            isObscured: false,
            borderColor: Colors.transparent,
            validator: (value) =>
                value != null && value.isNotEmpty ? null : 'Role is required',
            controller: roleController,
          ),
          CustomTextFormField(
            labelText: 'Impact',
            prefixIcon: Icons.title,
            isPassword: false,
            fillColor: AppColors.offWhite,
            filled: true,
            isObscured: false,
            borderColor: Colors.transparent,
            validator: (value) =>
                value != null && value.isNotEmpty ? null : 'Impact is required',
            controller: impactController,
          ),
          CustomElevatedButton(
            onPressed: () {
              if (!_formKey.currentState!.validate()) return;
              ref
                  .read(projectFormProvider.notifier)
                  .updateProject(
                    projectForm.project.copyWith(
                      team: teamController.text,
                      role: roleController.text,
                      impact: impactController.text,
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
