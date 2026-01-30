// lib/auth/auth_service.dart
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  AuthService._();
  static final instance = AuthService._();
  final ValueNotifier<bool> authFlowBusy = ValueNotifier(false);
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;
  final _analytics = FirebaseAnalytics.instance;
  Future<String?>? _tokenFuture;
  String? _cachedToken;
  StreamSubscription<User?>? _sub;
  StreamSubscription<User?>? _tokenSub;

  Future<void> bootstrap() async {
    _tokenSub = _auth.idTokenChanges().listen((user) {
      if (user == null) _cachedToken = null;
      // do NOT call getIdToken() here
    });

    _sub = _auth.authStateChanges().listen((user) async {
      await _analytics.setUserId(id: user?.uid);
    });
  }

  // --- Sign-in methods ---
  Future<UserCredential> signInEmail(String email, String password) =>
      _auth.signInWithEmailAndPassword(email: email, password: password);

  Future<void> signOut() => _auth.signOut();

  Future<String?> getIdToken({bool forceRefresh = false}) async {
    final user = _auth.currentUser;
    if (user == null) return null;

    // Dedupe ALL token fetches
    if (_tokenFuture != null) return _tokenFuture!;

    _tokenFuture = user.getIdToken(forceRefresh).then((t) {
      _cachedToken = t;
      return t;
    }).whenComplete(() {
      _tokenFuture = null;
    });

    return _tokenFuture!;
  }

  String? peekToken() => _cachedToken;

  User? get user => _auth.currentUser;
  Stream<User?> get authState => _auth.idTokenChanges();

  Future<void> ensureUserDoc({
    required String contactId,
    String role = 'customer',
    String approvalStatus = 'approved',
  }) async {
    final u = _auth.currentUser;
    if (u == null) throw Exception('User not logged in');

    final ref = _db.collection('users').doc(u.uid);
    final snap = await ref.get();
    final data = snap.data() ?? {};

    final needsRole = data['role'] != role;
    final needsApproval = data['approvalStatus'] != approvalStatus;
    final hasContact =
        data['contact_id'] != null && data['contact_id'].toString().isNotEmpty;
    final needsEmail = (data['email'] == null || (data['email'] as String).isEmpty);

    if (needsRole || needsApproval || !hasContact || needsEmail) {
      await ref.set({
        'role': role,
        'approvalStatus': approvalStatus,
        'contact_id': contactId,
        'email': u.email,
        'display_name': u.displayName ?? '',
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }
  }

  /// The adapter expects HubSpot Contact ID passed in the URL.
  /// Backend said it is stored in Firestore, not in JWT claims.
  Future<String> getContactId() async {
    final u = _auth.currentUser;
    if (u == null) throw Exception('User not logged in');

    final doc = await _db.collection('users').doc(u.uid).get();
    final data = doc.data();

    final contactId = data?['contact_id']?.toString();
    if (contactId == null || contactId.isEmpty) {
      throw Exception('contact_id missing in Firestore users/${u.uid}');
    }
    return contactId;
  }

  Future<void> dispose() async {
    await _sub?.cancel();
    await _tokenSub?.cancel();
  }
}
