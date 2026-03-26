import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'swipe_screen.dart';

class LobbyScreen extends StatelessWidget {
  final String roomCode;
  final String playerName;
  final bool isHost;

  const LobbyScreen({
    super.key,
    required this.roomCode,
    required this.playerName,
    required this.isHost,
  });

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
          children: [
            _buildRoomCodeSection(),
            const SizedBox(height: 50),
            _buildPlayersSection(),
            const Spacer(),
            if (isHost) _buildStartButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildRoomCodeSection() {
    return Column(
      children: [
        const Text('Room Code', style: AppTheme.subtitle),
        const SizedBox(height: 10),
        Text(roomCode, style: AppTheme.roomCode),
        const SizedBox(height: 10),
        const Text(
          'Share this code with your friends!',
          style: AppTheme.bodySmall,
        ),
      ],
    );
  }

  Widget _buildPlayersSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Players', style: AppTheme.heading4),
        const SizedBox(height: 15),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          decoration: AppTheme.cardDecoration,
          child: Row(
            children: [
              const Icon(Icons.person, color: AppTheme.primary),
              const SizedBox(width: 10),
              Text(playerName, style: AppTheme.bodyLarge),
              if (isHost) ...[
                const SizedBox(width: 10),
                _buildHostBadge(),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHostBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Text(
        'Host',
        style: TextStyle(fontSize: 12, color: Colors.white),
      ),
    );
  }

  Widget _buildStartButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SwipeScreen(
                roomCode: roomCode,
                playerName: playerName,
              ),
            ),
          );
        },
        style: AppTheme.fullWidthButton,
        child: const Text(
          'Start Swiping',
          style: TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}
