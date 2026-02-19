import 'package:freezed_annotation/freezed_annotation.dart';

part 'main.freezed.dart';
part 'main.g.dart';

@freezed
abstract class TemplateModel with _$TemplateModel {
  const factory TemplateModel({required dynamic this.param}) = _TemplateModel;

  factory TemplateModel.fromJson(Map<String, Object> json) => _$TemplateModelFromJson(json);
}
