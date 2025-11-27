import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firebase_service.dart';
import '../../core/local_storage_service.dart';
import '../../core/mock_data.dart';
import 'event_model.dart';

class EventsService {
  final CollectionReference? _eventsCollection =
      FirebaseService.isInitialized ? FirebaseFirestore.instance.collection('events') : null;
  
  static const String _cacheKey = 'cached_events';

  Stream<List<Event>> getEvents() {
    if (FirebaseService.isInitialized) {
      return _eventsCollection!.orderBy('date').snapshots().map((snapshot) {
        final events = snapshot.docs.map((doc) => Event.fromFirestore(doc)).toList();
        // Cache events
        _cacheEvents(events);
        return events;
      });
    } else {
      // Try to load from cache first
      final cached = _loadCachedEvents();
      if (cached.isNotEmpty) {
        return Stream.value(cached);
      }
      // Fallback to mock data
      return Stream.value(MockData.events);
    }
  }

  Future<void> addEvent(Event event) async {
    if (FirebaseService.isInitialized) {
      await _eventsCollection!.add(event.toMap());
    } else {
      // Add to mock list and cache
      MockData.events.add(event);
      _cacheEvents(MockData.events);
    }
  }

  Future<void> deleteEvent(String id) async {
    if (FirebaseService.isInitialized) {
      await _eventsCollection!.doc(id).delete();
    } else {
      MockData.events.removeWhere((e) => e.id == id);
      _cacheEvents(MockData.events);
    }
  }

  void _cacheEvents(List<Event> events) {
    final jsonList = events.map((e) => {
      'id': e.id,
      'title': e.title,
      'description': e.description,
      'date': e.date.toIso8601String(),
      'location': e.location,
      'organizer': e.organizer,
    }).toList();
    LocalStorageService.saveToCache(_cacheKey, jsonEncode(jsonList));
  }

  List<Event> _loadCachedEvents() {
    try {
      final cached = LocalStorageService.getFromCache(_cacheKey);
      if (cached != null) {
        final List<dynamic> jsonList = jsonDecode(cached);
        return jsonList.map((json) => Event(
          id: json['id'],
          title: json['title'],
          description: json['description'],
          date: DateTime.parse(json['date']),
          location: json['location'],
          organizer: json['organizer'],
        )).toList();
      }
    } catch (e) {
      print('Error loading cached events: $e');
    }
    return [];
  }
}
