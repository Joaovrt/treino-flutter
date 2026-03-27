import 'package:first_flutter_application/features/animes/domain/entities/anime_types.dart';

class CharacterModel {
  final CharacterDataModel character;
  final String role;
  final List<VoiceActorModel> voiceActors;

  CharacterModel({
    required this.character,
    required this.role,
    required this.voiceActors,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      character: CharacterDataModel.fromJson(json['character']),
      role: json['role'],
      voiceActors: (json['voice_actors'] as List<dynamic>)
          .map((e) => VoiceActorModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'character': character.toJson(),
      'role': role,
      'voice_actors': voiceActors.map((e) => e.toJson()).toList(),
    };
  }
}

class CharacterDataModel {
  final int malId;
  final String url;
  final AnimeImages? images;
  final String name;

  CharacterDataModel({
    required this.malId,
    required this.url,
    this.images,
    required this.name,
  });

  factory CharacterDataModel.fromJson(Map<String, dynamic> json) {
    return CharacterDataModel(
      malId: json['mal_id'],
      url: json['url'],
      images: json['images'] != null ? AnimeImages.fromJson(json['images']) : null,
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mal_id': malId,
      'url': url,
      'images': images?.toJson(),
      'name': name,
    };
  }
}

class VoiceActorModel {
  final PersonModel person;
  final String language;
  
  VoiceActorModel({
    required this.person,
    required this.language,
  });

  factory VoiceActorModel.fromJson(Map<String, dynamic> json) {
    return VoiceActorModel(
      person: PersonModel.fromJson(json['person']),
      language: json['language'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'person': person.toJson(),
      'language': language,
    };
  }
}

class PersonModel {
  final int malId;
  final String url;
  final String name;
  final PersonImage? image;

  PersonModel({
    required this.malId,
    required this.url,
    required this.name,
    this.image,
  });

  factory PersonModel.fromJson(Map<String, dynamic> json) {
    return PersonModel(
      malId: json['mal_id'],
      url: json['url'],
      name: json['name'],
      image: json['images'] != null ? PersonImage.fromJson(json['images']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mal_id': malId,
      'url': url,
      'name': name,
      'images': image?.toJson(),
    };
  }
}

class PersonImage {
  final String? jpg;

  PersonImage({this.jpg});

  factory PersonImage.fromJson(Map<String, dynamic> json) {
    return PersonImage(
      jpg: json['jpg']?['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'jpg': {'image_url': jpg},
    };
  }
}