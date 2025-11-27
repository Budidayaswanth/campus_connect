import 'package:flutter/material.dart';
import 'club_model.dart';
import 'clubs_service.dart';
import 'package:provider/provider.dart';
import '../auth/auth_service.dart';

class ClubDetailScreen extends StatelessWidget {
  final Club club;

  const ClubDetailScreen({super.key, required this.club});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(club.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('President: ${club.president}', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Text(club.description),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                final authService = Provider.of<AuthService>(context, listen: false);
                if (authService.user != null) {
                  await ClubsService().joinClub(club.id, authService.user!.uid);
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Joined club successfully!')),
                    );
                  }
                }
              },
              child: const Text('Join Club'),
            ),
          ],
        ),
      ),
    );
  }
}
