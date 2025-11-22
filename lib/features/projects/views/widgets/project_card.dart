import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:jects/core/utils.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:jects/features/projects/data/models/model.dart';
import 'package:jects/core/theme.dart';

class ProjectCard extends ConsumerStatefulWidget {
  final Project project;
  final VoidCallback? onTap;
  final int index;
  final bool isPreview;
  final int totalProjects;

  const ProjectCard({
    super.key,
    required this.project,
    this.onTap,
    required this.index,
    required this.totalProjects,
    this.isPreview = false,
  });

  @override
  ConsumerState<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends ConsumerState<ProjectCard> {
  @override
  Widget build(BuildContext context) {
    if (widget.index == 0 && widget.totalProjects > 1 && !widget.isPreview) {
      return Container(
        decoration: BoxDecoration(color: AppColors.white),
        child: Column(
          spacing: 20,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome Back',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            Text(
              'Add, edit, and manage your projects and portfolio',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Row(
              children: [
                Icon(Icons.arrow_back_rounded, color: AppColors.black),
                Text(
                  'Swipe left',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      );
    }

    if (widget.index == 0 && widget.totalProjects == 1 && !widget.isPreview) {
      return Container(
        key: const ValueKey('welcome_empty'),
        decoration: BoxDecoration(color: AppColors.white),
        child: Column(
          spacing: 20,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome Back',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            Text(
              'Add, edit, and manage your projects and portfolio',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            Row(
              spacing: 10,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Image.asset(
                  'assets/images/logo.png',
                  width: 50,
                  height: 50,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(
                      Icons.add_rounded,
                      size: 50,
                      color: AppColors.black,
                    );
                  },
                ),
                Text(
                  'Add your first project',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      );
    }
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        key: ValueKey('project_card_${widget.project.id}'),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            alignment: Alignment.bottomCenter,
            fit: StackFit.expand,
            children: [
              // Hero Image with Gradient Overlay
              _buildHeroImage(),

              // Content Overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        AppColors.black.withValues(alpha: 0.8),
                        AppColors.black.withValues(alpha: 1),
                      ],
                      stops: const [0.0, 0.4, 0.7, 0.85],
                    ),
                  ),
                ),
              ),

              // A blur effect overlay
              // Positioned(
              //   left: 0,
              //   right: 0,
              //   bottom: 0,

              //   child: ClipRRect(
              //     borderRadius: BorderRadius.only(
              //       bottomLeft: Radius.circular(24),
              //       bottomRight: Radius.circular(24),
              //     ),
              //     child: BackdropFilter(
              //       filter: ImageFilter.blur(
              //         sigmaX: 15,
              //         sigmaY: 15,
              //         tileMode: TileMode.clamp,
              //       ),
              //       child: Container(
              //         height: 150,
              //         decoration: BoxDecoration(
              //           gradient: LinearGradient(
              //             begin: Alignment.topCenter,
              //             end: Alignment.bottomCenter,
              //             colors: [
              //               AppColors.black.withValues(alpha: 0.0),
              //               AppColors.black.withValues(alpha: 0.55),
              //             ],
              //             stops: const [0.0, 0.8],
              //           ),
              //         ),
              //       ),
              //     ),
              //   ),
              // // ),
              // // Source - https://stackoverflow.com/a
              // // Posted by Jon, modified by community. See post 'Timeline' for change history
              // // Retrieved 2025-11-15, License - CC BY-SA 4.0
              // ImageFiltered(
              //   imageFilter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
              //   child: ShaderMask(
              //     shaderCallback: (rect) {
              //       return LinearGradient(
              //         begin: Alignment.topCenter,
              //         end: Alignment.bottomCenter,
              //         colors: [Colors.black, Colors.transparent],
              //         stops: [0.5, 0.75],
              //       ).createShader(rect);
              //     },
              //     blendMode: BlendMode.dstOut,
              //     child: Image.network(
              //       widget.project.heroImage,
              //       fit: BoxFit.cover,
              //       alignment: Alignment.bottomCenter,
              //     ),
              //   ),
              // ),

              // Content
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Project Name
                      Row(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.center,

                        children: [
                          Text(
                            widget.project.name,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                              height: 1.2,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (widget.project.isFeatured)
                            Icon(
                              CupertinoIcons.checkmark_seal_fill,
                              size: 24,
                              color: AppColors.white,
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Description
                      Text(
                        widget.project.description,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.white.withValues(alpha: 0.9),
                          height: 1.4,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 16),

                      // Technologies Chips
                      if (widget.project.technologies.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: widget.project.technologies
                              .take(4)
                              .map((tech) => _buildTechChip(tech))
                              .toList(),
                        ),
                      const SizedBox(height: 16),
                      // Role and Team Info
                      // Row(
                      //   children: [
                      //     Icon(
                      //       CupertinoIcons.person_2,
                      //       size: 14,
                      //       color: AppColors.white,
                      //     ),
                      //     const SizedBox(width: 6),
                      //     Expanded(
                      //       child: Text(
                      //         '${widget.project.team} • ${widget.project.role}',
                      //         style: TextStyle(
                      //           fontSize: 12,
                      //           color: AppColors.white.withValues(alpha: 0.7),
                      //         ),
                      //         maxLines: 1,
                      //         overflow: TextOverflow.ellipsis,
                      //       ),
                      //     ),
                      //   ],
                      // ),
                      // const SizedBox(height: 16),

                      // Action Buttons
                      Row(
                        spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            widget.project.status.name.capitalize(),
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.white.withValues(alpha: 0.7),
                            ),
                          ),
                          Row(
                            spacing: 10,
                            children: [
                              if (widget.project.github != null &&
                                  widget.project.github!.isNotEmpty)
                                Material(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  child: InkWell(
                                    onTap: () =>
                                        _launchUrl(widget.project.github!),
                                    borderRadius: BorderRadius.circular(12),
                                    splashColor: AppColors.black.withValues(
                                      alpha: 0.7,
                                    ),
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: AppColors.white,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Center(
                                        child: FaIcon(
                                          FontAwesomeIcons.github,
                                          size: 24,
                                          color: AppColors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              if (widget.project.url != null &&
                                  widget.project.url!.isNotEmpty)
                                Material(
                                  color: Colors.transparent,
                                  borderRadius: BorderRadius.circular(12),
                                  child: InkWell(
                                    onTap: () =>
                                        _launchUrl(widget.project.url!),
                                    borderRadius: BorderRadius.circular(12),
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: AppColors.white.withValues(
                                            alpha: 0.5,
                                          ),
                                          width: 1,
                                        ),
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.link_rounded,
                                          size: 24,
                                          color: AppColors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          // Expanded(
                          //   child:
                          //       widget.project.url != null &&
                          //           widget.project.url!.isNotEmpty
                          //       ? _buildActionButton(
                          //           label: 'GitHub',
                          //           icon: FontAwesomeIcons.github,
                          //           onPressed: () =>
                          //               _launchUrl(widget.project.github!),
                          //           outline: false,
                          //         )
                          //       : const SizedBox.shrink(),
                          // ),
                          // Expanded(
                          //   child:
                          //       widget.project.url != null &&
                          //           widget.project.url!.isNotEmpty
                          //       ? _buildActionButton(
                          //           label: 'Website',
                          //           icon: FontAwesomeIcons.globe,
                          //           onPressed: () =>
                          //               _launchUrl(widget.project.url!),
                          //           outline: true,
                          //         )
                          //       : const SizedBox.shrink(),
                          // ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroImage() {
    // Handle empty image paths

    if (widget.project.heroImage.isEmpty) {
      return _buildImageError();
    }

    final isNetworkImage = kIsWeb
        ? (widget.project.heroImage.startsWith('http://') ||
              widget.project.heroImage.startsWith('https://') ||
              widget.project.heroImage.startsWith('blob:'))
        : (widget.project.heroImage.startsWith('http://') ||
              widget.project.heroImage.startsWith('https://'));

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.offWhite,
        borderRadius: BorderRadius.zero,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Image
          ClipRect(child: _buildImageWidget(isNetworkImage)),
          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.black.withValues(alpha: 0.1),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageWidget(bool isNetworkImage) {
    if (isNetworkImage && widget.project.heroImage.isNotEmpty) {
      return RepaintBoundary(
        child: Image.network(
          widget.project.heroImage,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }
            return Container(
              color: AppColors.offWhite,
              child: Center(
                child: CircularProgressIndicator(
                  color: AppColors.black,
                  strokeWidth: 2,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return _buildImageError();
          },
        ),
      );
    } else if (!isNetworkImage && widget.project.heroImage.isNotEmpty) {
      return Image.file(
        File(widget.project.heroImage),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return _buildImageError();
        },
      );
    } else {
      return _buildImageError();
    }
  }

  Widget _buildImageError() {
    return Container(
      color: AppColors.offWhite,
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Icon(CupertinoIcons.photo, size: 48, color: AppColors.grey),
      ),
    );
  }

  Widget _buildTechChip(String tech) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Text(
        tech,
        style: TextStyle(
          fontSize: 10,
          color: AppColors.white.withValues(alpha: 0.9),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}
