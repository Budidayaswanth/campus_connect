import '../features/events/event_model.dart';
import '../features/clubs/club_model.dart';
import '../features/notices/notice_model.dart';

class MockData {
  static final List<Event> events = [
    Event(
      id: '1',
      title: 'Welcome Party',
      description: 'Join us for the freshers welcome party!',
      date: DateTime.now().add(const Duration(days: 2)),
      location: 'Main Auditorium',
      organizer: 'Student Council',
    ),
    Event(
      id: '2',
      title: 'Hackathon 2025',
      description: '24-hour coding marathon.',
      date: DateTime.now().add(const Duration(days: 10)),
      location: 'CS Department',
      organizer: 'Tech Club',
    ),
  ];

  static final List<Club> clubs = [
    Club(
      id: '1',
      name: 'Tech Club',
      description: 'For technology enthusiasts.',
      president: 'Alice',
    ),
    Club(
      id: '2',
      name: 'Music Club',
      description: 'Jamming sessions every Friday.',
      president: 'Bob',
    ),
  ];

  static final List<Notice> notices = [
    Notice(
      id: '1',
      title: 'Exam Schedule',
      content: 'Mid-term exams start next week.',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Notice(
      id: '2',
      title: 'Holiday Announcement',
      content: 'College will be closed on Monday.',
      date: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];
}
