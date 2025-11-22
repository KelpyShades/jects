import 'package:image_picker/image_picker.dart';
import 'package:jects/core/utils.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:jects/features/projects/data/models/model.dart';

class ProjectRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  Stream<List<Project>> getProjectsStream() {
    return _supabase.from('projects').stream(primaryKey: ['id']).map((event) {
      final projects = event.map((json) => Project.fromJson(json)).toList();
      // Ensure consistent ordering by id (descending)
      projects.sort((a, b) => b.id.compareTo(a.id));
      return projects;
    });
  }

  Future<void> createProject(Project project) async {
    final heroImage = project.heroImage;
    final gallery = project.gallery;

    final projectData = project.toJson();
    projectData.remove('id');
    projectData.remove('gallery');
    projectData.remove('hero_image');
    final result = await _supabase
        .from('projects')
        .insert(projectData)
        .select('id')
        .single();

    final projectId = result['id'] as String;
    if (projectId.isNotEmpty) {
      await uploadHeroImage(heroImage, projectId);
      await uploadGalleryImages(gallery, projectId);
    }
  }

  Future<void> updateProject(Project project) async {
    final projectData = project.toJson();
    projectData.remove('id');
    projectData.remove('hero_image');
    projectData.remove('gallery');
    await _supabase.from('projects').update(projectData).eq('id', project.id);
  }

  Future<void> deleteProject(String id) async {
    await _supabase.from('projects').delete().eq('id', id);
    await _supabase.storage.from('projects').remove([id]);
  }

  // upload project images to supabase storage
  Future<void> uploadHeroImage(String heroImage, String projectId) async {
    final heroImageFile = XFile(heroImage);
    final heroImageBinary = await heroImageFile.readAsBytes();
    await _supabase.storage
        .from('projects')
        .uploadBinary(
          '$projectId/hero.png',
          heroImageBinary,
          fileOptions: FileOptions(upsert: true),
        );

    final heroImageUrl = _supabase.storage
        .from('projects')
        .getPublicUrl('$projectId/hero.png');
    await _supabase
        .from('projects')
        .update({'hero_image': heroImageUrl})
        .eq('id', projectId);
  }

  Future<void> uploadGalleryImages(
    List<String> images,
    String projectId,
  ) async {
    if (images.isEmpty) return;

    List<String> imageUrls = [];
    for (var image in images) {
      final imageFile = XFile(image);
      final imageBinary = await imageFile.readAsBytes();
      final id = randomId();
      await _supabase.storage
          .from('projects')
          .uploadBinary('$projectId/gallery/$id.png', imageBinary);
      final imageUrl = _supabase.storage
          .from('projects')
          .getPublicUrl('$projectId/gallery/$id.png');
      imageUrls.add(imageUrl);
    }

    // Fetch current gallery and merge atomically
    final gallery = await _supabase
        .from('projects')
        .select('gallery')
        .eq('id', projectId)
        .single();
    final currentGallery =
        (gallery['gallery'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        <String>[];
    final updatedGallery = [...currentGallery, ...imageUrls];
    await _supabase
        .from('projects')
        .update({'gallery': updatedGallery})
        .eq('id', projectId);
  }

  Future<void> deleteGalleryImage(String url, String projectId) async {
    // Extract the file path from URL for storage deletion
    final urlParts = url.split('/');
    final fileName = urlParts.last;

    // Delete from storage
    try {
      await _supabase.storage.from('projects').remove([
        '$projectId/gallery/$fileName',
      ]);
    } catch (e) {
      // Ignore storage errors if file doesn't exist
    }

    // Atomically remove from gallery array
    final gallery = await _supabase
        .from('projects')
        .select('gallery')
        .eq('id', projectId)
        .single();
    final galleryList =
        (gallery['gallery'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        <String>[];
    galleryList.remove(url);
    await _supabase
        .from('projects')
        .update({'gallery': galleryList})
        .eq('id', projectId);
  }
}
