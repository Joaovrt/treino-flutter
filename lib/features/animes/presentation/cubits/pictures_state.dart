import 'package:first_flutter_application/features/animes/domain/entities/picture_entity.dart';

abstract class PicturesState {}

class PicturesInitialState extends PicturesState {}

class PicturesLoadingState extends PicturesState {}

class PicturesLoadedState extends PicturesState {
  final List<PictureEntity> pictures;

  PicturesLoadedState(this.pictures);
}

class PicturesErrorState extends PicturesState {
  final String message;

  PicturesErrorState(this.message);
}