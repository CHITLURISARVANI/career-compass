import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:logger/logger.dart';
import '../models/user_model.dart';
import '../models/chat_message_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final Logger _logger = Logger();

  // ── User Operations ───────────────────────────────────────────────────────

  /// Stream of real-time user data
  Stream<UserModel?> userStream(String uid) {
    return _db.collection('users').doc(uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserModel.fromFirestore(doc);
    });
  }

  /// Get user once
  Future<UserModel?> getUser(String uid) async {
    try {
      final doc = await _db.collection('users').doc(uid).get();
      if (!doc.exists) return null;
      return UserModel.fromFirestore(doc);
    } catch (e) {
      _logger.e('Get user error: $e');
      return null;
    }
  }

  /// Update user level selection
  Future<void> updateUserLevel(String uid, UserLevel level) async {
    await _db.collection('users').doc(uid).update({
      'level': level.name,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  /// Update user career path
  Future<void> updateCareerPath(String uid, CareerPath path) async {
    await _db.collection('users').doc(uid).update({
      'careerPath': path.name,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  /// Update engineering branch
  Future<void> updateEngineeringBranch(
      String uid, EngineeringBranch branch) async {
    await _db.collection('users').doc(uid).update({
      'engineeringBranch': branch.name,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  /// Mark onboarding as complete
  Future<void> completeOnboarding(String uid) async {
    await _db.collection('users').doc(uid).update({
      'onboardingComplete': true,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  /// Update user profile
  Future<void> updateProfile(String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).update({
      ...data,
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  /// Increment tasks completed
  Future<void> incrementTasksCompleted(String uid) async {
    await _db.collection('users').doc(uid).update({
      'tasksCompleted': FieldValue.increment(1),
      'updatedAt': Timestamp.fromDate(DateTime.now()),
    });
  }

  // ── Chat History Operations ───────────────────────────────────────────────

  /// Stream chat messages for a user
  Stream<List<ChatMessage>> chatStream(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('chats')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .map((snap) => snap.docs.map(ChatMessage.fromFirestore).toList());
  }

  /// Save a message to Firestore
  Future<void> saveMessage(String uid, ChatMessage message) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('chats')
        .add(message.toFirestore());
  }

  /// Clear chat history
  Future<void> clearChatHistory(String uid) async {
    final batch = _db.batch();
    final docs = await _db
        .collection('users')
        .doc(uid)
        .collection('chats')
        .get();
    for (final doc in docs.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  // ── Resources ─────────────────────────────────────────────────────────────

  /// Get resources by career path
  Future<List<Map<String, dynamic>>> getResources(String careerPath) async {
    try {
      final snap = await _db
          .collection('resources')
          .where('careerPaths', arrayContains: careerPath)
          .limit(20)
          .get();
      return snap.docs.map((d) => {'id': d.id, ...d.data()}).toList();
    } catch (e) {
      _logger.e('Get resources error: $e');
      return [];
    }
  }

  /// Save a resource (bookmark)
  Future<void> bookmarkResource(String uid, String resourceId) async {
    await _db.collection('users').doc(uid).update({
      'savedResources': FieldValue.arrayUnion([resourceId]),
    });
  }
}
