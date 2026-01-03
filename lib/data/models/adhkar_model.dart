import 'package:equatable/equatable.dart';

class AdhkarModel extends Equatable {
  final String id;
  final String category;
  final String textAr;
  final String? textEn;
  final String? reference;
  final int defaultCount;
  final String? audioUrl;
  final int orderNum;
  final String? reward;

  const AdhkarModel({
    required this.id,
    required this.category,
    required this.textAr,
    this.textEn,
    this.reference,
    this.defaultCount = 1,
    this.audioUrl,
    this.orderNum = 0,
    this.reward,
  });

  factory AdhkarModel.fromJson(Map<String, dynamic> json) {
    return AdhkarModel(
      id: json['id'],
      category: json['category'],
      textAr: json['textAr'],
      textEn: json['textEn'],
      reference: json['reference'],
      defaultCount: json['defaultCount'] ?? 1,
      audioUrl: json['audioUrl'],
      orderNum: json['orderNum'] ?? 0,
      reward: json['reward'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'textAr': textAr,
      'textEn': textEn,
      'reference': reference,
      'defaultCount': defaultCount,
      'audioUrl': audioUrl,
      'orderNum': orderNum,
      'reward': reward,
    };
  }

  @override
  List<Object?> get props => [
    id, category, textAr, textEn, reference,
    defaultCount, audioUrl, orderNum, reward,
  ];
}

class AdhkarCategoryModel extends Equatable {
  final String id;
  final String nameAr;
  final String nameEn;
  final String icon;
  final int count;

  const AdhkarCategoryModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.icon,
    this.count = 0,
  });

  factory AdhkarCategoryModel.fromJson(Map<String, dynamic> json) {
    return AdhkarCategoryModel(
      id: json['id'],
      nameAr: json['nameAr'],
      nameEn: json['nameEn'],
      icon: json['icon'],
      count: json['count'] ?? 0,
    );
  }

  @override
  List<Object?> get props => [id, nameAr, nameEn, icon, count];
}
