import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MovieCard extends StatelessWidget {
  final Map<String, String> movie;
  final double dragOffset;

  const MovieCard({
    super.key,
    required this.movie,
    required this.dragOffset,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(dragOffset, 0),
      child: Transform.rotate(
        angle: dragOffset * 0.001,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 30),
          decoration: AppTheme.movieCardShadow,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            // ✅ FIX: AspectRatio keeps the 2:3 movie poster ratio
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _buildPoster(),
                  _buildGradientOverlay(),
                  _buildMovieInfo(),
                  if (dragOffset > 50) _buildLikeIndicator(),
                  if (dragOffset < -50) _buildNopeIndicator(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPoster() {
    return Image.network(
      movie['image']!,
      fit: BoxFit.cover,
      // ✅ Added: Shows loading indicator while image loads
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return Container(
          color: Colors.grey[900],
          child: const Center(
            child: CircularProgressIndicator(
              color: AppTheme.primary,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        return Container(
          color: Colors.grey[800],
          child: const Center(
            child: Icon(
              Icons.movie,
              size: 100,
              color: Colors.grey,
            ),
          ),
        );
      },
    );
  }

  Widget _buildGradientOverlay() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      height: 150,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withOpacity(0.9),
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMovieInfo() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              movie['title']!,
              style: AppTheme.heading3,
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                Text(
                  movie['year']!,
                  style: AppTheme.subtitle,
                ),
                const SizedBox(width: 15),
                const Icon(
                  Icons.star,
                  color: AppTheme.rating,
                  size: 18,
                ),
                const SizedBox(width: 5),
                Text(
                  movie['rating']!,
                  style: AppTheme.bodyMedium,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLikeIndicator() {
    return Positioned(
      top: 50,
      left: 30,
      child: Transform.rotate(
        angle: -0.3,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.success, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            'LIKE',
            style: TextStyle(
              color: AppTheme.success,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNopeIndicator() {
    return Positioned(
      top: 50,
      right: 30,
      child: Transform.rotate(
        angle: 0.3,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: AppTheme.error, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Text(
            'NOPE',
            style: TextStyle(
              color: AppTheme.error,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
