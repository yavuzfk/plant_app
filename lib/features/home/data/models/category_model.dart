import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plant_app/features/home/data/models/image_model.dart';
import 'package:plant_app/features/home/domain/entities/category.dart';

part 'category_model.freezed.dart';
part 'category_model.g.dart';

@freezed
abstract class CategoryModel with _$CategoryModel {
  const CategoryModel._();

  const factory CategoryModel({
    required int id,
    required String name,
    required String title,
    required int rank,
    ImageModel? image,
    String? createdAt,
    String? updatedAt,
    String? publishedAt,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Category toEntity() => Category(
    id: id,
    name: name,
    title: title,
    rank: rank,
    imageUrl: image?.url ?? '',
  );
}
