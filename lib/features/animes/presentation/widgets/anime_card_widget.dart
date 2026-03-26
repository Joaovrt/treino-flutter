import 'package:first_flutter_application/features/animes/domain/entities/anime_entity.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AnimeCardWidget extends StatelessWidget {
  final AnimeEntity anime;

  const AnimeCardWidget({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 165,
      margin: EdgeInsets.only(right: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  anime.image,
                  height: 220,
                  width: 165,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    anime.type?.toString().toUpperCase() ?? '',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Colors.yellow,
                        size: 16,
                      ),
                      SizedBox(width: 4),
                      Text(
                        anime.score != null
                            ? anime.score!.toStringAsFixed(2)
                            : 'N/A',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 40,
                right: 8,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    anime.rank != null
                        ? '# ${NumberFormat('#,##0', 'pt_BR').format(anime.rank!)}'
                        : '# ?',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            anime.title,
            textAlign: TextAlign.left,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.video_library, size: 16),
              SizedBox(width: 4),
              Text(
                anime.episodes != null && anime.episodes! > 0
                    ? NumberFormat(
                        '#,##0',
                        'pt_BR',
                      ).format(anime.episodes!)
                    : '?',
              ),
              Spacer(),
              Text(
                NumberFormat(
                  '#,##0',
                  'pt_BR',
                ).format(anime.members ?? 0),
              ),
              SizedBox(width: 4),
              Icon(Icons.person, size: 16),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Text(
                anime.aired != null && anime.aired != ''
                    ? DateFormat('dd/MM/yyyy', 'pt_BR').format(
                        DateTime.parse(anime.aired!),
                      )
                    : '?',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              Spacer(),
              Text(
                anime.status?.toString() ?? '',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
          SizedBox(height: 4),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: 50),
            child: Wrap(
              spacing: 4,
              runSpacing: 4,
              children: anime.genres
                  .map(
                    (genre) => Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(
                          alpha: 0.8,
                        ),
                        borderRadius: BorderRadius.circular(
                          8,
                        ),
                      ),
                      child: Text(
                        genre,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
