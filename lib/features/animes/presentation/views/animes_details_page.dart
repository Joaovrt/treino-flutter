import 'package:first_flutter_application/core/colors/app_colors.dart';
import 'package:first_flutter_application/core/spacing/app_spacing.dart';
import 'package:first_flutter_application/core/typography/app_typography.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/pictures_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/pictures_state.dart';
import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/characters_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/characters_state.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/episodes_cubit.dart';
import 'package:first_flutter_application/features/animes/presentation/cubits/episodes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_poster_widget.dart';
import 'package:first_flutter_application/core/dependencies/dependency_injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class AnimesDetailsPage extends StatelessWidget {
  final AnimeEntity anime;

  const AnimesDetailsPage({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    final charactersCubit = getIt<CharactersCubit>();
    final episodesCubit = getIt<EpisodesCubit>();
    final picturesCubit = getIt<PicturesCubit>();

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: charactersCubit..getCharacters(anime.malId),
        ),
        BlocProvider.value(
          value: episodesCubit..getEpisodes(anime.malId),
        ),
        BlocProvider.value(
          value: picturesCubit..getPictures(anime.malId),
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: Text(anime.title)),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: AnimePosterWidget(anime: anime)),
                SizedBox(height: AppSpacing.md),
                Text(
                  anime.title,
                  style: AppTypography.heading1,
                ),
                SizedBox(height: AppSpacing.sm),
                if (anime.synopsis != null && anime.synopsis!.isNotEmpty)
                  Text(anime.synopsis!, style: AppTypography.body),
                SizedBox(height: AppSpacing.md),
                _buildDetailRow('Type', anime.type?.toString() ?? 'Unknown'),
                _buildDetailRow(
                  'Episodes',
                  anime.episodes?.toString() ?? 'Unknown',
                ),
                _buildDetailRow('Status', anime.status?.toString() ?? 'Unknown'),
                _buildDetailRow(
                  'Aired',
                  anime.aired != null && anime.aired!.isNotEmpty
                      ? DateFormat(
                          'dd/MM/yyyy',
                          'pt_BR',
                        ).format(DateTime.parse(anime.aired!))
                      : 'Unknown',
                ),
                _buildDetailRow(
                  'Ended',
                  anime.ended != null && anime.ended!.isNotEmpty
                      ? DateFormat(
                          'dd/MM/yyyy',
                          'pt_BR',
                        ).format(DateTime.parse(anime.ended!))
                      : 'Unknown',
                ),
                _buildDetailRow('Score', anime.score?.toString() ?? 'Unknown'),
                _buildDetailRow('Rank', anime.rank?.toString() ?? 'Unknown'),
                _buildDetailRow(
                  'Members',
                  NumberFormat('#,##0', 'pt_BR').format(anime.members ?? 0),
                ),
                _buildDetailRow('Duration', anime.duration ?? 'Unknown'),
                _buildDetailRow('Rating', anime.rating?.toString() ?? 'Unknown'),
                _buildDetailRow('Source', anime.source ?? 'Unknown'),
                _buildDetailRow('Season', anime.season?.toString() ?? 'Unknown'),
                _buildDetailRow('Year', anime.year?.toString() ?? 'Unknown'),
                _buildDetailRow(
                  'Broadcast',
                  anime.broadcast?.toString() ?? 'Unknown',
                ),
                SizedBox(height: AppSpacing.md),
                if (anime.genres.isNotEmpty) ...[
                  Text(
                    'Genres',
                    style: AppTypography.heading2,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: anime.genres
                        .map((genre) => Chip(label: Text(genre)))
                        .toList(),
                  ),
                  SizedBox(height: AppSpacing.md),
                ],
                if (anime.producers.isNotEmpty) ...[
                  Text(
                    'Producers',
                    style: AppTypography.heading2,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: anime.producers
                        .map((item) => Chip(label: Text(item)))
                        .toList(),
                  ),
                  SizedBox(height: AppSpacing.md),
                ],
                if (anime.licensors.isNotEmpty) ...[
                  Text(
                    'Licensors',
                    style: AppTypography.heading2,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: anime.licensors
                        .map((item) => Chip(label: Text(item)))
                        .toList(),
                  ),
                  SizedBox(height: AppSpacing.md),
                ],
                if (anime.studios.isNotEmpty) ...[
                  Text(
                    'Studios',
                    style: AppTypography.heading2,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: anime.studios
                        .map((item) => Chip(label: Text(item)))
                        .toList(),
                  ),
                  SizedBox(height: AppSpacing.md),
                ],
                if (anime.demographics.isNotEmpty) ...[
                  Text(
                    'Demographics',
                    style: AppTypography.heading2,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: anime.demographics
                        .map((item) => Chip(label: Text(item)))
                        .toList(),
                  ),
                  SizedBox(height: AppSpacing.md),
                ],
                if (anime.background != null && anime.background!.isNotEmpty) ...[
                  Text(
                    'Background',
                    style: AppTypography.heading2,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(anime.background!, style: AppTypography.body),
                  SizedBox(height: AppSpacing.md),
                ],
                BlocBuilder<CharactersCubit, CharactersState>(
                  builder: (context, state) {
                    return Row(
                      children: [
                        Text(
                          'Characters',
                          style: AppTypography.heading2,
                        ),
                        if (state is! CharactersLoadingState)
                          IconButton(
                            icon: Icon(Icons.refresh, size: 18),
                            onPressed: () {
                              charactersCubit.getCharacters(anime.malId);
                            },
                          ),
                      ],
                    );
                  },
                ),
                SizedBox(height: AppSpacing.md),
                BlocBuilder<CharactersCubit, CharactersState>(
                  builder: (context, state) {
                    if (state is CharactersLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is CharactersErrorState) {
                      return Center(child: Text(state.message));
                    } else if (state is CharactersLoadedState) {
                      return SizedBox(
                        height: 150,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.characters.length,
                          itemBuilder: (context, index) {
                            final character = state.characters[index];
                            return  SizedBox(
                                width: 120,
                                child: Column(
                                  children: [
                                    character.image != null
                                        ? Image.network(
                                            character.image!,
                                            width: 80,
                                            height: 80,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) => Icon(Icons.person, size: 80),
                                          )
                                        : Icon(Icons.person, size: 80),
                                    SizedBox(height: AppSpacing.sm),
                                    Text(
                                      character.name,
                                      textAlign: TextAlign.center,
                                      style: AppTypography.caption.copyWith(fontWeight: FontWeight.bold),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: AppSpacing.xs),
                                    Text(
                                      character.voiceActors.isNotEmpty ? character.voiceActors.first : 'Unknown',
                                      textAlign: TextAlign.center,
                                      style: AppTypography.small,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                            );
                          },
                        ),
                      );
                    }
                    return SizedBox();
                  },
                ),
                SizedBox(height: AppSpacing.md),
                BlocBuilder<EpisodesCubit, EpisodesState>(
                  builder: (context, state) {
                    return Row(
                      children: [
                        Text(
                          'Episodes',
                          style: AppTypography.heading2,
                        ),
                        if (state is! EpisodesLoadingState)
                          IconButton(
                            icon: Icon(Icons.refresh, size: 18),
                            onPressed: () {
                              episodesCubit.getEpisodes(anime.malId);
                            },
                          ),
                      ],
                    );
                  },
                ),
                SizedBox(height: AppSpacing.md),
                BlocBuilder<EpisodesCubit, EpisodesState>(
                  builder: (context, state) {
                    if (state is EpisodesLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is EpisodesErrorState) {
                      return Center(child: Text(state.message));
                    } else if (state is EpisodesLoadedState) {
                      return SizedBox(
                        height: 175,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.episodes.length,
                          itemBuilder: (context, index) {
                            final episode = state.episodes[index];
                            return SizedBox(
                              width: 160,
                              child: Column(
                                children: [
                                  Icon(Icons.tv, size: 80),
                                  SizedBox(height: AppSpacing.sm),
                                  Text(
                                    'Ep ${episode.malId}',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.caption.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  SizedBox(height: AppSpacing.xs),
                                  Text(
                                    episode.title,
                                    textAlign: TextAlign.center,
                                    style: AppTypography.small,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: AppSpacing.xs),
                                  Text(
                                    episode.aired != null && episode.aired!.isNotEmpty ? DateFormat('dd/MM/yyyy', 'pt_BR').format(DateTime.parse(episode.aired!)) : 'Unknown',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.small,
                                  ),
                                  SizedBox(height: AppSpacing.xs),
                                  Text(
                                    'Score: ${episode.score != null ? episode.score!.toDouble().toStringAsFixed(2) : 'N/A'}',
                                    textAlign: TextAlign.center,
                                    style: AppTypography.small,
                                  ),
                                  if (episode.filler || episode.recap) ...[
                                    SizedBox(height: AppSpacing.xs),
                                    Text(
                                      episode.filler ? 'Filler' : 'Recap',
                                      textAlign: TextAlign.center,
                                      style: AppTypography.small,
                                    ),
                                  ],
                                ],
                              ),
                            );
                          },
                        ),
                      );
                    }
                    return SizedBox();
                  },
                ),
                SizedBox(height: AppSpacing.md),
                BlocBuilder<PicturesCubit, PicturesState>(
                  builder: (context, state) {
                    return Row(
                      children: [
                        Text(
                          'Pictures',
                          style: AppTypography.heading2,
                        ),
                        if (state is! PicturesLoadingState)
                          IconButton(
                            icon: Icon(Icons.refresh, size: 18),
                            onPressed: () {
                              picturesCubit.getPictures(anime.malId);
                            },
                          ),
                      ],
                    );
                  },
                ),
                SizedBox(height: AppSpacing.md),
                BlocBuilder<PicturesCubit, PicturesState>(
                  builder: (context, state) {
                    if (state is PicturesLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is PicturesErrorState) {
                      return Center(child: Text(state.message));
                    } else if (state is PicturesLoadedState) {
                      return SizedBox(
                        height: 220,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: state.pictures.length,
                          itemBuilder: (context, index) {
                            final picture = state.pictures[index];
                            return Padding(
                              padding: EdgeInsets.only(right: AppSpacing.sm),
                              child: Image.network(
                                picture.imageUrl,
                                width: 165,
                                height: 220,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => Container(
                                  width: 165,
                                  height: 220,
                                  color: AppColors.textMuted,
                                  child: Icon(Icons.image_not_supported),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }
                    return SizedBox();
                  },
                ),
              ],
            ),
            ),
          ),
        ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Text('$label: ', style: AppTypography.label),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
