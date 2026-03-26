import 'package:first_flutter_application/features/animes/presentation/cubits/animes_state.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_card_widget.dart';
import 'package:flutter/material.dart';

class AnimeListWidget extends StatelessWidget {
  final AnimesState state;
  final String title;

  const AnimeListWidget({super.key, required this.state, required this.title});

  @override
  Widget build(BuildContext context) {
    final header = Padding(
      padding: EdgeInsets.only(left: 10, right: 5, top: 8, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              Text('View All'),
              Icon(Icons.chevron_right),
            ],
          ),
        ],
      ),
    );

    Widget content;
    if (state is AnimesLoadingState) {
      content = SizedBox(
        height: 375,
        child: const Center(child: CircularProgressIndicator()),
      );
    } else if (state is AnimesLoadedState) {
      final loadedState = state as AnimesLoadedState;
      content = SizedBox(
        height: 375,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.only(left: 10),
          itemCount: loadedState.animes.length,
          itemBuilder: (context, index) {
            final anime = loadedState.animes[index];
            return AnimeCardWidget(anime: anime);
          },
        ),
      );
    } else if (state is AnimesErrorState) {
      final errorState = state as AnimesErrorState;
      content = SizedBox(
        height: 375,
        child: Center(
          child: Text(
            errorState.message,
            textAlign: TextAlign.center,
          ),
        ),
      );
    } else {
      content = const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        header,
        content,
      ],
    );
  }
}
