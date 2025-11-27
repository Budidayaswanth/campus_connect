import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'event_model.dart';
import 'events_service.dart';
import '../../shared/widgets/custom_widgets.dart';
import '../../core/theme.dart';

class EventsListScreen extends StatelessWidget {
  const EventsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final eventsService = EventsService();

    return Scaffold(
      body: RefreshIndicator(
        onRefresh: () async {
          // Trigger rebuild
          await Future.delayed(const Duration(seconds: 1));
        },
        child: StreamBuilder<List<Event>>(
          stream: eventsService.getEvents(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.error_outline, size: 64, color: AppTheme.errorColor),
                    const SizedBox(height: 16),
                    Text('Error: ${snapshot.error}'),
                  ],
                ),
              );
            }

            if (snapshot.connectionState == ConnectionState.waiting) {
              return ListView.builder(
                itemCount: 5,
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: ShimmerLoading(
                    width: double.infinity,
                    height: 120,
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              );
            }

            final events = snapshot.data ?? [];

            if (events.isEmpty) {
              return const EmptyState(
                message: 'No events found',
                icon: Icons.event_busy,
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: events.length,
              itemBuilder: (context, index) {
                final event = events[index];
                return EventCard(
                  title: event.title,
                  subtitle: event.location,
                  date: '${event.date.day}/${event.date.month}/${event.date.year}',
                  icon: Icons.event,
                  onTap: () => context.push('/events/${event.id}', extra: event),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/events/create'),
        icon: const Icon(Icons.add),
        label: const Text('Create Event'),
      ),
    );
  }
}
