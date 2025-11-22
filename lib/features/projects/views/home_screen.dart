import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jects/core/Widgets/elevated_button.dart';
import 'package:jects/features/authentication/logic/auth_provider.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/features/projects/logic/provider.dart';
import 'package:jects/features/projects/views/widgets/project_card.dart';
import 'package:go_router/go_router.dart';
import 'package:jects/features/projects/views/widgets/step_1.dart';
import 'package:jects/features/projects/views/widgets/step_2.dart';
import 'package:jects/features/projects/views/widgets/step_3.dart';
import 'package:jects/features/projects/views/widgets/step_4.dart';
import 'package:jects/features/projects/views/widgets/step_5.dart';
import 'package:jects/features/projects/views/widgets/step_6.dart';
import 'package:jects/features/projects/data/models/model.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // void _onSearch() {
  //   final search = _searchController.text;
  //   if (search.isNotEmpty) {
  //     ref.read(projectsProvider.notifier).search(search);
  //   } else {
  //     ref.read(projectsProvider.notifier).state = ref.watch(projectsProvider);
  //   }
  // }

  void openBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      useSafeArea: true,
      enableDrag: false,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(0),
          topRight: Radius.circular(0),
        ),
      ),
      builder: (context) => PopScope(
        onPopInvokedWithResult: (didPop, result) {
          if (didPop) {
            ref.read(projectFormProvider.notifier).resetForm();
          }
        },
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 2,
          width: double.infinity,
          child: LayoutBuilder(
            builder: (context, constraints) => Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                    minWidth: constraints.maxWidth,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 45,
                      children: [
                        // top bar
                        GestureDetector(
                          onTap: () => context.pop(),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: AppColors.black,
                              ),
                              Text('close', style: TextStyle(fontSize: 16)),
                            ],
                          ),
                        ),
                        _addProjectOnBoarding(),
                        // content
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider);
    final projects = ref.watch(projectsProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        toolbarHeight: 60,
        leading: IconButton(
          onPressed: () => ref.read(authProvider.notifier).logout(),
          icon: RotatedBox(quarterTurns: 2, child: Icon(Icons.logout_rounded)),
        ),
      ),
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
                    spacing: 50,
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      projects.when(
                        data: (projects) {
                          final List<Project> displayProjects;

                          if (projects.isEmpty) {
                            displayProjects = [Project.empty()];
                          } else {
                            final hasEmptyProject =
                                projects.isNotEmpty &&
                                projects.first.id.isEmpty;

                            if (!hasEmptyProject) {
                              displayProjects = [Project.empty(), ...projects];
                            } else {
                              displayProjects = List<Project>.from(projects);
                            }
                          }

                          return SizedBox(
                            height: constraints.maxHeight * 0.7,
                            child: CarouselSlider.builder(
                              options: CarouselOptions(
                                height: 500,
                                aspectRatio: 16 / 9,
                                viewportFraction: 0.8,
                                initialPage: 0,
                                enableInfiniteScroll: false,
                                reverse: false,
                                // autoPlay: true,
                                autoPlayInterval: Duration(seconds: 3),
                                autoPlayAnimationDuration: Duration(
                                  milliseconds: 800,
                                ),
                                // autoPlayCurve: Curves.fastOutSlowIn,
                                enlargeCenterPage: true,
                                enlargeFactor: 0.3,
                                // onPageChanged: callbackFunction,
                                scrollDirection: Axis.horizontal,
                              ),
                              itemCount: displayProjects.length,
                              itemBuilder:
                                  (
                                    BuildContext context,
                                    int itemIndex,
                                    int pageViewIndex,
                                  ) {
                                    final project = displayProjects[itemIndex];
                                    return GestureDetector(
                                      onTap: () =>
                                          context.push('/home/${project.id}'),
                                      child: ProjectCard(
                                        key: ValueKey(
                                          '${project.id}_$itemIndex',
                                        ),
                                        totalProjects: displayProjects.length,
                                        index: itemIndex,
                                        project: project,
                                      ),
                                    );
                                  },
                            ),
                          );
                        },
                        error: (error, stackTrace) => SizedBox(
                          height: 550,
                          child: Center(
                            child: Column(
                              spacing: 20,
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: AppColors.black,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.error_outline_rounded,
                                    color: AppColors.white,
                                    size: 28,
                                  ),
                                ),
                                Text(
                                  'Error: Something went wrong\n Check your internet and try again!',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                  ),
                                  child: CustomElevatedButton(
                                    onPressed: () {
                                      ref.invalidate(projectsProvider);
                                    },
                                    text: 'Try Again',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        loading: () => SizedBox(
                          height: 550,
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          spacing: 10,
                          children: [
                            Image.asset(
                              "assets/images/logo.png",
                              width: 30,
                              height: 30,
                            ),
                            Text(
                              '${user.firstName} ${user.lastName}',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          openBottomSheet();
        },
        backgroundColor: AppColors.black,
        child: Icon(Icons.add, color: AppColors.white),
      ),
    );
  }

  Widget _addProjectOnBoarding() {
    return Consumer(
      builder: (context, ref, child) {
        final projectForm = ref.watch(projectFormProvider);
        return switch (projectForm.step) {
          1 => Step1(),
          2 => Step2(),
          3 => Step3(),
          4 => Step4(),
          5 => Step5(),
          6 => Step6(),
          _ => Container(
            height: 600,
            decoration: BoxDecoration(color: AppColors.white),
            child: Center(
              child: CustomElevatedButton(
                onPressed: () {
                  ref.read(projectFormProvider.notifier).restart();
                },
                text: 'Oops! Go Back',
              ),
            ),
          ),
        };
      },
    );
  }
}

// Project({
//     required String id, // auto generated
// step 1
//     required String name,
//     required String description,
//     List<String>? keyFeatures,
//     DateTime? startDate,
//     DateTime? endDate,
// step 2
//     required String heroImage,
// step 3
//     required List<String> gallery,
// step 4
//     required String url,
//     String? github,
//     required List<String> technologies,
//     required List<String> tools,
// step 5
//     required String team,
//     required String role,
//     String? impact,
// step 6
//     required ProjectStatus status,
//     required ProjectCategory category,
//     @Default(false) bool isFeatured,
//   })
