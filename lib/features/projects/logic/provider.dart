import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jects/features/projects/data/models/model.dart';
import 'package:jects/features/projects/data/models/project_form_model.dart';
import 'package:jects/features/projects/data/repository.dart';

final projectsProvider = StreamProvider<List<Project>>((ref) {
  final projectRepository = ProjectRepository();
  return projectRepository.getProjectsStream();
});

final projectNotifier = NotifierProvider<ProjectNotifier, void>(
  ProjectNotifier.new,
);

class ProjectNotifier extends Notifier<void> {
  final _projectRepository = ProjectRepository();
  @override
  void build() {
    return;
  }

  Future<void> deleteGalleryImage(String url, String projectId) async {
    await _projectRepository.deleteGalleryImage(url, projectId);
  }


  Future<void> deleteProject(String id) async {
    await _projectRepository.deleteProject(id);
  }

  Future<void> createProject(Project project) async {
    await _projectRepository.createProject(project);
  }

  Future<void> uploadHeroImage(String heroImage, String projectId) async {
    await _projectRepository.uploadHeroImage(heroImage, projectId);
  }

  Future<void> uploadGalleryImages(
    List<String> images,
    String projectId,
  ) async {
    await _projectRepository.uploadGalleryImages(images, projectId);
  }
}

final projectFormProvider = NotifierProvider<ProjectFormNotifier, ProjectForm>(
  ProjectFormNotifier.new,
);

class ProjectFormNotifier extends Notifier<ProjectForm> {
  @override
  ProjectForm build() {
    return ProjectForm(step: 1, project: Project.empty());
  }

  void nextStep() {
    state = state.copyWith(step: state.step + 1);
  }

  void previousStep() {
    state = state.copyWith(step: state.step - 1);
  }

  void restart() {
    state = state.copyWith(step: 1);
  }

  void updateProject(Project project) {
    state = state.copyWith(project: project);
  }

  void deleteGalleryImage(int index) {
    if (state.project.gallery.isNotEmpty) {
      state = state.copyWith(
        project: state.project.copyWith(
          gallery: state.project.gallery.toList()..removeAt(index),
        ),
      );
    }
  }

  void resetForm() {
    state = ProjectForm(step: 1, project: Project.empty());
  }
}

final updateProjectProvider = NotifierProvider<UpdateProjectNotifier, Project>(
  UpdateProjectNotifier.new,
);

class UpdateProjectNotifier extends Notifier<Project> {
  final List<String> _deletedGalleryUrls = [];
  final _projectRepository = ProjectRepository();
  bool _heroImageChanged = false;

  @override
  Project build() {
    return Project.empty();
  }

  void initiateUpdateProject(Project project) {
    state = project;
  }

  Future<void> updateProject(Project project) async {
    await _projectRepository.updateProject(project);
  }

  List<String> get deletedGalleryUrls => _deletedGalleryUrls;
  bool get heroImageChanged => _heroImageChanged;
  Project get getState => state;
  set setState(Project project) => state = state.copyWith(
    name: project.name,
    description: project.description,
    keyFeatures: project.keyFeatures,
    url: project.url,
    github: project.github,
    technologies: project.technologies,
    team: project.team,
    role: project.role,
    impact: project.impact,
    startDate: project.startDate,
    endDate: project.endDate,
    status: project.status,
    category: project.category,
    isFeatured: project.isFeatured,
    heroImage: project.heroImage,
    gallery: project.gallery,
  );

  Future<void> pickUpdateHeroImage() async {
    final picker = ImagePicker();
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 100,
    );
    if (image != null) {
      state = state.copyWith(heroImage: image.path);
      _heroImageChanged = true;
    }
  }

  Future<void> pickUpdateGalleryImages() async {
    final picker = ImagePicker();
    List<XFile> images = await picker.pickMultiImage(imageQuality: 100);
    if (images.isNotEmpty) {
      state = state.copyWith(
        gallery: [...state.gallery, ...images.map((e) => e.path)],
      );
    }
  }

  void deleteUpdateGalleryImage(int index) {
    final image = state.gallery[index];
    // Track deleted URLs (network images)
    if (image.startsWith('http://') || image.startsWith('https://')) {
      _deletedGalleryUrls.add(image);
    }
    state = state.copyWith(gallery: state.gallery.toList()..removeAt(index));
  }

  void setUpdateProjectValues({
    required String name,
    required String description,
    required List<String> keyFeatures,
    required String url,
    required String github,
    required List<String> technologies,
    required String team,
    required String role,
    required String impact,
  }) => state = state.copyWith(
    name: name,
    description: description,
    keyFeatures: keyFeatures,
    url: url,
    github: github,
    technologies: technologies,
    team: team,
    role: role,
    impact: impact,
  );
}
