import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jects/core/Widgets/elevated_button.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/features/projects/data/models/model.dart';
import 'package:jects/features/projects/logic/provider.dart';
import 'package:jects/features/projects/views/widgets/project_card.dart';

class Step2 extends ConsumerStatefulWidget {
  const Step2({super.key});

  @override
  ConsumerState<Step2> createState() => _Step2State();
}

class _Step2State extends ConsumerState<Step2> {
  @override
  Widget build(BuildContext context) {
    final projectForm = ref.watch(projectFormProvider);
    return Column(
      mainAxisSize: MainAxisSize.max,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 20,
      children: [
        Text(
          'Make it\nlively!',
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
        // Select hero image
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            spacing: 15,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hero Image',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 400,
                width: double.infinity,
                child: GestureDetector(
                  onTap: () async {
                    final picker = ImagePicker();
                    final XFile? image = await picker.pickImage(
                      source: ImageSource.gallery,
                      imageQuality: 100,
                    );
                    if (image != null) {
                      ref
                          .read(projectFormProvider.notifier)
                          .updateProject(
                            projectForm.project.copyWith(heroImage: image.path),
                          );
                    }
                    // Unfocus to prevent focus returning to text fields
                    if (!context.mounted) return;
                    FocusScope.of(context).unfocus();
                  },
                  child: ProjectCard(
                    totalProjects: 0,
                    project: Project(
                      id: '',
                      name: 'Tap To Set Your Hero',
                      description: 'Preview your hero image for the project',
                      heroImage: projectForm.project.heroImage,
                      gallery: [],
                      technologies: [],
                      team: 'Solo Dev',
                      role: 'FullStack',
                      status: ProjectStatus.completed,
                      category: ProjectCategory.mobile,
                    ),
                    index: 0,
                    isPreview: true,
                  ),
                ),
              ),
            ],
          ),
        ),
        // Add gallery images
        CustomElevatedButton(
          onPressed: () => ref.read(projectFormProvider.notifier).nextStep(),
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
    );
  }
}
