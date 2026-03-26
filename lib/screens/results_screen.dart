import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'home_screen.dart';

class ResultsScreen extends StatelessWidget {
  final String roomCode;
  final List<String> likedMovies;

  const ResultsScreen({
    super.key,
    required this.roomCode,
    required this.likedMovies,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Results'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 30),
            _buildLikedMoviesList(),
            _buildHomeButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const Text('🎉', style: TextStyle(fontSize: 60)),
        const SizedBox(height: 20),
        const Text('Swiping Complete!', style: AppTheme.heading3),
        const SizedBox(height: 10),
        Text(
          'You liked ${likedMovies.length} movies',
          style: AppTheme.subtitle,
        ),
      ],
    );
  }

  Widget _buildLikedMoviesList() {
    return Expanded(
      child: likedMovies.isEmpty
          ? const Center(
              child: Text('No movies liked', style: AppTheme.subtitle),
            )
          : ListView.builder(
              itemCount: likedMovies.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(15),
                  decoration: AppTheme.cardDecoration,
                  child: Row(
                    children: [
                      const Icon(Icons.favorite, color: AppTheme.primary),
                      const SizedBox(width: 15),
                      Text(likedMovies[index], style: AppTheme.bodyLarge),
                    ],
                  ),
                );
              },
            ),
    );
  }

  Widget _buildHomeButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const HomeScreen()),
            (route) => false,
          );
        },
        style: AppTheme.fullWidthButton,
        child: const Text(
          'Back to Home',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}
