import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'club_model.dart';
import 'clubs_service.dart';

class ClubsListScreen extends StatelessWidget {
  const ClubsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final clubsService = ClubsService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clubs'),
      ),
      body: StreamBuilder<List<Club>>(
        stream: clubsService.getClubs(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final clubs = snapshot.data ?? [];

          if (clubs.isEmpty) {
            return const Center(child: Text('No clubs found'));
          }

          return ListView.builder(
            itemCount: clubs.length,
            itemBuilder: (context, index) {
              final club = clubs[index];
              return ListTile(
                title: Text(club.name),
                subtitle: Text(club.description),
                onTap: () => context.push('/clubs/${club.id}', extra: club),
              );
            },
          );
        },
      ),
    );
  }
}
