import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../data/models/company_link.dart';
import '../data/models/contact_message.dart';
import '../data/models/day_stats.dart';
import '../data/models/visit.dart';
import 'browser_info.dart';
import 'visitor_stats.dart';

/// Everything `/admin` needs. Tests use a fake.
///
/// The page itself holds no secret: firestore.rules let only the owner's
/// verified Google account read visits, stats and links.
abstract class AdminService {
  /// Whether somebody is signed in, then every change.
  Stream<bool> get signedIn;
  Future<void> signIn();
  Future<void> signOut();

  Future<List<DayStats>> stats(int days);
  Stream<List<Visit>> visits();
  Stream<List<ContactMessage>> messages();
  Stream<List<CompanyLink>> links();
  Future<void> addLink(CompanyLink link);
  Future<void> removeLink(String code);

  /// Called once data has loaded, i.e. this really is the owner's browser.
  void markOwner();
}

class FirebaseAdminService implements AdminService {
  static const int visitLimit = 100;

  FirebaseFirestore get _db => FirebaseFirestore.instance;

  @override
  Stream<bool> get signedIn => FirebaseAuth.instance.authStateChanges().map((u) => u != null);

  @override
  Future<void> signIn() =>
      FirebaseAuth.instance.signInWithPopup(GoogleAuthProvider()..setCustomParameters({'prompt': 'select_account'}));

  @override
  Future<void> signOut() => FirebaseAuth.instance.signOut();

  @override
  Future<List<DayStats>> stats(int days) async {
    final ids = VisitorStats.lastDayIds(days);
    final docs = await Future.wait(ids.map((d) => _db.collection('stats').doc(d).get()));
    return [for (var i = 0; i < ids.length; i++) DayStats.fromMap(ids[i], docs[i].data())];
  }

  @override
  Stream<List<Visit>> visits() => _db
      .collection('visits')
      .orderBy('at', descending: true)
      .limit(visitLimit)
      .snapshots()
      .map((s) => [for (final d in s.docs) Visit.fromMap(d.data(), (d.data()['at'] as Timestamp?)?.toDate())]);

  @override
  Stream<List<ContactMessage>> messages() => _db
      .collection('messages')
      .orderBy('createdAt', descending: true)
      .limit(50)
      .snapshots()
      .map((s) => [
            for (final d in s.docs) ContactMessage.fromMap(d.data(), (d.data()['createdAt'] as Timestamp?)?.toDate()),
          ]);

  @override
  Stream<List<CompanyLink>> links() => _db
      .collection('links')
      .orderBy('createdAt', descending: true)
      .snapshots()
      .map((s) => [for (final d in s.docs) CompanyLink.fromMap(d.id, d.data())]);

  @override
  Future<void> addLink(CompanyLink link) => _db
      .collection('links')
      .doc(link.code)
      .set({
        'name': link.name,
        if (link.linkedin != null) 'linkedin': link.linkedin,
        'createdAt': FieldValue.serverTimestamp(),
      });

  @override
  Future<void> removeLink(String code) => _db.collection('links').doc(code).delete();

  @override
  void markOwner() => BrowserInfo.storageSet(VisitorStats.ownerKey, '1');
}
