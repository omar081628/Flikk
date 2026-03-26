import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'lobby_screen.dart';

class JoinRoomScreen extends StatefulWidget {
  const JoinRoomScreen({super.key});

  @override
  State<JoinRoomScreen> createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends State<JoinRoomScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  void _joinRoom() {
    if (_nameController.text.isNotEmpty && _codeController.text.length == 6) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => LobbyScreen(
            roomCode: _codeController.text.toUpperCase(),
            playerName: _nameController.text,
            isHost: false,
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
            const Text('Join Room', style: AppTheme.heading2),
            const SizedBox(height: 10),
            const Text(
              'Enter your name and the room code',
              style: AppTheme.subtitle,
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _nameController,
              style: AppTheme.bodyLarge,
              decoration: AppTheme.inputDecoration('Your Name'),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _codeController,
              style: AppTheme.codeInput,
              textCapitalization: TextCapitalization.characters,
              maxLength: 6,
              textAlign: TextAlign.center,
              decoration: AppTheme.inputDecoration('Room Code').copyWith(
                counterText: '',
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _joinRoom,
                style: AppTheme.fullWidthButton,
                child: const Text(
                  'Join Room',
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
