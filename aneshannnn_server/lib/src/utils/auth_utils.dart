import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Extracts the authenticated auth user UUID from [session], or throws.
UuidValue requireAuthUserId(Session session) {
  final authInfo = session.authenticated;
  if (authInfo == null) {
    throw StateError('Authentication required.');
  }
  return UuidValue.fromString(authInfo.userIdentifier);
}

/// Loads the caller's [UserProfile] linked to their authenticated session.
Future<UserProfile> requireUserProfile(Session session) async {
  final authUserId = requireAuthUserId(session);
  final profile = await UserProfile.db.findFirstRow(
    session,
    where: (t) => t.authUserId.equals(authUserId),
  );
  if (profile == null) {
    throw StateError(
      'Player profile not found. Please initialize your profile.',
    );
  }
  return profile;
}
