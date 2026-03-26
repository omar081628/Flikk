import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'create_room_screen.dart';
import 'join_room_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🎬', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 20),
            const Text('Flikk', style: AppTheme.heading1),
            const SizedBox(height: 60),
            _buildCreateButton(context),
            const SizedBox(height: 20),
            _buildJoinButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildCreateButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CreateRoomScreen()),
        );
      },
      style: AppTheme.primaryButton,
      child: const Text(
        'Create Room',
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }

  Widget _buildJoinButton(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const JoinRoomScreen()),
        );
      },
      style: AppTheme.secondaryButton,
      child: const Text(
        'Join Room',
        style: TextStyle(fontSize: 18, color: AppTheme.primary),
      ),
    );
  }
}
