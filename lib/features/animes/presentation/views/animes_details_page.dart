import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:first_flutter_application/features/animes/presentation/widgets/anime_poster_widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AnimesDetailsPage extends StatelessWidget {
  final AnimeEntity anime;

  const AnimesDetailsPage({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(anime.title)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: AnimePosterWidget(anime: anime)),
              SizedBox(height: 16),
              Text(
                anime.title,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              if (anime.synopsis != null && anime.synopsis!.isNotEmpty)
                Text(anime.synopsis!, style: TextStyle(fontSize: 16)),
              SizedBox(height: 16),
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
              SizedBox(height: 16),
              if (anime.genres.isNotEmpty) ...[
                Text(
                  'Genres',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: anime.genres
                      .map((genre) => Chip(label: Text(genre)))
                      .toList(),
                ),
                SizedBox(height: 16),
              ],
              if (anime.producers.isNotEmpty) ...[
                Text(
                  'Producers',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: anime.producers
                      .map((item) => Chip(label: Text(item)))
                      .toList(),
                ),
                SizedBox(height: 16),
              ],
              if (anime.licensors.isNotEmpty) ...[
                Text(
                  'Licensors',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: anime.licensors
                      .map((item) => Chip(label: Text(item)))
                      .toList(),
                ),
                SizedBox(height: 16),
              ],
              if (anime.studios.isNotEmpty) ...[
                Text(
                  'Studios',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: anime.studios
                      .map((item) => Chip(label: Text(item)))
                      .toList(),
                ),
                SizedBox(height: 16),
              ],
              if (anime.demographics.isNotEmpty) ...[
                Text(
                  'Demographics',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: anime.demographics
                      .map((item) => Chip(label: Text(item)))
                      .toList(),
                ),
                SizedBox(height: 16),
              ],
              if (anime.background != null && anime.background!.isNotEmpty) ...[
                Text(
                  'Background',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(anime.background!),
                SizedBox(height: 16),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Text('$label: ', style: TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
