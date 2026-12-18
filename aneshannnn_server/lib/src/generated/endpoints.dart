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
import 'package:aneshannnn_server/src/generated/expedition_stage.dart'
    as _i252d14k;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/challenge_endpoint.dart' as _ip0awr9w;
import '../endpoints/expedition_endpoint.dart' as _imesu7ww;
import '../endpoints/heritage_endpoint.dart' as _iamfciyw;
import '../endpoints/player_endpoint.dart' as _ip5fnzx4;
import '../endpoints/street_view_endpoint.dart' as _izwcj3y8;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'challenge': _ip0awr9w.ChallengeEndpoint()
        ..initialize(
          server,
          'challenge',
          null,
        ),
      'expedition': _imesu7ww.ExpeditionEndpoint()
        ..initialize(
          server,
          'expedition',
          null,
        ),
      'heritage': _iamfciyw.HeritageEndpoint()
        ..initialize(
          server,
          'heritage',
          null,
        ),
      'player': _ip5fnzx4.PlayerEndpoint()
        ..initialize(
          server,
          'player',
          null,
        ),
      'streetView': _izwcj3y8.StreetViewEndpoint()
        ..initialize(
          server,
          'streetView',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['challenge'] = _is.EndpointConnector(
      name: 'challenge',
      endpoint: endpoints['challenge']!,
      methodConnectors: {
        'getChallengesForSite': _is.MethodConnector(
          name: 'getChallengesForSite',
          params: {
            'siteId': _is.ParameterDescription(
              name: 'siteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'difficulty': _is.ParameterDescription(
              name: 'difficulty',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'completedOnly': _is.ParameterDescription(
              name: 'completedOnly',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
            'includeExpeditionOnly': _is.ParameterDescription(
              name: 'includeExpeditionOnly',
              type: _is.getType<bool?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ip0awr9w.ChallengeEndpoint)
                  .getChallengesForSite(
                    session,
                    params['siteId'],
                    difficulty: params['difficulty'],
                    completedOnly: params['completedOnly'],
                    includeExpeditionOnly: params['includeExpeditionOnly'],
                  ),
        ),
        'getSitesForChallenges': _is.MethodConnector(
          name: 'getSitesForChallenges',
          params: {
            'country': _is.ParameterDescription(
              name: 'country',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'searchQuery': _is.ParameterDescription(
              name: 'searchQuery',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ip0awr9w.ChallengeEndpoint)
                  .getSitesForChallenges(
                    session,
                    country: params['country'],
                    category: params['category'],
                    searchQuery: params['searchQuery'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getContentCoverageReport': _is.MethodConnector(
          name: 'getContentCoverageReport',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ip0awr9w.ChallengeEndpoint)
                  .getContentCoverageReport(session),
        ),
        'getChallengeDetails': _is.MethodConnector(
          name: 'getChallengeDetails',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ip0awr9w.ChallengeEndpoint)
                  .getChallengeDetails(
                    session,
                    params['challengeId'],
                  ),
        ),
        'getCompletedChallengeIds': _is.MethodConnector(
          name: 'getCompletedChallengeIds',
          params: {
            'siteId': _is.ParameterDescription(
              name: 'siteId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ip0awr9w.ChallengeEndpoint)
                  .getCompletedChallengeIds(
                    session,
                    siteId: params['siteId'],
                  ),
        ),
        'submitAnswer': _is.MethodConnector(
          name: 'submitAnswer',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'answerText': _is.ParameterDescription(
              name: 'answerText',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ip0awr9w.ChallengeEndpoint)
                  .submitAnswer(
                    session,
                    challengeId: params['challengeId'],
                    answerText: params['answerText'],
                    expeditionId: params['expeditionId'],
                  ),
        ),
        'submitPhoto': _is.MethodConnector(
          name: 'submitPhoto',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'photoStoragePath': _is.ParameterDescription(
              name: 'photoStoragePath',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ip0awr9w.ChallengeEndpoint)
                  .submitPhoto(
                    session,
                    challengeId: params['challengeId'],
                    photoStoragePath: params['photoStoragePath'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    expeditionId: params['expeditionId'],
                  ),
        ),
        'submitGps': _is.MethodConnector(
          name: 'submitGps',
          params: {
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['challenge'] as _ip0awr9w.ChallengeEndpoint)
                  .submitGps(
                    session,
                    challengeId: params['challengeId'],
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    expeditionId: params['expeditionId'],
                  ),
        ),
      },
    );
    connectors['expedition'] = _is.EndpointConnector(
      name: 'expedition',
      endpoint: endpoints['expedition']!,
      methodConnectors: {
        'createExpedition': _is.MethodConnector(
          name: 'createExpedition',
          params: {
            'heritageSiteId': _is.ParameterDescription(
              name: 'heritageSiteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'maxMembers': _is.ParameterDescription(
              name: 'maxMembers',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isPublic': _is.ParameterDescription(
              name: 'isPublic',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .createExpedition(
                        session,
                        heritageSiteId: params['heritageSiteId'],
                        title: params['title'],
                        maxMembers: params['maxMembers'],
                        isPublic: params['isPublic'],
                      ),
        ),
        'joinExpedition': _is.MethodConnector(
          name: 'joinExpedition',
          params: {
            'roomCode': _is.ParameterDescription(
              name: 'roomCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .joinExpedition(
                        session,
                        params['roomCode'],
                      ),
        ),
        'getExpeditionDetails': _is.MethodConnector(
          name: 'getExpeditionDetails',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .getExpeditionDetails(
                        session,
                        params['expeditionId'],
                      ),
        ),
        'suggestDestination': _is.MethodConnector(
          name: 'suggestDestination',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'heritageSiteId': _is.ParameterDescription(
              name: 'heritageSiteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .suggestDestination(
                        session,
                        expeditionId: params['expeditionId'],
                        heritageSiteId: params['heritageSiteId'],
                      ),
        ),
        'toggleDestinationVote': _is.MethodConnector(
          name: 'toggleDestinationVote',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'heritageSiteId': _is.ParameterDescription(
              name: 'heritageSiteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .toggleDestinationVote(
                        session,
                        expeditionId: params['expeditionId'],
                        heritageSiteId: params['heritageSiteId'],
                      ),
        ),
        'confirmItinerary': _is.MethodConnector(
          name: 'confirmItinerary',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'orderedSiteIds': _is.ParameterDescription(
              name: 'orderedSiteIds',
              type: _is.getType<List<int>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .confirmItinerary(
                        session,
                        expeditionId: params['expeditionId'],
                        orderedSiteIds: params['orderedSiteIds'],
                      ),
        ),
        'startExpedition': _is.MethodConnector(
          name: 'startExpedition',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .startExpedition(
                        session,
                        params['expeditionId'],
                      ),
        ),
        'advanceStage': _is.MethodConnector(
          name: 'advanceStage',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'targetStage': _is.ParameterDescription(
              name: 'targetStage',
              type: _is.getType<_i252d14k.ExpeditionStage?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .advanceStage(
                        session,
                        expeditionId: params['expeditionId'],
                        targetStage: params['targetStage'],
                      ),
        ),
        'submitExpeditionQuizAnswer': _is.MethodConnector(
          name: 'submitExpeditionQuizAnswer',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'challengeId': _is.ParameterDescription(
              name: 'challengeId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'answerText': _is.ParameterDescription(
              name: 'answerText',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .submitExpeditionQuizAnswer(
                        session,
                        expeditionId: params['expeditionId'],
                        challengeId: params['challengeId'],
                        answerText: params['answerText'],
                      ),
        ),
        'submitExpeditionGeoGuess': _is.MethodConnector(
          name: 'submitExpeditionGeoGuess',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .submitExpeditionGeoGuess(
                        session,
                        expeditionId: params['expeditionId'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                      ),
        ),
        'getExpeditionGeoResults': _is.MethodConnector(
          name: 'getExpeditionGeoResults',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'heritageSiteId': _is.ParameterDescription(
              name: 'heritageSiteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .getExpeditionGeoResults(
                        session,
                        expeditionId: params['expeditionId'],
                        heritageSiteId: params['heritageSiteId'],
                      ),
        ),
        'endExpedition': _is.MethodConnector(
          name: 'endExpedition',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .endExpedition(
                        session,
                        params['expeditionId'],
                      ),
        ),
        'leaveExpedition': _is.MethodConnector(
          name: 'leaveExpedition',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .leaveExpedition(
                        session,
                        params['expeditionId'],
                      ),
        ),
        'updatePresence': _is.MethodConnector(
          name: 'updatePresence',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'isPresent': _is.ParameterDescription(
              name: 'isPresent',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .updatePresence(
                        session,
                        expeditionId: params['expeditionId'],
                        isPresent: params['isPresent'],
                      ),
        ),
        'updateLocation': _is.MethodConnector(
          name: 'updateLocation',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'accuracyMeters': _is.ParameterDescription(
              name: 'accuracyMeters',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                      .updateLocation(
                        session,
                        expeditionId: params['expeditionId'],
                        latitude: params['latitude'],
                        longitude: params['longitude'],
                        accuracyMeters: params['accuracyMeters'],
                      ),
        ),
        'watchExpedition': _is.MethodStreamConnector(
          name: 'watchExpedition',
          params: {
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['expedition'] as _imesu7ww.ExpeditionEndpoint)
                  .watchExpedition(
                    session,
                    params['expeditionId'],
                  ),
        ),
      },
    );
    connectors['heritage'] = _is.EndpointConnector(
      name: 'heritage',
      endpoint: endpoints['heritage']!,
      methodConnectors: {
        'findNearby': _is.MethodConnector(
          name: 'findNearby',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .findNearby(
                    session,
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    radiusMeters: params['radiusMeters'],
                    limit: params['limit'],
                  ),
        ),
        'listActiveSites': _is.MethodConnector(
          name: 'listActiveSites',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .listActiveSites(
                    session,
                    limit: params['limit'],
                  ),
        ),
        'queryGlobalSites': _is.MethodConnector(
          name: 'queryGlobalSites',
          params: {
            'minLat': _is.ParameterDescription(
              name: 'minLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'maxLat': _is.ParameterDescription(
              name: 'maxLat',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'minLon': _is.ParameterDescription(
              name: 'minLon',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'maxLon': _is.ParameterDescription(
              name: 'maxLon',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'zoom': _is.ParameterDescription(
              name: 'zoom',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'query': _is.ParameterDescription(
              name: 'query',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'unescoCategory': _is.ParameterDescription(
              name: 'unescoCategory',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'appCategory': _is.ParameterDescription(
              name: 'appCategory',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'country': _is.ParameterDescription(
              name: 'country',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'district': _is.ParameterDescription(
              name: 'district',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'includeComponents': _is.ParameterDescription(
              name: 'includeComponents',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .queryGlobalSites(
                    session,
                    minLat: params['minLat'],
                    maxLat: params['maxLat'],
                    minLon: params['minLon'],
                    maxLon: params['maxLon'],
                    zoom: params['zoom'],
                    query: params['query'],
                    unescoCategory: params['unescoCategory'],
                    appCategory: params['appCategory'],
                    country: params['country'],
                    district: params['district'],
                    includeComponents: params['includeComponents'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'listCountries': _is.MethodConnector(
          name: 'listCountries',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .listCountries(session),
        ),
        'getSiteDetails': _is.MethodConnector(
          name: 'getSiteDetails',
          params: {
            'siteId': _is.ParameterDescription(
              name: 'siteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .getSiteDetails(
                    session,
                    params['siteId'],
                  ),
        ),
        'getVerifiedFacts': _is.MethodConnector(
          name: 'getVerifiedFacts',
          params: {
            'siteId': _is.ParameterDescription(
              name: 'siteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'offset': _is.ParameterDescription(
              name: 'offset',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .getVerifiedFacts(
                    session,
                    params['siteId'],
                    limit: params['limit'],
                    offset: params['offset'],
                  ),
        ),
        'getHistoricalFeed': _is.MethodConnector(
          name: 'getHistoricalFeed',
          params: {
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .getHistoricalFeed(
                    session,
                    latitude: params['latitude'],
                    longitude: params['longitude'],
                    radiusMeters: params['radiusMeters'],
                    limit: params['limit'],
                  ),
        ),
        'getHeritageDetailBundle': _is.MethodConnector(
          name: 'getHeritageDetailBundle',
          params: {
            'siteId': _is.ParameterDescription(
              name: 'siteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'forceRefresh': _is.ParameterDescription(
              name: 'forceRefresh',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .getHeritageDetailBundle(
                    session,
                    params['siteId'],
                    forceRefresh: params['forceRefresh'],
                  ),
        ),
        'getHeritageGallery': _is.MethodConnector(
          name: 'getHeritageGallery',
          params: {
            'siteId': _is.ParameterDescription(
              name: 'siteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .getHeritageGallery(
                    session,
                    params['siteId'],
                    limit: params['limit'],
                  ),
        ),
        'getStreetImagery': _is.MethodConnector(
          name: 'getStreetImagery',
          params: {
            'siteId': _is.ParameterDescription(
              name: 'siteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'radiusMeters': _is.ParameterDescription(
              name: 'radiusMeters',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .getStreetImagery(
                    session,
                    params['siteId'],
                    radiusMeters: params['radiusMeters'],
                    limit: params['limit'],
                  ),
        ),
        'refreshHeritageMetadata': _is.MethodConnector(
          name: 'refreshHeritageMetadata',
          params: {
            'siteId': _is.ParameterDescription(
              name: 'siteId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['heritage'] as _iamfciyw.HeritageEndpoint)
                  .refreshHeritageMetadata(
                    session,
                    params['siteId'],
                  ),
        ),
      },
    );
    connectors['player'] = _is.EndpointConnector(
      name: 'player',
      endpoint: endpoints['player']!,
      methodConnectors: {
        'initializeProfile': _is.MethodConnector(
          name: 'initializeProfile',
          params: {
            'username': _is.ParameterDescription(
              name: 'username',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'avatarStoragePath': _is.ParameterDescription(
              name: 'avatarStoragePath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'preferredLanguage': _is.ParameterDescription(
              name: 'preferredLanguage',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['player'] as _ip5fnzx4.PlayerEndpoint)
                  .initializeProfile(
                    session,
                    username: params['username'],
                    displayName: params['displayName'],
                    bio: params['bio'],
                    avatarStoragePath: params['avatarStoragePath'],
                    preferredLanguage: params['preferredLanguage'],
                  ),
        ),
        'getMyProfile': _is.MethodConnector(
          name: 'getMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['player'] as _ip5fnzx4.PlayerEndpoint)
                  .getMyProfile(session),
        ),
        'ensureMyProfile': _is.MethodConnector(
          name: 'ensureMyProfile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['player'] as _ip5fnzx4.PlayerEndpoint)
                  .ensureMyProfile(session),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'displayName': _is.ParameterDescription(
              name: 'displayName',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'bio': _is.ParameterDescription(
              name: 'bio',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'avatarStoragePath': _is.ParameterDescription(
              name: 'avatarStoragePath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'preferredLanguage': _is.ParameterDescription(
              name: 'preferredLanguage',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['player'] as _ip5fnzx4.PlayerEndpoint)
                  .updateProfile(
                    session,
                    displayName: params['displayName'],
                    bio: params['bio'],
                    avatarStoragePath: params['avatarStoragePath'],
                    preferredLanguage: params['preferredLanguage'],
                  ),
        ),
        'getMyProgress': _is.MethodConnector(
          name: 'getMyProgress',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['player'] as _ip5fnzx4.PlayerEndpoint)
                  .getMyProgress(session),
        ),
        'getMyStats': _is.MethodConnector(
          name: 'getMyStats',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['player'] as _ip5fnzx4.PlayerEndpoint)
                  .getMyStats(session),
        ),
        'selectTitle': _is.MethodConnector(
          name: 'selectTitle',
          params: {
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['player'] as _ip5fnzx4.PlayerEndpoint).selectTitle(
                    session,
                    params['title'],
                  ),
        ),
        'getLeaderboard': _is.MethodConnector(
          name: 'getLeaderboard',
          params: {
            'scope': _is.ParameterDescription(
              name: 'scope',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['player'] as _ip5fnzx4.PlayerEndpoint)
                  .getLeaderboard(
                    session,
                    scope: params['scope'],
                    limit: params['limit'],
                  ),
        ),
        'getExpeditionHistory': _is.MethodConnector(
          name: 'getExpeditionHistory',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['player'] as _ip5fnzx4.PlayerEndpoint)
                  .getExpeditionHistory(
                    session,
                    limit: params['limit'],
                  ),
        ),
      },
    );
    connectors['streetView'] = _is.EndpointConnector(
      name: 'streetView',
      endpoint: endpoints['streetView']!,
      methodConnectors: {
        'startGame': _is.MethodConnector(
          name: 'startGame',
          params: {
            'rounds': _is.ParameterDescription(
              name: 'rounds',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'expeditionId': _is.ParameterDescription(
              name: 'expeditionId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['streetView'] as _izwcj3y8.StreetViewEndpoint)
                      .startGame(
                        session,
                        rounds: params['rounds'],
                        expeditionId: params['expeditionId'],
                      ),
        ),
        'getRound': _is.MethodConnector(
          name: 'getRound',
          params: {
            'gameId': _is.ParameterDescription(
              name: 'gameId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'roundNumber': _is.ParameterDescription(
              name: 'roundNumber',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['streetView'] as _izwcj3y8.StreetViewEndpoint)
                      .getRound(
                        session,
                        params['gameId'],
                        params['roundNumber'],
                      ),
        ),
        'submitGuess': _is.MethodConnector(
          name: 'submitGuess',
          params: {
            'roundId': _is.ParameterDescription(
              name: 'roundId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'guessedSiteId': _is.ParameterDescription(
              name: 'guessedSiteId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'guessedLatitude': _is.ParameterDescription(
              name: 'guessedLatitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
            'guessedLongitude': _is.ParameterDescription(
              name: 'guessedLongitude',
              type: _is.getType<double?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['streetView'] as _izwcj3y8.StreetViewEndpoint)
                      .submitGuess(
                        session,
                        roundId: params['roundId'],
                        guessedSiteId: params['guessedSiteId'],
                        guessedLatitude: params['guessedLatitude'],
                        guessedLongitude: params['guessedLongitude'],
                      ),
        ),
        'getMyHistory': _is.MethodConnector(
          name: 'getMyHistory',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['streetView'] as _izwcj3y8.StreetViewEndpoint)
                      .getMyHistory(
                        session,
                        limit: params['limit'],
                      ),
        ),
        'getLeaderboard': _is.MethodConnector(
          name: 'getLeaderboard',
          params: {
            'limit': _is.ParameterDescription(
              name: 'limit',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['streetView'] as _izwcj3y8.StreetViewEndpoint)
                      .getLeaderboard(
                        session,
                        limit: params['limit'],
                      ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
