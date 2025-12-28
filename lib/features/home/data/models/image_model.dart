import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_model.freezed.dart';
part 'image_model.g.dart';

@freezed
abstract class ImageModel with _$ImageModel {
  const factory ImageModel({
    int? id,
    String? name,
    String? alternativeText,
    String? caption,
    int? width,
    int? height,
    dynamic formats,
    String? hash,
    String? ext,
    String? mime,
    double? size,
    required String url,
    String? previewUrl,
    String? provider,
    @JsonKey(name: 'provider_metadata') dynamic providerMetadata,
    String? createdAt,
    String? updatedAt,
  }) = _ImageModel;

  factory ImageModel.fromJson(Map<String, dynamic> json) =>
      _$ImageModelFromJson(json);
}
