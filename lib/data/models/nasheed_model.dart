import 'package:equatable/equatable.dart';

class NasheedModel extends Equatable {
  final String id;
  final String title;
  final String? titleEn;
  final String? artist;
  final int? duration; // in seconds
  final String fileUrl;
  final String? thumbnailUrl;
  final String category;
  final bool isDefault;
  final int playCount;

  const NasheedModel({
    required this.id,
    required this.title,
    this.titleEn,
    this.artist,
    this.duration,
    required this.fileUrl,
    this.thumbnailUrl,
    this.category = 'general',
    this.isDefault = false,
    this.playCount = 0,
  });

  factory NasheedModel.fromJson(Map<String, dynamic> json) {
    return NasheedModel(
      id: json['id'],
      title: json['title'],
      titleEn: json['titleEn'],
      artist: json['artist'],
      duration: json['duration'],
      fileUrl: json['fileUrl'],
      thumbnailUrl: json['thumbnailUrl'],
      category: json['category'] ?? 'general',
      isDefault: json['isDefault'] ?? false,
      playCount: json['playCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'titleEn': titleEn,
      'artist': artist,
      'duration': duration,
      'fileUrl': fileUrl,
      'thumbnailUrl': thumbnailUrl,
      'category': category,
      'isDefault': isDefault,
      'playCount': playCount,
    };
  }

  String get formattedDuration {
    if (duration == null) return '--:--';
    final minutes = duration! ~/ 60;
    final seconds = duration! % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  List<Object?> get props => [
    id, title, titleEn, artist, duration, fileUrl,
    thumbnailUrl, category, isDefault, playCount,
  ];
}
