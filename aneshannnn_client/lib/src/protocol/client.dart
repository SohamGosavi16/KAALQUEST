/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:aneshannnn_client/src/protocol/challenge.dart' as _iyn32etr;
import 'package:aneshannnn_client/src/protocol/challenge_submission.dart'
    as _ilxtvws1;
import 'package:aneshannnn_client/src/protocol/content_coverage_report.dart'
    as _i4qthavf;
import 'package:aneshannnn_client/src/protocol/expedition.dart' as _i3cug2mm;
import 'package:aneshannnn_client/src/protocol/expedition_destination_info.dart'
    as _isetmm0e;
import 'package:aneshannnn_client/src/protocol/expedition_details.dart'
    as _i51apjj3;
import 'package:aneshannnn_client/src/protocol/expedition_event.dart'
    as _iojbt73f;
import 'package:aneshannnn_client/src/protocol/expedition_geo_guess.dart'
    as _ihcj2xlq;
import 'package:aneshannnn_client/src/protocol/expedition_history_entry.dart'
    as _inv7kfec;
import 'package:aneshannnn_client/src/protocol/expedition_stage.dart'
    as _iu7shh6q;
import 'package:aneshannnn_client/src/protocol/expedition_state.dart'
    as _ib4mgy41;
import 'package:aneshannnn_client/src/protocol/global_heritage_result.dart'
    as _ig96bpbr;
import 'package:aneshannnn_client/src/protocol/greetings/greeting.dart'
    as _icow1rhe;
import 'package:aneshannnn_client/src/protocol/heritage_detail_bundle.dart'
    as _iyjt3ze7;
import 'package:aneshannnn_client/src/protocol/heritage_enrichment.dart'
    as _ion9lrso;
import 'package:aneshannnn_client/src/protocol/heritage_image.dart'
    as _ispz3nj7;
import 'package:aneshannnn_client/src/protocol/heritage_site.dart' as _ibxwk7h4;
import 'package:aneshannnn_client/src/protocol/historical_fact.dart'
    as _iz5tbtp8;
import 'package:aneshannnn_client/src/protocol/leaderboard_entry.dart'
    as _iyakuhv1;
import 'package:aneshannnn_client/src/protocol/nearby_heritage_site.dart'
    as _ie59344r;
import 'package:aneshannnn_client/src/protocol/player_progress.dart'
    as _i9pfggcp;
import 'package:aneshannnn_client/src/protocol/player_stats.dart' as _ih3ju4am;
import 'package:aneshannnn_client/src/protocol/street_imagery_item.dart'
    as _iv9zfvad;
import 'package:aneshannnn_client/src/protocol/street_view_game_result.dart'
    as _iqkob1jp;
import 'package:aneshannnn_client/src/protocol/street_view_round_reveal.dart'
    as _il8oqu17;
import 'package:aneshannnn_client/src/protocol/street_view_round_view.dart'
    as _irdilfaq;
