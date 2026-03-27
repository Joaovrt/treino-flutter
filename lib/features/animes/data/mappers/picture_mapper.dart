import '../../domain/entities/picture_entity.dart';
import '../models/picture_model.dart';

class PictureMapper {
  static PictureEntity toEntity(PictureModel model) {
    return PictureEntity(
      imageUrl: model.jpg?.imageUrl ?? '',
    );
  }
}
