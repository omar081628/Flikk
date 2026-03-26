import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/dummy_movies.dart';
import '../widgets/movie_card.dart';
import 'results_screen.dart';

class SwipeScreen extends StatefulWidget {
  final String roomCode;
  final String playerName;

  const SwipeScreen({
    super.key,
    required this.roomCode,
    required this.playerName,
  });

  @override
  State<SwipeScreen> createState() => _SwipeScreenState();
}

class _SwipeScreenState extends State<SwipeScreen> {
  int _currentIndex = 0;
  double _dragOffset = 0;
  final List<String> _likedMovies = [];
  final List<Map<String, String>> _movies = DummyMovies.movies;

  void _onSwipeLeft() {
    if (_currentIndex < _movies.length) {
      setState(() {
        _currentIndex++;
        _dragOffset = 0;
      });
      _checkIfDone();
    }
  }

  void _onSwipeRight() {
    if (_currentIndex < _movies.length) {
      _likedMovies.add(_movies[_currentIndex]['title']!);
      setState(() {
        _currentIndex++;
        _dragOffset = 0;
      });
      _checkIfDone();
    }
  }

  void _checkIfDone() {
    if (_currentIndex >= _movies.length) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(
            roomCode: widget.roomCode,
            likedMovies: _likedMovies,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentIndex >= _movies.length) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppTheme.primary),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Room: ${widget.roomCode}'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildProgressIndicator(),
          const SizedBox(height: 20),
          _buildMovieCard(),
          const SizedBox(height: 20),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildProgressIndicator() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Row(
        children: [
          Text(
            '${_currentIndex + 1}/${_movies.length}',
            style: AppTheme.bodySmall,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: LinearProgressIndicator(
              value: (_currentIndex + 1) / _movies.length,
              backgroundColor: Colors.grey.withOpacity(0.3),
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMovieCard() {
    return Expanded(
      child: GestureDetector(
        onHorizontalDragUpdate: (details) {
          setState(() {
            _dragOffset += details.delta.dx;
          });
        },
        onHorizontalDragEnd: (details) {
          if (_dragOffset > 100) {
            _onSwipeRight();
          } else if (_dragOffset < -100) {
            _onSwipeLeft();
          } else {
            setState(() {
              _dragOffset = 0;
            });
          }
        },
        child: MovieCard(
          movie: _movies[_currentIndex],
          dragOffset: _dragOffset,
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildPassButton(),
          const SizedBox(width: 50),
          _buildLikeButton(),
        ],
      ),
    );
  }

  Widget _buildPassButton() {
    return GestureDetector(
      onTap: _onSwipeLeft,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.error, width: 2),
        ),
        child: const Icon(Icons.close, color: AppTheme.error, size: 35),
      ),
    );
  }

  Widget _buildLikeButton() {
    return GestureDetector(
      onTap: _onSwipeRight,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppTheme.success, width: 2),
        ),
        child: const Icon(Icons.favorite, color: AppTheme.success, size: 35),
      ),
    );
  }
}
