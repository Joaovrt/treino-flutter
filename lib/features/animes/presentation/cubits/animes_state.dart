import 'package:first_flutter_application/features/animes/domain/entities/animes_response_entity.dart';

abstract class AnimesState {}

class AnimesInitialState extends AnimesState {}

class AnimesLoadingState extends AnimesState {}

class AnimesLoadedState extends AnimesState {
  final AnimesResponseEntity animesResponse;

  AnimesLoadedState(this.animesResponse);
}

class AnimesErrorState extends AnimesState {
  final String message;

  AnimesErrorState(this.message);
}