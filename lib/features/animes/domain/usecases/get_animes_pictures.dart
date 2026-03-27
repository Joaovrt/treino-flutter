import 'package:first_flutter_application/features/animes/domain/entities/picture_entity.dart';
import 'package:first_flutter_application/features/animes/domain/repositories/animes_repository.dart';

class GetAnimesPicturesUseCase {
  final AnimesRepository repository;

  GetAnimesPicturesUseCase({required this.repository});

  Future<List<PictureEntity>> call(int id) async {
    return await repository.getAnimesPictures(id);
  }
}