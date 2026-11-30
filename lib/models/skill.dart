import 'package:json_annotation/json_annotation.dart';

part 'skill.g.dart';

/// Skill synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Skill {
  const Skill({
    required this.title,
    required this.description,
    this.category = 'hard',
    this.thumbnail = '',
    this.id,
    this.categoryDisplay = '',
    this.starCount = 0,
    this.isStarred = false,
    this.starredByNames = const [],
  });

  factory Skill.fromJson(Map<String, dynamic> json) => _$SkillFromJson(json);

  // Fields assigned by the server are excluded from the POST body.
  @JsonKey(includeToJson: false)
  final String? id;
  final String title;
  final String description;
  @JsonKey(defaultValue: 'hard')
  final String category;
  @JsonKey(defaultValue: '')
  final String thumbnail;
  @JsonKey(includeToJson: false, defaultValue: '')
  final String categoryDisplay;
  @JsonKey(includeToJson: false, defaultValue: 0)
  final int starCount;
  @JsonKey(includeToJson: false, defaultValue: false)
  final bool isStarred;
  @JsonKey(includeToJson: false, defaultValue: <String>[])
  final List<String> starredByNames;

  Map<String, dynamic> toJson() => _$SkillToJson(this);
}
