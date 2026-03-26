import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'lobby_screen.dart';

class CreateRoomScreen extends StatefulWidget {
  const CreateRoomScreen({super.key});

  @override
  State<CreateRoomScreen> createState() => _CreateRoomScreenState();
}

class _CreateRoomScreenState extends State<CreateRoomScreen> {
  final TextEditingController _nameController = TextEditingController();

  String _generateRoomCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    return List.generate(6, (index) {
      final randomIndex = DateTime.now().microsecondsSinceEpoch % chars.length;
      return chars[(randomIndex + index * 7) % chars.length];
    }).join();
  }

  void _createRoom() {
    if (_nameController.text.isNotEmpty) {
      final roomCode = _generateRoomCode();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LobbyScreen(
            roomCode: roomCode,
            playerName: _nameController.text,
            isHost: true,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Create Room', style: AppTheme.heading2),
            const SizedBox(height: 10),
            const Text(
              'Enter your name to create a new room',
              style: AppTheme.subtitle,
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _nameController,
              style: AppTheme.bodyLarge,
              decoration: AppTheme.inputDecoration('Your Name'),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _createRoom,
                style: AppTheme.fullWidthButton,
                child: const Text(
                  'Create Room',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