import 'package:aneshannnn_client/src/protocol/user_profile.dart' as _ipmiouga;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Handles challenge retrieval, server-side verification, and XP awards.
/// {@category Endpoint}
class EndpointChallenge extends _isc.EndpointRef {
  EndpointChallenge(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'challenge';

  /// Lists active challenges for a heritage site (without expected answers).
  _ida.Future<List<_iyn32etr.Challenge>> getChallengesForSite(
    int siteId, {
    int? difficulty,
    bool? completedOnly,
    bool? includeExpeditionOnly,
  }) => caller.callServerEndpoint<List<_iyn32etr.Challenge>>(
    'challenge',
    'getChallengesForSite',
    {
      'siteId': siteId,
      'difficulty': difficulty,
      'completedOnly': completedOnly,
      'includeExpeditionOnly': includeExpeditionOnly,
    },
  );

  /// Paginated global heritage site query for Individual Challenges filtering.
  _ida.Future<_ig96bpbr.GlobalHeritageResult> getSitesForChallenges({
    String? country,
    String? category,
    String? searchQuery,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<_ig96bpbr.GlobalHeritageResult>(
    'challenge',
    'getSitesForChallenges',
    {
      'country': country,
      'category': category,
      'searchQuery': searchQuery,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Returns live content coverage and quality metrics across all sites.
  _ida.Future<_i4qthavf.ContentCoverageReport> getContentCoverageReport() =>
      caller.callServerEndpoint<_i4qthavf.ContentCoverageReport>(
        'challenge',
        'getContentCoverageReport',
        {},
      );

  /// Returns a single active challenge without exposing its expected answer.
  _ida.Future<_iyn32etr.Challenge?> getChallengeDetails(int challengeId) =>
      caller.callServerEndpoint<_iyn32etr.Challenge?>(
        'challenge',
        'getChallengeDetails',
        {'challengeId': challengeId},
      );

  /// Returns distinct challenge IDs already approved for the current player.
  _ida.Future<List<int>> getCompletedChallengeIds({int? siteId}) =>
      caller.callServerEndpoint<List<int>>(
        'challenge',
        'getCompletedChallengeIds',
        {'siteId': siteId},
      );

  /// Submits and validates a quiz or riddle answer on the server.
  _ida.Future<_ilxtvws1.ChallengeSubmission> submitAnswer({
    required int challengeId,
    required String answerText,
    int? expeditionId,
  }) => caller.callServerEndpoint<_ilxtvws1.ChallengeSubmission>(
    'challenge',
    'submitAnswer',
    {
      'challengeId': challengeId,
      'answerText': answerText,
      'expeditionId': expeditionId,
    },
  );

  /// Submits a photo evidence object-storage reference (never raw bytes).
  _ida.Future<_ilxtvws1.ChallengeSubmission> submitPhoto({
    required int challengeId,
    required String photoStoragePath,
    double? latitude,
    double? longitude,
    int? expeditionId,
  }) => caller.callServerEndpoint<_ilxtvws1.ChallengeSubmission>(
    'challenge',
    'submitPhoto',
    {
      'challengeId': challengeId,
      'photoStoragePath': photoStoragePath,
      'latitude': latitude,
      'longitude': longitude,
      'expeditionId': expeditionId,
    },
  );

  /// Submits a GPS check-in and validates it against the challenge geofence.
  _ida.Future<_ilxtvws1.ChallengeSubmission> submitGps({
    required int challengeId,
    required double latitude,
    required double longitude,
    int? expeditionId,
  }) => caller.callServerEndpoint<_ilxtvws1.ChallengeSubmission>(
    'challenge',
    'submitGps',
    {
      'challengeId': challengeId,
      'latitude': latitude,
      'longitude': longitude,
      'expeditionId': expeditionId,
    },
  );
}

/// Manages multiplayer expeditions, membership, lifecycle, and live streams.
/// {@category Endpoint}
class EndpointExpedition extends _isc.EndpointRef {
  EndpointExpedition(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'expedition';

  /// Creates an expedition room with a unique room code and registers host.
  _ida.Future<_i51apjj3.ExpeditionDetails> createExpedition({
    required int heritageSiteId,
    required String title,
    required int maxMembers,
    required bool isPublic,
  }) => caller.callServerEndpoint<_i51apjj3.ExpeditionDetails>(
    'expedition',
    'createExpedition',
    {
      'heritageSiteId': heritageSiteId,
      'title': title,
      'maxMembers': maxMembers,
      'isPublic': isPublic,
    },
  );

  /// Joins an expedition using its room code with duplicate/capacity checks.
  _ida.Future<_i51apjj3.ExpeditionDetails> joinExpedition(String roomCode) =>
      caller.callServerEndpoint<_i51apjj3.ExpeditionDetails>(
        'expedition',
        'joinExpedition',
        {'roomCode': roomCode},
      );

  /// Returns expedition details and members for authorized callers.
  _ida.Future<_i51apjj3.ExpeditionDetails> getExpeditionDetails(
    int expeditionId,
  ) => caller.callServerEndpoint<_i51apjj3.ExpeditionDetails>(
    'expedition',
    'getExpeditionDetails',
    {'expeditionId': expeditionId},
  );

  /// Allows any active expedition member to suggest an active heritage site.
  _ida.Future<List<_isetmm0e.ExpeditionDestinationInfo>> suggestDestination({
    required int expeditionId,
    required int heritageSiteId,
  }) => caller.callServerEndpoint<List<_isetmm0e.ExpeditionDestinationInfo>>(
    'expedition',
    'suggestDestination',
    {
      'expeditionId': expeditionId,
      'heritageSiteId': heritageSiteId,
    },
  );

  /// Toggles the current player's vote on a suggested/selected destination.
  _ida.Future<List<_isetmm0e.ExpeditionDestinationInfo>> toggleDestinationVote({
    required int expeditionId,
    required int heritageSiteId,
  }) => caller.callServerEndpoint<List<_isetmm0e.ExpeditionDestinationInfo>>(
    'expedition',
    'toggleDestinationVote',
    {
      'expeditionId': expeditionId,
      'heritageSiteId': heritageSiteId,
    },
  );

  /// Allows the host to confirm and reorder the selected itinerary (1+ sites).
  _ida.Future<List<_isetmm0e.ExpeditionDestinationInfo>> confirmItinerary({
    required int expeditionId,
    required List<int> orderedSiteIds,
  }) => caller.callServerEndpoint<List<_isetmm0e.ExpeditionDestinationInfo>>(
    'expedition',
    'confirmItinerary',
    {
      'expeditionId': expeditionId,
      'orderedSiteIds': orderedSiteIds,
    },
  );

  /// Allows the host to transition an expedition from lobby to active.
  _ida.Future<_i3cug2mm.Expedition> startExpedition(int expeditionId) =>
      caller.callServerEndpoint<_i3cug2mm.Expedition>(
        'expedition',
        'startExpedition',
        {'expeditionId': expeditionId},
      );

  /// Host-controlled server-authoritative progression through expedition stages.
  _ida.Future<_ib4mgy41.ExpeditionState> advanceStage({
    required int expeditionId,
    _iu7shh6q.ExpeditionStage? targetStage,
  }) => caller.callServerEndpoint<_ib4mgy41.ExpeditionState>(
    'expedition',
    'advanceStage',
    {
      'expeditionId': expeditionId,
      'targetStage': targetStage,
    },
  );

  /// Submits a synchronized team quiz answer during `teamQuiz` stage.
  _ida.Future<_ilxtvws1.ChallengeSubmission> submitExpeditionQuizAnswer({
    required int expeditionId,
    required int challengeId,
    required String answerText,
  }) => caller.callServerEndpoint<_ilxtvws1.ChallengeSubmission>(
    'expedition',
    'submitExpeditionQuizAnswer',
    {
      'expeditionId': expeditionId,
      'challengeId': challengeId,
      'answerText': answerText,
    },
  );

  /// Submits an independent GeoGuessr coordinate guess for the current site.
  _ida.Future<_ihcj2xlq.ExpeditionGeoGuess> submitExpeditionGeoGuess({
    required int expeditionId,
    required double latitude,
    required double longitude,
  }) => caller.callServerEndpoint<_ihcj2xlq.ExpeditionGeoGuess>(
    'expedition',
    'submitExpeditionGeoGuess',
    {
      'expeditionId': expeditionId,
      'latitude': latitude,
      'longitude': longitude,
    },
  );

  /// Returns GeoGuessr results for a site once revealed or after caller submitted.
  _ida.Future<List<_ihcj2xlq.ExpeditionGeoGuess>> getExpeditionGeoResults({
    required int expeditionId,
    required int heritageSiteId,
  }) => caller.callServerEndpoint<List<_ihcj2xlq.ExpeditionGeoGuess>>(
    'expedition',
    'getExpeditionGeoResults',
    {
      'expeditionId': expeditionId,
      'heritageSiteId': heritageSiteId,
    },
  );

  /// Allows the host to complete an expedition and credit member counts.
  _ida.Future<_i3cug2mm.Expedition> endExpedition(int expeditionId) =>
      caller.callServerEndpoint<_i3cug2mm.Expedition>(
        'expedition',
        'endExpedition',
        {'expeditionId': expeditionId},
      );

  /// Leaves an expedition, safely transferring host role or cancelling if empty.
  _ida.Future<_i3cug2mm.Expedition> leaveExpedition(int expeditionId) =>
      caller.callServerEndpoint<_i3cug2mm.Expedition>(
        'expedition',
        'leaveExpedition',
        {'expeditionId': expeditionId},
      );

  /// Broadcasts player presence updates to authorized expedition members.
  _ida.Future<void> updatePresence({
    required int expeditionId,
    required bool isPresent,
  }) => caller.callServerEndpoint<void>(
    'expedition',
    'updatePresence',
    {
      'expeditionId': expeditionId,
      'isPresent': isPresent,
    },
  );

  /// Broadcasts an ephemeral live GPS update to active expedition members.
  /// Locations are never persisted to PostgreSQL for player privacy.
  _ida.Future<void> updateLocation({
    required int expeditionId,
    required double latitude,
    required double longitude,
    double? accuracyMeters,
  }) => caller.callServerEndpoint<void>(
    'expedition',
    'updateLocation',
    {
      'expeditionId': expeditionId,
      'latitude': latitude,
      'longitude': longitude,
      'accuracyMeters': accuracyMeters,
    },
  );

  /// Streams real-time expedition events to authorized active members only.
  _ida.Stream<_iojbt73f.ExpeditionEvent> watchExpedition(int expeditionId) =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iojbt73f.ExpeditionEvent>,
        _iojbt73f.ExpeditionEvent
      >(
        'expedition',
        'watchExpedition',
        {'expeditionId': expeditionId},
        {},
      );
}

/// Location-based heritage site discovery, Wikipedia/Wikidata enrichment,
/// Wikimedia Commons gallery, Mapillary street imagery, and verified facts.
/// {@category Endpoint}
class EndpointHeritage extends _isc.EndpointRef {
  EndpointHeritage(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'heritage';

  /// Finds active heritage sites within [radiusMeters] using indexed bbox query.
  _ida.Future<List<_ie59344r.NearbyHeritageSite>> findNearby({
    required double latitude,
    required double longitude,
    required double radiusMeters,
    required int limit,
  }) => caller.callServerEndpoint<List<_ie59344r.NearbyHeritageSite>>(
    'heritage',
    'findNearby',
    {
      'latitude': latitude,
      'longitude': longitude,
      'radiusMeters': radiusMeters,
      'limit': limit,
    },
  );

  /// Lists active heritage sites ordered by name for site selectors.
  _ida.Future<List<_ibxwk7h4.HeritageSite>> listActiveSites({
    required int limit,
  }) => caller.callServerEndpoint<List<_ibxwk7h4.HeritageSite>>(
    'heritage',
    'listActiveSites',
    {'limit': limit},
  );

  /// Queries global heritage sites by bounding box, search query, category,
  /// country, or district, returning spatial clusters at low zoom levels.
  _ida.Future<_ig96bpbr.GlobalHeritageResult> queryGlobalSites({
    double? minLat,
    double? maxLat,
    double? minLon,
    double? maxLon,
    required double zoom,
    String? query,
    String? unescoCategory,
    String? appCategory,
    String? country,
    String? district,
    required bool includeComponents,
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<_ig96bpbr.GlobalHeritageResult>(
    'heritage',
    'queryGlobalSites',
    {
      'minLat': minLat,
      'maxLat': maxLat,
      'minLon': minLon,
      'maxLon': maxLon,
      'zoom': zoom,
      'query': query,
      'unescoCategory': unescoCategory,
      'appCategory': appCategory,
      'country': country,
      'district': district,
      'includeComponents': includeComponents,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Lists distinct countries represented in active heritage sites using a
  /// lightweight column-only query instead of transferring full site rows.
  _ida.Future<List<String>> listCountries() =>
      caller.callServerEndpoint<List<String>>(
        'heritage',
        'listCountries',
        {},
      );

  /// Returns details for a single active heritage site.
  _ida.Future<_ibxwk7h4.HeritageSite?> getSiteDetails(int siteId) =>
      caller.callServerEndpoint<_ibxwk7h4.HeritageSite?>(
        'heritage',
        'getSiteDetails',
        {'siteId': siteId},
      );

  /// Returns verified and published historical facts for a heritage site.
  _ida.Future<List<_iz5tbtp8.HistoricalFact>> getVerifiedFacts(
    int siteId, {
    required int limit,
    required int offset,
  }) => caller.callServerEndpoint<List<_iz5tbtp8.HistoricalFact>>(
    'heritage',
    'getVerifiedFacts',
    {
      'siteId': siteId,
      'limit': limit,
      'offset': offset,
    },
  );

  /// Returns verified historical facts from heritage sites near the coordinate.
  _ida.Future<List<_iz5tbtp8.HistoricalFact>> getHistoricalFeed({
    required double latitude,
    required double longitude,
    required double radiusMeters,
    required int limit,
  }) => caller.callServerEndpoint<List<_iz5tbtp8.HistoricalFact>>(
    'heritage',
    'getHistoricalFeed',
    {
      'latitude': latitude,
      'longitude': longitude,
      'radiusMeters': radiusMeters,
      'limit': limit,
    },
  );

  /// Returns a complete detail bundle for [siteId], caching Wikipedia/Wikidata
  /// metadata in PostgreSQL and fetching Commons gallery + Mapillary imagery.
  _ida.Future<_iyjt3ze7.HeritageDetailBundle> getHeritageDetailBundle(
    int siteId, {
    required bool forceRefresh,
  }) => caller.callServerEndpoint<_iyjt3ze7.HeritageDetailBundle>(
    'heritage',
    'getHeritageDetailBundle',
    {
      'siteId': siteId,
      'forceRefresh': forceRefresh,
    },
  );

  /// Fetches Wikimedia Commons monument gallery images for [siteId].
  _ida.Future<List<_ispz3nj7.HeritageImage>> getHeritageGallery(
    int siteId, {
    required int limit,
  }) => caller.callServerEndpoint<List<_ispz3nj7.HeritageImage>>(
    'heritage',
    'getHeritageGallery',
    {
      'siteId': siteId,
      'limit': limit,
    },
  );

  /// Fetches Mapillary street-level imagery around [siteId].
  _ida.Future<List<_iv9zfvad.StreetImageryItem>> getStreetImagery(
    int siteId, {
    required double radiusMeters,
    required int limit,
  }) => caller.callServerEndpoint<List<_iv9zfvad.StreetImageryItem>>(
    'heritage',
    'getStreetImagery',
    {
      'siteId': siteId,
      'radiusMeters': radiusMeters,
      'limit': limit,
    },
  );

  /// Forces a refresh of cached Wikipedia/Wikidata metadata for [siteId].
  _ida.Future<_ion9lrso.HeritageEnrichment?> refreshHeritageMetadata(
    int siteId,
  ) => caller.callServerEndpoint<_ion9lrso.HeritageEnrichment?>(
    'heritage',
    'refreshHeritageMetadata',
    {'siteId': siteId},
  );
}

/// Manages authenticated player profiles, progression, and stats.
/// {@category Endpoint}
class EndpointPlayer extends _isc.EndpointRef {
  EndpointPlayer(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'player';

  /// Creates or returns the caller's player profile and initializes progress.
  _ida.Future<_ipmiouga.UserProfile> initializeProfile({
    required String username,
    required String displayName,
    String? bio,
    String? avatarStoragePath,
    required String preferredLanguage,
  }) => caller.callServerEndpoint<_ipmiouga.UserProfile>(
    'player',
    'initializeProfile',
    {
      'username': username,
      'displayName': displayName,
      'bio': bio,
      'avatarStoragePath': avatarStoragePath,
      'preferredLanguage': preferredLanguage,
    },
  );

  /// Returns the authenticated caller's player profile.
  _ida.Future<_ipmiouga.UserProfile?> getMyProfile() =>
      caller.callServerEndpoint<_ipmiouga.UserProfile?>(
        'player',
        'getMyProfile',
        {},
      );

  /// Idempotently creates or returns the authenticated caller's profile and
  /// initial progress. Safe to call after every login/session restore.
  _ida.Future<_ipmiouga.UserProfile> ensureMyProfile() =>
      caller.callServerEndpoint<_ipmiouga.UserProfile>(
        'player',
        'ensureMyProfile',
        {},
      );

  /// Updates mutable fields on the authenticated caller's profile.
  _ida.Future<_ipmiouga.UserProfile> updateProfile({
    String? displayName,
    String? bio,
    String? avatarStoragePath,
    String? preferredLanguage,
  }) => caller.callServerEndpoint<_ipmiouga.UserProfile>(
    'player',
    'updateProfile',
    {
      'displayName': displayName,
      'bio': bio,
      'avatarStoragePath': avatarStoragePath,
      'preferredLanguage': preferredLanguage,
    },
  );

  /// Returns XP, level, rank, achievements, and earned site titles.
  _ida.Future<_i9pfggcp.PlayerProgress> getMyProgress() =>
      caller.callServerEndpoint<_i9pfggcp.PlayerProgress>(
        'player',
        'getMyProgress',
        {},
      );

  /// Returns aggregated player statistics including submission totals.
  _ida.Future<_ih3ju4am.PlayerStats> getMyStats() =>
      caller.callServerEndpoint<_ih3ju4am.PlayerStats>(
        'player',
        'getMyStats',
        {},
      );

  /// Selects an unlocked title for the authenticated player's profile.
  _ida.Future<_i9pfggcp.PlayerProgress> selectTitle(String title) =>
      caller.callServerEndpoint<_i9pfggcp.PlayerProgress>(
        'player',
        'selectTitle',
        {'title': title},
      );

  /// Returns global, weekly, or party-mate leaderboards ordered by XP.
  _ida.Future<List<_iyakuhv1.LeaderboardEntry>> getLeaderboard({
    required String scope,
    required int limit,
  }) => caller.callServerEndpoint<List<_iyakuhv1.LeaderboardEntry>>(
    'player',
    'getLeaderboard',
    {
      'scope': scope,
      'limit': limit,
    },
  );

  /// Returns completed expedition summaries for the authenticated player.
  _ida.Future<List<_inv7kfec.ExpeditionHistoryEntry>> getExpeditionHistory({
    required int limit,
  }) => caller.callServerEndpoint<List<_inv7kfec.ExpeditionHistoryEntry>>(
    'player',
    'getExpeditionHistory',
    {'limit': limit},
  );
}

/// Server-authoritative Street View Guess Challenge endpoint.
/// {@category Endpoint}
class EndpointStreetView extends _isc.EndpointRef {
  EndpointStreetView(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'streetView';

  /// Starts a new 5-round Street View Guess game and returns round 1 (sanitized).
  _ida.Future<_irdilfaq.StreetViewRoundView> startGame({
    required int rounds,
    int? expeditionId,
  }) => caller.callServerEndpoint<_irdilfaq.StreetViewRoundView>(
    'streetView',
    'startGame',
    {
      'rounds': rounds,
      'expeditionId': expeditionId,
    },
  );

  /// Fetches the current sanitized round for an active game owned by the caller.
  _ida.Future<_irdilfaq.StreetViewRoundView> getRound(
    int gameId,
    int roundNumber,
  ) => caller.callServerEndpoint<_irdilfaq.StreetViewRoundView>(
    'streetView',
    'getRound',
    {
      'gameId': gameId,
      'roundNumber': roundNumber,
    },
  );

  /// Submits monument + map guess, validates server-side, locks round, and
  /// reveals the actual answer and score breakdown.
  _ida.Future<_il8oqu17.StreetViewRoundReveal> submitGuess({
    required int roundId,
    int? guessedSiteId,
    double? guessedLatitude,
    double? guessedLongitude,
  }) => caller.callServerEndpoint<_il8oqu17.StreetViewRoundReveal>(
    'streetView',
    'submitGuess',
    {
      'roundId': roundId,
      'guessedSiteId': guessedSiteId,
      'guessedLatitude': guessedLatitude,
      'guessedLongitude': guessedLongitude,
    },
  );

  /// Returns the caller's completed Street View game history (most recent first).
  _ida.Future<List<_iqkob1jp.StreetViewGameResult>> getMyHistory({
    required int limit,
  }) => caller.callServerEndpoint<List<_iqkob1jp.StreetViewGameResult>>(
    'streetView',
    'getMyHistory',
    {'limit': limit},
  );

  /// Returns top Street View game scores for the leaderboard.
  _ida.Future<List<_iqkob1jp.StreetViewGameResult>> getLeaderboard({
    required int limit,
  }) => caller.callServerEndpoint<List<_iqkob1jp.StreetViewGameResult>>(
    'streetView',
    'getLeaderboard',
    {'limit': limit},
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_icow1rhe.Greeting> hello(String name) =>
      caller.callServerEndpoint<_icow1rhe.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointChallenge challenge = EndpointChallenge(this);

  late final EndpointExpedition expedition = EndpointExpedition(this);

  late final EndpointHeritage heritage = EndpointHeritage(this);

  late final EndpointPlayer player = EndpointPlayer(this);

  late final EndpointStreetView streetView = EndpointStreetView(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'challenge': challenge,
    'expedition': expedition,
    'heritage': heritage,
    'player': player,
    'streetView': streetView,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
