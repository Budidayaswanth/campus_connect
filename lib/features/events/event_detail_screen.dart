import 'package:flutter/material.dart';
import 'event_model.dart';

class EventDetailScreen extends StatelessWidget {
  final Event event;

  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(event.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Date: ${event.date}', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('Location: ${event.location}', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text('Organizer: ${event.organizer}', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            Text(event.description),
          ],
        ),
      ),
    );
  }
}
