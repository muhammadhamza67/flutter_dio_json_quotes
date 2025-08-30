import 'package:json_annotation/json_annotation.dart';

part 'qourt.g.dart';  // 👈 required for generated code

@JsonSerializable()
class Qourt {
  final int id;
  final String quote;
  final String author;

  Qourt({
    required this.id,
    required this.quote,
    required this.author,
  });

  factory Qourt.fromJson(Map<String, dynamic> json) => _$QourtFromJson(json);
  Map<String, dynamic> toJson() => _$QourtToJson(this);
}
