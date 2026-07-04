import 'categories_response_model.dart';
import 'program_model.dart';

class ProgramDetailsResponseModel {
  final bool success;
  final ProgramDetailsModel program;
  final SyllabusModel syllabus;

  ProgramDetailsResponseModel({
    required this.success,
    required this.program,
    required this.syllabus,
  });

  factory ProgramDetailsResponseModel.fromJson(Map<String, dynamic> json) {
    return ProgramDetailsResponseModel(
      success: json['success'] ?? false,
      program: ProgramDetailsModel.fromJson(json['program'] ?? {}),
      syllabus: SyllabusModel.fromJson(json['syllabus'] ?? {}),
    );
  }
}

class ProgramDetailsModel {
  final int id;
  final String title;
  final String subtitle;
  final CategoryModel category;
  final String description;
  final String image;
  final String duration;
  final double programRating;
  final bool isBestSeller;
  final bool isBookmarked;
  final bool hasPurchased;
  final bool hasProgramRequested;
  final int purchaseId;
  final int? lastWatchedTopicId;
  final int enrolledStudents;
  final List<String> skills;
  final PricingModel pricing;

  ProgramDetailsModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.description,
    required this.image,
    required this.duration,
    required this.programRating,
    required this.isBestSeller,
    required this.isBookmarked,
    required this.hasPurchased,
    required this.hasProgramRequested,
    required this.purchaseId,
    this.lastWatchedTopicId,
    required this.enrolledStudents,
    required this.skills,
    required this.pricing,
  });

  factory ProgramDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProgramDetailsModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      category: CategoryModel.fromJson(json['category'] ?? {}),
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      duration: json['duration'] ?? '',
      programRating: (json['program_rating'] ?? 0.0).toDouble(),
      isBestSeller: json['is_best_seller'] ?? false,
      isBookmarked: json['is_bookmarked'] ?? false,
      hasPurchased: json['has_purchased'] ?? false,
      hasProgramRequested: json['has_program_requested'] ?? false,
      purchaseId: json['purchase_id'] ?? 0,
      lastWatchedTopicId: json['last_watched_topic_id'],
      enrolledStudents: json['enrolled_students'] ?? 0,
      skills: (json['skills'] as List<dynamic>?)
              ?.map((skill) => skill.toString())
              .toList() ??
          [],
      pricing: PricingModel.fromJson(json['pricing'] ?? {}),
    );
  }
}

class SyllabusModel {
  final int totalModules;
  final int totalTopics;
  final List<ModuleModel> modules;

  SyllabusModel({
    required this.totalModules,
    required this.totalTopics,
    required this.modules,
  });

  factory SyllabusModel.fromJson(Map<String, dynamic> json) {
    return SyllabusModel(
      totalModules: json['total_modules'] ?? 0,
      totalTopics: json['total_topics'] ?? 0,
      modules:
          (json['modules'] as List<dynamic>?)
              ?.map((item) => ModuleModel.fromJson(item))
              .toList() ??
          [],
    );
  }
}

class ModuleModel {
  final int id;
  final String moduleTitle;
  final int topicsCount;
  final List<TopicModel> topics;

  ModuleModel({
    required this.id,
    required this.moduleTitle,
    required this.topicsCount,
    required this.topics,
  });

  factory ModuleModel.fromJson(Map<String, dynamic> json) {
    return ModuleModel(
      id: json['id'] ?? 0,
      moduleTitle: json['module_title'] ?? '',
      topicsCount: json['topics_count'] ?? 0,
      topics:
          (json['topics'] as List<dynamic>?)
              ?.map((item) => TopicModel.fromJson(item))
              .toList() ??
          [],
    );
  }
}

class TopicModel {
  final int id;
  final String topicTitle;
  final String videoUrl;
  final String? videoDuration;
  final bool isCompleted;

  TopicModel({
    required this.id,
    required this.topicTitle,
    required this.videoUrl,
    this.videoDuration,
    this.isCompleted = false,
  });

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    return TopicModel(
      id: json['id'] ?? 0,
      topicTitle: json['topic_title'] ?? '',
      videoUrl: json['video_url'] ?? '',
      videoDuration: json['video_duration'],
      isCompleted: json['is_completed'] ?? false,
    );
  }
}
