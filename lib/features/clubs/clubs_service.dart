import 'dart:convert';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/firebase_service.dart';
import '../../core/local_storage_service.dart';
import '../../core/mock_data.dart';
import 'club_model.dart';

class ClubsService {
  final CollectionReference? _clubsCollection =
      FirebaseService.isInitialized ? FirebaseFirestore.instance.collection('clubs') : null;
  
  static const String _cacheKey = 'cached_clubs';

  Stream<List<Club>> getClubs() {
    if (FirebaseService.isInitialized) {
      return _clubsCollection!.snapshots().map((snapshot) {
        final clubs = snapshot.docs.map((doc) => Club.fromFirestore(doc)).toList();
        _cacheClubs(clubs);
        return clubs;
      });
    } else {
      final cached = _loadCachedClubs();
      if (cached.isNotEmpty) {
        return Stream.value(cached);
      }
      return Stream.value(MockData.clubs);
    }
  }

  Future<void> joinClub(String clubId, String userId) async {
    if (FirebaseService.isInitialized) {
      await _clubsCollection!.doc(clubId).collection('members').doc(userId).set({
        'joinedAt': FieldValue.serverTimestamp(),
      });
    } else {
      print('Mock: User $userId joined club $clubId');
    }
  }

  void _cacheClubs(List<Club> clubs) {
    final jsonList = clubs.map((c) => {
      'id': c.id,
      'name': c.name,
      'description': c.description,
      'president': c.president,
    }).toList();
    LocalStorageService.saveToCache(_cacheKey, jsonEncode(jsonList));
  }

  List<Club> _loadCachedClubs() {
    try {
      final cached = LocalStorageService.getFromCache(_cacheKey);
      if (cached != null) {
        final List<dynamic> jsonList = jsonDecode(cached);
        return jsonList.map((json) => Club(
          id: json['id'],
          name: json['name'],
          description: json['description'],
          president: json['president'],
        )).toList();
      }
    } catch (e) {
      print('Error loading cached clubs: $e');
    }
    return [];
  }
}
