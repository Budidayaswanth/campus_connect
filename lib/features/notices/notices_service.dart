import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firebase_service.dart';
import '../../core/local_storage_service.dart';
import '../../core/mock_data.dart';
import 'notice_model.dart';

class NoticesService {
  final CollectionReference? _noticesCollection =
      FirebaseService.isInitialized ? FirebaseFirestore.instance.collection('notices') : null;
  
  static const String _cacheKey = 'cached_notices';

  Stream<List<Notice>> getNotices() {
    if (FirebaseService.isInitialized) {
      return _noticesCollection!.orderBy('date', descending: true).snapshots().map((snapshot) {
        final notices = snapshot.docs.map((doc) => Notice.fromFirestore(doc)).toList();
        _cacheNotices(notices);
        return notices;
      });
    } else {
      final cached = _loadCachedNotices();
      if (cached.isNotEmpty) {
        return Stream.value(cached);
      }
      return Stream.value(MockData.notices);
    }
  }

  void _cacheNotices(List<Notice> notices) {
    final jsonList = notices.map((n) => {
      'id': n.id,
      'title': n.title,
      'content': n.content,
      'date': n.date.toIso8601String(),
    }).toList();
    LocalStorageService.saveToCache(_cacheKey, jsonEncode(jsonList));
  }

  List<Notice> _loadCachedNotices() {
    try {
      final cached = LocalStorageService.getFromCache(_cacheKey);
      if (cached != null) {
        final List<dynamic> jsonList = jsonDecode(cached);
        return jsonList.map((json) => Notice(
          id: json['id'],
          title: json['title'],
          content: json['content'],
          date: DateTime.parse(json['date']),
        )).toList();
      }
    } catch (e) {
      print('Error loading cached notices: $e');
    }
    return [];
  }
}
