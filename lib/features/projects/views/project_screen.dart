import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_image_viewer/easy_image_viewer.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:jects/core/Widgets/elevated_button.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/core/utils.dart';
import 'package:jects/features/projects/data/models/model.dart';
import 'package:jects/features/projects/logic/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectScreen extends ConsumerStatefulWidget {
  final String projectId;
  const ProjectScreen({super.key, required this.projectId});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProjectScreenState();
}

class _ProjectScreenState extends ConsumerState<ProjectScreen> {
  @override
  Widget build(BuildContext context) {
    final projects = ref.watch(projectsProvider);
    final project = projects.value?.firstWhere(
      (project) => project.id == widget.projectId,
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                  minWidth: constraints.maxWidth,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    spacing: 10,
                    children: [
                      // hero image
                      Stack(
                        children: [
                          Image.network(
                            project?.heroImage ?? '',
                            fit: BoxFit.cover,
                            height: 400,
                            width: double.infinity,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                'assets/images/placeholder.png',
                                fit: BoxFit.cover,
                                height: 200,
                                width: double.infinity,
                              );
                            },
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [Colors.transparent, AppColors.white],
                                  stops: const [0.55, 0.95],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 16,
                            left: 16,
                            child: GestureDetector(
                              onTap: () => context.pop(),
                              child: Container(
                                width: 35,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    color: AppColors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 16,
                            right: 16,
                            child: GestureDetector(
                              onTap: () {
                                ref
                                    .read(updateProjectProvider.notifier)
                                    .initiateUpdateProject(
                                      project ?? Project.empty(),
                                    );

                                context.push("/home/${project?.id}/update");
                              },
                              child: Container(
                                width: 35,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Icon(
                                    Icons.edit_rounded,
                                    color: AppColors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 5,
                          children: [
                            // project name
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  spacing: 10,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      project?.name ?? '',
                                      style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.black,
                                        height: 1.2,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (project?.isFeatured ?? false)
                                      Icon(
                                        CupertinoIcons.checkmark_seal_fill,
                                        size: 24,
                                        color: AppColors.black,
                                      ),
                                  ],
                                ),
                                Text(
                                  project?.status.name.capitalize() ?? '',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              spacing: 5,
                              children: [
                                Text(
                                  project?.startDate?.formatDate() ?? '',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.black.withValues(
                                      alpha: 0.7,
                                    ),
                                  ),
                                ),
                                Text(
                                  '-',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.black.withValues(
                                      alpha: 0.7,
                                    ),
                                  ),
                                ),
                                Text(
                                  project?.endDate?.formatDate() ?? '',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.black.withValues(
                                      alpha: 0.7,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              spacing: 5,
                              children: [
                                Text(
                                  project?.team ?? '',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.black.withValues(
                                      alpha: 0.7,
                                    ),
                                  ),
                                ),
                                Text(
                                  '•',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.black.withValues(
                                      alpha: 0.7,
                                    ),
                                  ),
                                ),
                                Text(
                                  project?.role ?? '',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: AppColors.black.withValues(
                                      alpha: 0.7,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            // Description
                            Text(
                              project?.description ?? '',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppColors.black,
                              ),
                            ),
                            // key features
                            SizedBox(height: 5),
                            _technologyCard(
                              width: 150,
                              project?.category.name ?? '',
                              isDark: false,
                            ),
                            SizedBox(height: 5),
                            Column(
                              crossAxisAlignment: .start,
                              spacing: 15,
                              children: [
                                Text(
                                  'Technologies',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.black,
                                    fontWeight: .bold,
                                  ),
                                ),
                                Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children:
                                      project?.technologies
                                          .map(
                                            (technology) => _technologyCard(
                                              technology,
                                              isDark: true,
                                            ),
                                          )
                                          .toList() ??
                                      [],
                                ),
                                Text(
                                  'Key Features',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.offWhite,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    spacing: 10,
                                    children:
                                        project?.keyFeatures
                                            ?.map(
                                              (keyFeature) => Text(
                                                '• ${keyFeature.trim()}',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  color: AppColors.black
                                                      .withValues(alpha: 0.7),
                                                ),
                                              ),
                                            )
                                            .toList() ??
                                        [],
                                  ),
                                ),
                                SizedBox(height: 5),
                                Row(
                                  spacing: 10,
                                  children: [
                                    if (project?.github != null &&
                                        (project?.github?.isNotEmpty ?? false))
                                      Expanded(
                                        child: CustomElevatedButton(
                                          onPressed: () async {
                                            await _launchUrl(
                                              project?.github ?? '',
                                            );
                                          },
                                          text: 'GitHub',
                                          icon: FontAwesomeIcons.github,
                                        ),
                                      ),
                                    if (project?.url != null &&
                                        (project?.url?.isNotEmpty ?? false))
                                      Expanded(
                                        child: CustomElevatedButton(
                                          color: AppColors.offWhite,
                                          textColor: AppColors.black,
                                          onPressed: () async {
                                            await _launchUrl(
                                              project?.url ?? '',
                                            );
                                          },
                                          text: 'Website',
                                          icon: Icons.link_rounded,
                                        ),
                                      ),
                                  ],
                                ),
                                Text(
                                  'Impact',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.offWhite,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    project?.impact ?? '',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: AppColors.black,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 5),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 10,
                              children: [
                                Text(
                                  'Gallery',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Tap to view full screen',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColors.black.withValues(
                                      alpha: 0.7,
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 500,
                                  child: CarouselSlider.builder(
                                    options: CarouselOptions(
                                      height: 400,
                                      aspectRatio: 16 / 9,
                                      viewportFraction: 0.8,
                                      initialPage: 0,
                                      enableInfiniteScroll: true,
                                      reverse: false,
                                      autoPlay: true,
                                      autoPlayInterval: Duration(seconds: 3),
                                      autoPlayAnimationDuration: Duration(
                                        milliseconds: 800,
                                      ),
                                      // autoPlayCurve: Curves.fastOutSlowIn,
                                      enlargeCenterPage: true,
                                      enlargeFactor: 0.2,
                                      // onPageChanged: callbackFunction,
                                      scrollDirection: Axis.horizontal,
                                    ),
                                    itemCount: project?.gallery.length ?? 0,
                                    itemBuilder:
                                        (
                                          BuildContext context,
                                          int itemIndex,
                                          int pageViewIndex,
                                        ) {
                                          final image =
                                              project?.gallery[itemIndex];
                                          return GestureDetector(
                                            onTap: () {
                                              final imageProvider =
                                                  Image.network(
                                                    image ?? '',
                                                  ).image;
                                              showImageViewer(
                                                context,
                                                imageProvider,
                                                useSafeArea: true,
                                                doubleTapZoomable: true,
                                              );
                                            },
                                            child: Container(
                                              width: double.infinity,
                                              clipBehavior: Clip.hardEdge,
                                              height: 500,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Image.network(
                                                image ?? '',
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          );
                                        },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {
      //     openBottomSheet();
      //   },
      //   backgroundColor: AppColors.black,
      //   child: Icon(Icons.add, color: AppColors.white)
      // ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Widget _technologyCard(
    String technology, {
    bool isDark = false,
    double width = 100,
  }) {
    return Container(
      width: width,
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? AppColors.black : AppColors.offWhite,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? AppColors.black.withValues(alpha: 0.3)
                : AppColors.offWhite.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Text(
          technology,
          style: TextStyle(color: isDark ? AppColors.white : AppColors.black),
        ),
      ),
    );
  }
}

  // factory Project({
  //   required List<String> gallery,
  //   @Default(ProjectCategory.mobile) ProjectCategory category,
  // }) = _Project;