import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jects/core/Widgets/elevated_button.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/features/projects/logic/provider.dart';

class Step3 extends ConsumerStatefulWidget {
  const Step3({super.key});

  @override
  ConsumerState<Step3> createState() => _Step3State();
}

class _Step3State extends ConsumerState<Step3> {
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
          'Make it\neven more\nlively!',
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
              'Select your images',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 400,
              width: double.infinity,
              child: projectForm.project.gallery.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(50),
                      child: GestureDetector(
                        onTap: () async {
                          final picker = ImagePicker();
                          List<XFile> images = await picker.pickMultiImage(
                            imageQuality: 100,
                          );
                          if (images.isNotEmpty) {
                            ref
                                .read(projectFormProvider.notifier)
                                .updateProject(
                                  projectForm.project.copyWith(
                                    gallery: images.map((e) => e.path).toList(),
                                  ),
                                );
                          }
                          // Unfocus to prevent focus returning to text fields
                          if (!context.mounted) return;
                          FocusScope.of(context).unfocus();
                        },
                        child: _galleryImageCard('', 0),
                      ),
                    )
                  : GridView.count(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisCount: 2,
                      childAspectRatio: 1,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      children: [
                        ...projectForm.project.gallery.asMap().entries.map(
                          (entry) => _galleryImageCard(entry.value, entry.key),
                        ),
                        GestureDetector(
                          onTap: () async {
                            final picker = ImagePicker();
                            List<XFile> images = await picker.pickMultiImage(
                              imageQuality: 100,
                            );
                            if (images.isNotEmpty) {
                              ref
                                  .read(projectFormProvider.notifier)
                                  .updateProject(
                                    projectForm.project.copyWith(
                                      gallery: [
                                        ...projectForm.project.gallery,
                                        ...images.map((e) => e.path),
                                      ],
                                    ),
                                  );
                            }
                            // Unfocus to prevent focus returning to text fields
                            if (!context.mounted) return;
                            FocusScope.of(context).unfocus();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.offWhite,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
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
            ),
          ],
        ),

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

  Widget _galleryImageCard(String image, int index) {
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
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    spacing: 10,
                    children: [
                      Icon(
                        CupertinoIcons.photo,
                        color: AppColors.black,
                        size: 36,
                      ),
                      Text(
                        'Tap to select your images',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
          ),
          if (image.isNotEmpty)
            Positioned(
              top: 10,
              right: 10,
              child: GestureDetector(
                onTap: () => ref
                    .read(projectFormProvider.notifier)
                    .deleteGalleryImage(index),
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.black,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.delete_rounded,
                    color: AppColors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
