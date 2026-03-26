import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_card_widget.dart';
import 'package:flutter/material.dart';

class AnimesCatalogListWidget extends StatelessWidget {
  final AnimesState state;

  const AnimesCatalogListWidget({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    if (state is AnimesLoadingState) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is AnimesLoadedState) {
      return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
          mainAxisExtent: 375.0,
        ),
        padding: const EdgeInsets.all(8.0),
        itemCount: (state as AnimesLoadedState).animesResponse.data.length,
        itemBuilder: (context, index) {
          final anime = (state as AnimesLoadedState).animesResponse.data[index];
          return AnimeCardWidget(anime: anime);
        },
      );
    } else if (state is AnimesErrorState) {
      return Center(child: Text((state as AnimesErrorState).message));
    } else {
      return const SizedBox.shrink();
    }
  }
}
