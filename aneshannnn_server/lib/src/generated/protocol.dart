/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:aneshannnn_server/src/generated/challenge.dart' as _irubbewk;
import 'package:aneshannnn_server/src/generated/expedition_destination_info.dart'
    as _i8y7xlpe;
import 'package:aneshannnn_server/src/generated/expedition_geo_guess.dart'
    as _iaio8x6p;
import 'package:aneshannnn_server/src/generated/expedition_history_entry.dart'
    as _idk70a0h;
import 'package:aneshannnn_server/src/generated/heritage_image.dart'
    as _iew1hd9h;
import 'package:aneshannnn_server/src/generated/heritage_site.dart'
    as _i2vkmodf;
import 'package:aneshannnn_server/src/generated/historical_fact.dart'
    as _i3d7nmhp;
import 'package:aneshannnn_server/src/generated/leaderboard_entry.dart'
    as _ih1q8m6q;
import 'package:aneshannnn_server/src/generated/nearby_heritage_site.dart'
    as _is11vj8w;
import 'package:aneshannnn_server/src/generated/street_imagery_item.dart'
    as _ik8eou5v;
import 'package:aneshannnn_server/src/generated/street_view_game_result.dart'
    as _i5ednyer;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import 'challenge.dart' as _ijvmy76x;
import 'challenge_submission.dart' as _icwieggc;
import 'challenge_type.dart' as _ige9e9ad;
import 'content_coverage_report.dart' as _i0vicm60;
import 'expedition.dart' as _ik2td68k;
import 'expedition_destination.dart' as _iu1m9d4u;
import 'expedition_destination_info.dart' as _iy43tqgd;
import 'expedition_details.dart' as _iox0huuk;
import 'expedition_event.dart' as _i0gzozny;
import 'expedition_event_type.dart' as _ivqum1q1;
import 'expedition_geo_guess.dart' as _ira6ymrt;
import 'expedition_history_entry.dart' as _i3phe1r7;
import 'expedition_member.dart' as _i6souilx;
import 'expedition_member_info.dart' as _ix2rr2h6;
import 'expedition_member_role.dart' as _iqkp3zri;
import 'expedition_stage.dart' as _i3354q3s;
import 'expedition_state.dart' as _ihca4gz3;
import 'expedition_status.dart' as _icnn8fl1;
import 'global_heritage_result.dart' as _ishhzy9r;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'heritage_cluster.dart' as _ihit256h;
import 'heritage_detail_bundle.dart' as _i0puttkc;
import 'heritage_enrichment.dart' as _iv3sbkp0;
import 'heritage_image.dart' as _i3c2k9y8;
import 'heritage_site.dart' as _imovpp2i;
import 'heritage_site_not_found_exception.dart' as _ic3w5mvn;
import 'historical_fact.dart' as _ijbrsaob;
import 'leaderboard_entry.dart' as _ikawkn1p;
import 'monument_option.dart' as _i4grox4r;
import 'mystery_location.dart' as _i26ldrnz;
import 'nearby_heritage_site.dart' as _ik0hoz8r;
import 'player_progress.dart' as _iply18vd;
import 'player_stats.dart' as _i9x5wn24;
import 'street_imagery_item.dart' as _ilu808q2;
import 'street_view_game.dart' as _iuo6a447;
import 'street_view_game_result.dart' as _i596af86;
import 'street_view_game_status.dart' as _iausd06a;
import 'street_view_guess.dart' as _itp66ao2;
import 'street_view_round.dart' as _iq4395q9;
import 'street_view_round_reveal.dart' as _iqpvgyf2;
import 'street_view_round_view.dart' as _isd7a619;
import 'submission_status.dart' as _i7iqgw8x;
import 'user_profile.dart' as _ir2mn8w1;
import 'verification_status.dart' as _i6gc4kpj;
export 'challenge.dart';
export 'challenge_submission.dart';
export 'challenge_type.dart';
export 'content_coverage_report.dart';
export 'expedition.dart';
export 'expedition_destination.dart';
export 'expedition_destination_info.dart';
export 'expedition_details.dart';
export 'expedition_event.dart';
export 'expedition_event_type.dart';
export 'expedition_geo_guess.dart';
export 'expedition_history_entry.dart';
export 'expedition_member.dart';
export 'expedition_member_info.dart';
export 'expedition_member_role.dart';
export 'expedition_stage.dart';
export 'expedition_state.dart';
export 'expedition_status.dart';
export 'global_heritage_result.dart';
export 'greetings/greeting.dart';
export 'heritage_cluster.dart';
export 'heritage_detail_bundle.dart';
export 'heritage_enrichment.dart';
export 'heritage_image.dart';
export 'heritage_site.dart';
export 'heritage_site_not_found_exception.dart';
export 'historical_fact.dart';
export 'leaderboard_entry.dart';
export 'monument_option.dart';
export 'mystery_location.dart';
export 'nearby_heritage_site.dart';
export 'player_progress.dart';
export 'player_stats.dart';
export 'street_imagery_item.dart';
export 'street_view_game.dart';
export 'street_view_game_result.dart';
export 'street_view_game_status.dart';
export 'street_view_guess.dart';
export 'street_view_round.dart';
export 'street_view_round_reveal.dart';
export 'street_view_round_view.dart';
export 'submission_status.dart';
export 'user_profile.dart';
export 'verification_status.dart';

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_ijvmy76x.Challenge>,
          _is.getType<_icwieggc.ChallengeSubmission>,
          _is.getType<_ige9e9ad.ChallengeType>,
          _is.getType<_i0vicm60.ContentCoverageReport>,
          _is.getType<_ik2td68k.Expedition>,
          _is.getType<_iu1m9d4u.ExpeditionDestination>,
          _is.getType<_iy43tqgd.ExpeditionDestinationInfo>,
          _is.getType<_iox0huuk.ExpeditionDetails>,
          _is.getType<_i0gzozny.ExpeditionEvent>,
          _is.getType<_ivqum1q1.ExpeditionEventType>,
          _is.getType<_ira6ymrt.ExpeditionGeoGuess>,
          _is.getType<_i3phe1r7.ExpeditionHistoryEntry>,
          _is.getType<_i6souilx.ExpeditionMember>,
          _is.getType<_ix2rr2h6.ExpeditionMemberInfo>,
          _is.getType<_iqkp3zri.ExpeditionMemberRole>,
          _is.getType<_i3354q3s.ExpeditionStage>,
          _is.getType<_ihca4gz3.ExpeditionState>,
          _is.getType<_icnn8fl1.ExpeditionStatus>,
          _is.getType<_ishhzy9r.GlobalHeritageResult>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_ihit256h.HeritageCluster>,
          _is.getType<_i0puttkc.HeritageDetailBundle>,
          _is.getType<_iv3sbkp0.HeritageEnrichment>,
          _is.getType<_i3c2k9y8.HeritageImage>,
          _is.getType<_imovpp2i.HeritageSite>,
          _is.getType<_ic3w5mvn.HeritageSiteNotFoundException>,
          _is.getType<_ijbrsaob.HistoricalFact>,
          _is.getType<_ikawkn1p.LeaderboardEntry>,
          _is.getType<_i4grox4r.MonumentOption>,
          _is.getType<_i26ldrnz.MysteryLocation>,
          _is.getType<_ik0hoz8r.NearbyHeritageSite>,
          _is.getType<_iply18vd.PlayerProgress>,
          _is.getType<_i9x5wn24.PlayerStats>,
          _is.getType<_ilu808q2.StreetImageryItem>,
          _is.getType<_iuo6a447.StreetViewGame>,
          _is.getType<_i596af86.StreetViewGameResult>,
          _is.getType<_iausd06a.StreetViewGameStatus>,
          _is.getType<_itp66ao2.StreetViewGuess>,
          _is.getType<_iq4395q9.StreetViewRound>,
          _is.getType<_iqpvgyf2.StreetViewRoundReveal>,
          _is.getType<_isd7a619.StreetViewRoundView>,
          _is.getType<_i7iqgw8x.SubmissionStatus>,
          _is.getType<_ir2mn8w1.UserProfile>,
          _is.getType<_i6gc4kpj.VerificationStatus>,
          _is.getType<_ijvmy76x.Challenge?>,
          _is.getType<_icwieggc.ChallengeSubmission?>,
          _is.getType<_ige9e9ad.ChallengeType?>,
          _is.getType<_i0vicm60.ContentCoverageReport?>,
          _is.getType<_ik2td68k.Expedition?>,
          _is.getType<_iu1m9d4u.ExpeditionDestination?>,
          _is.getType<_iy43tqgd.ExpeditionDestinationInfo?>,
          _is.getType<_iox0huuk.ExpeditionDetails?>,
          _is.getType<_i0gzozny.ExpeditionEvent?>,
          _is.getType<_ivqum1q1.ExpeditionEventType?>,
          _is.getType<_ira6ymrt.ExpeditionGeoGuess?>,
          _is.getType<_i3phe1r7.ExpeditionHistoryEntry?>,
          _is.getType<_i6souilx.ExpeditionMember?>,
          _is.getType<_ix2rr2h6.ExpeditionMemberInfo?>,
          _is.getType<_iqkp3zri.ExpeditionMemberRole?>,
          _is.getType<_i3354q3s.ExpeditionStage?>,
          _is.getType<_ihca4gz3.ExpeditionState?>,
          _is.getType<_icnn8fl1.ExpeditionStatus?>,
          _is.getType<_ishhzy9r.GlobalHeritageResult?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_ihit256h.HeritageCluster?>,
          _is.getType<_i0puttkc.HeritageDetailBundle?>,
          _is.getType<_iv3sbkp0.HeritageEnrichment?>,
          _is.getType<_i3c2k9y8.HeritageImage?>,
          _is.getType<_imovpp2i.HeritageSite?>,
          _is.getType<_ic3w5mvn.HeritageSiteNotFoundException?>,
          _is.getType<_ijbrsaob.HistoricalFact?>,
          _is.getType<_ikawkn1p.LeaderboardEntry?>,
          _is.getType<_i4grox4r.MonumentOption?>,
          _is.getType<_i26ldrnz.MysteryLocation?>,
          _is.getType<_ik0hoz8r.NearbyHeritageSite?>,
          _is.getType<_iply18vd.PlayerProgress?>,
          _is.getType<_i9x5wn24.PlayerStats?>,
          _is.getType<_ilu808q2.StreetImageryItem?>,
          _is.getType<_iuo6a447.StreetViewGame?>,
          _is.getType<_i596af86.StreetViewGameResult?>,
          _is.getType<_iausd06a.StreetViewGameStatus?>,
          _is.getType<_itp66ao2.StreetViewGuess?>,
          _is.getType<_iq4395q9.StreetViewRound?>,
          _is.getType<_iqpvgyf2.StreetViewRoundReveal?>,
          _is.getType<_isd7a619.StreetViewRoundView?>,
          _is.getType<_i7iqgw8x.SubmissionStatus?>,
          _is.getType<_ir2mn8w1.UserProfile?>,
          _is.getType<_i6gc4kpj.VerificationStatus?>,
          _is.getType<List<_ix2rr2h6.ExpeditionMemberInfo>>,
          _is.getType<List<_iy43tqgd.ExpeditionDestinationInfo>>,
          _is.getType<List<_iy43tqgd.ExpeditionDestinationInfo>?>,
          _is.getType<List<_ix2rr2h6.ExpeditionMemberInfo>?>,
          _is.getType<List<String>>,
          _is.getType<List<_imovpp2i.HeritageSite>>,
          _is.getType<List<_ihit256h.HeritageCluster>>,
          _is.getType<List<_ijbrsaob.HistoricalFact>>,
          _is.getType<List<_i3c2k9y8.HeritageImage>>,
          _is.getType<List<_ilu808q2.StreetImageryItem>>,
          _is.getType<List<_i4grox4r.MonumentOption>>,
          _is.getType<List<_irubbewk.Challenge>>,
          _is.getType<List<int>>,
          _is.getType<List<_i8y7xlpe.ExpeditionDestinationInfo>>,
          _is.getType<List<_iaio8x6p.ExpeditionGeoGuess>>,
          _is.getType<List<_is11vj8w.NearbyHeritageSite>>,
          _is.getType<List<_i2vkmodf.HeritageSite>>,
          _is.getType<List<String>>,
          _is.getType<List<_i3d7nmhp.HistoricalFact>>,
          _is.getType<List<_iew1hd9h.HeritageImage>>,
          _is.getType<List<_ik8eou5v.StreetImageryItem>>,
          _is.getType<List<_ih1q8m6q.LeaderboardEntry>>,
          _is.getType<List<_idk70a0h.ExpeditionHistoryEntry>>,
          _is.getType<List<_i5ednyer.StreetViewGameResult>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
        ],
        classNames: const [
          'Challenge',
          'ChallengeSubmission',
          'ChallengeType',
          'ContentCoverageReport',
          'Expedition',
          'ExpeditionDestination',
          'ExpeditionDestinationInfo',
          'ExpeditionDetails',
          'ExpeditionEvent',
          'ExpeditionEventType',
          'ExpeditionGeoGuess',
          'ExpeditionHistoryEntry',
          'ExpeditionMember',
          'ExpeditionMemberInfo',
          'ExpeditionMemberRole',
          'ExpeditionStage',
          'ExpeditionState',
          'ExpeditionStatus',
          'GlobalHeritageResult',
          'Greeting',
          'HeritageCluster',
          'HeritageDetailBundle',
          'HeritageEnrichment',
          'HeritageImage',
          'HeritageSite',
          'HeritageSiteNotFoundException',
          'HistoricalFact',
          'LeaderboardEntry',
          'MonumentOption',
          'MysteryLocation',
          'NearbyHeritageSite',
          'PlayerProgress',
          'PlayerStats',
          'StreetImageryItem',
          'StreetViewGame',
          'StreetViewGameResult',
          'StreetViewGameStatus',
          'StreetViewGuess',
          'StreetViewRound',
          'StreetViewRoundReveal',
          'StreetViewRoundView',
          'SubmissionStatus',
          'UserProfile',
          'VerificationStatus',
        ],
      );

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'challenge_submissions',
      dartName: 'ChallengeSubmission',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'challengeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'expeditionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'answerText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'photoStoragePath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'submittedLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'submittedLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'verificationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:SubmissionStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'verificationNotes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceAttribution',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'correctAnswer',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'xpAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'challenge_submissions_fk_0',
          columns: ['challengeId'],
          referenceTable: 'challenges',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'challenge_submissions_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'challenge_submissions_fk_2',
          columns: ['expeditionId'],
          referenceTable: 'expeditions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.setNull,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'submission_challenge_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'challengeId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'submission_expedition_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expeditionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'submission_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'verificationStatus',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'challenges',
      dartName: 'Challenge',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'heritageSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'prompt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'type',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ChallengeType',
        ),
        _isp.ColumnDefinition(
          name: 'difficulty',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'xpReward',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '50',
        ),
        _isp.ColumnDefinition(
          name: 'hint',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'expectedAnswer',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'optionsJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'targetLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'targetLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'targetRadiusMeters',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'referenceImageStoragePath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'referenceImageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'explanation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceAttribution',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mode',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'challengeSubtype',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'orderIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'challenges_fk_0',
          columns: ['heritageSiteId'],
          referenceTable: 'heritage_sites',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'challenge_site_type_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'heritageSiteId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'type',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'challenge_site_order_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'heritageSiteId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'orderIndex',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expedition_destinations',
      dartName: 'ExpeditionDestination',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'expeditionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'heritageSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'suggestedByProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'isSelected',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'orderIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'voterIdsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'[]\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'expedition_destinations_fk_0',
          columns: ['expeditionId'],
          referenceTable: 'expeditions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'expedition_destinations_fk_1',
          columns: ['heritageSiteId'],
          referenceTable: 'heritage_sites',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'expedition_dest_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expeditionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'heritageSiteId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'expedition_dest_order_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expeditionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isSelected',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'orderIndex',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expedition_geo_guesses',
      dartName: 'ExpeditionGeoGuess',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'expeditionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'heritageSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'username',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'guessedLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'guessedLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'distanceKm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'isCorrect',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'pointsAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'expedition_geo_guesses_fk_0',
          columns: ['expeditionId'],
          referenceTable: 'expeditions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'expedition_geo_guess_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expeditionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'heritageSiteId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expedition_members',
      dartName: 'ExpeditionMember',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'expeditionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ExpeditionMemberRole',
          columnDefault: '\'member\'',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'score',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'joinedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'leftAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'expedition_members_fk_0',
          columns: ['expeditionId'],
          referenceTable: 'expeditions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'expedition_members_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'expedition_member_unique_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expeditionId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'expedition_member_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expedition_states',
      dartName: 'ExpeditionState',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'expeditionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'stage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ExpeditionStage',
          columnDefault: '\'lobby\'',
        ),
        _isp.ColumnDefinition(
          name: 'currentDestinationIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'currentHeritageSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'currentChallengeId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'currentChallengeIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'stageStartedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'stageDataJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'expedition_states_fk_0',
          columns: ['expeditionId'],
          referenceTable: 'expeditions',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'expedition_state_exp_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expeditionId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'expeditions',
      dartName: 'Expedition',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roomCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'heritageSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'hostId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:ExpeditionStatus',
          columnDefault: '\'lobby\'',
        ),
        _isp.ColumnDefinition(
          name: 'maxMembers',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '6',
        ),
        _isp.ColumnDefinition(
          name: 'isPublic',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'endedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'expeditions_fk_0',
          columns: ['heritageSiteId'],
          referenceTable: 'heritage_sites',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'expeditions_fk_1',
          columns: ['hostId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'expedition_room_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roomCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'expedition_site_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'heritageSiteId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'expedition_host_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'hostId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'heritage_enrichments',
      dartName: 'HeritageEnrichment',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'heritageSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'wikipediaTitle',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'wikipediaUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'summary',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'wikidataId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'constructionPeriod',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'historicalEra',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'architectOrBuilder',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'unescoDesignation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'fetchedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'heritage_enrichments_fk_0',
          columns: ['heritageSiteId'],
          referenceTable: 'heritage_sites',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'heritage_enrichment_site_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'heritageSiteId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'heritage_sites',
      dartName: 'HeritageSite',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'slug',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'description',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'city',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'district',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'taluka',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'state',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'country',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'India\'',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'geofenceRadiusMeters',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
          columnDefault: '150.0',
        ),
        _isp.ColumnDefinition(
          name: 'era',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'category',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'protectionCategory',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isUnesco',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'unescoId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'parentUnescoId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'region',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'unescoCategory',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'yearInscribed',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'unescoUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'componentsJson',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'attribution',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isComponent',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'externalImageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceReference',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'architecturalStyle',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'historicalSignificance',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'coverImageStoragePath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'isVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'heritage_site_slug_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'slug',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'heritage_site_city_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'city',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'heritage_site_district_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'district',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'heritage_site_country_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'country',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'heritage_site_unesco_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'unescoId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'heritage_site_unesco_cat_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'unescoCategory',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'heritage_site_geo_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'latitude',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'longitude',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'heritage_site_active_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'historical_facts',
      dartName: 'HistoricalFact',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'heritageSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'content',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'eraLabel',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceTitle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sourceAuthor',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'sourceCitation',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verificationStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:VerificationStatus',
          columnDefault: '\'pending\'',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedByUserProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'isPublished',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'historical_facts_fk_0',
          columns: ['heritageSiteId'],
          referenceTable: 'heritage_sites',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'historical_fact_site_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'heritageSiteId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'verificationStatus',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'historical_fact_published_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isPublished',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'mystery_locations',
      dartName: 'MysteryLocation',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'heritageSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'title',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'latitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'longitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'panoramaId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'imagerySource',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'mapillaryImageId',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'imageUrl',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'attribution',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isPanoramic',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'imageryDate',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'isStreetViewVerified',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isActive',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'true',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'mystery_locations_fk_0',
          columns: ['heritageSiteId'],
          referenceTable: 'heritage_sites',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'mystery_location_site_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'heritageSiteId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'mystery_location_active_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'isActive',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'player_progress',
      dartName: 'PlayerProgress',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'totalXp',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'level',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'rankTitle',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'Novice Explorer\'',
        ),
        _isp.ColumnDefinition(
          name: 'selectedTitle',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'unlockedTitlesJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'["Novice Explorer"]\'',
        ),
        _isp.ColumnDefinition(
          name: 'sitesDiscoveredCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'challengesCompletedCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'expeditionsCompletedCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'achievementsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'[]\'',
        ),
        _isp.ColumnDefinition(
          name: 'siteTitlesJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'{}\'',
        ),
        _isp.ColumnDefinition(
          name: 'lastActivityAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'player_progress_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'player_progress_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'player_progress_xp_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'totalXp',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'street_view_game_results',
      dartName: 'StreetViewGameResult',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'gameId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'totalScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'correctMonumentsCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'averageDistanceMeters',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'xpAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'street_view_game_results_fk_0',
          columns: ['gameId'],
          referenceTable: 'street_view_games',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'street_view_game_results_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sv_result_game_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'gameId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'sv_result_score_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'totalScore',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'street_view_games',
      dartName: 'StreetViewGame',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'expeditionId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:StreetViewGameStatus',
          columnDefault: '\'active\'',
        ),
        _isp.ColumnDefinition(
          name: 'totalRounds',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '5',
        ),
        _isp.ColumnDefinition(
          name: 'currentRoundIndex',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '1',
        ),
        _isp.ColumnDefinition(
          name: 'totalScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'xpAwarded',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'completedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'street_view_games_fk_0',
          columns: ['userProfileId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sv_game_user_status_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'status',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'sv_game_expedition_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'expeditionId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'street_view_guesses',
      dartName: 'StreetViewGuess',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'roundId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userProfileId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'guessedSiteId',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'guessedLatitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'guessedLongitude',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'distanceMeters',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'monumentScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'locationScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'totalScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
          columnDefault: '0',
        ),
        _isp.ColumnDefinition(
          name: 'isCorrectMonument',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'isTimedOut',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
        _isp.ColumnDefinition(
          name: 'submittedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'street_view_guesses_fk_0',
          columns: ['roundId'],
          referenceTable: 'street_view_rounds',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'street_view_guesses_fk_1',
          columns: ['userProfileId'],
          referenceTable: 'user_profiles',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sv_guess_round_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roundId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userProfileId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'street_view_rounds',
      dartName: 'StreetViewRound',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'gameId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'roundNumber',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'mysteryLocationId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'optionSiteIdsJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'optionNamesJson',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'startedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'isLocked',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
          columnDefault: 'false',
        ),
      ],
      foreignKeys: [
        _isp.ForeignKeyDefinition(
          constraintName: 'street_view_rounds_fk_0',
          columns: ['gameId'],
          referenceTable: 'street_view_games',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isp.ForeignKeyDefinition(
          constraintName: 'street_view_rounds_fk_1',
          columns: ['mysteryLocationId'],
          referenceTable: 'mystery_locations',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isp.ForeignKeyAction.noAction,
          onDelete: _isp.ForeignKeyAction.restrict,
          matchType: null,
        ),
      ],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'sv_round_game_num_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'gameId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'roundNumber',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'user_profiles',
      dartName: 'UserProfile',
      schema: 'public',
      module: 'aneshannnn',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'authUserId',
          columnType: _isp.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isp.ColumnDefinition(
          name: 'username',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'displayName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'avatarStoragePath',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'bio',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'preferredLanguage',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
          columnDefault: '\'en\'',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'user_profile_auth_user_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'user_profile_username_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'username',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ijvmy76x.Challenge) {
      return _ijvmy76x.Challenge.fromJson(data) as T;
    }
    if (t == _icwieggc.ChallengeSubmission) {
      return _icwieggc.ChallengeSubmission.fromJson(data) as T;
    }
    if (t == _ige9e9ad.ChallengeType) {
      return _ige9e9ad.ChallengeType.fromJson(data) as T;
    }
    if (t == _i0vicm60.ContentCoverageReport) {
      return _i0vicm60.ContentCoverageReport.fromJson(data) as T;
    }
    if (t == _ik2td68k.Expedition) {
      return _ik2td68k.Expedition.fromJson(data) as T;
    }
    if (t == _iu1m9d4u.ExpeditionDestination) {
      return _iu1m9d4u.ExpeditionDestination.fromJson(data) as T;
    }
    if (t == _iy43tqgd.ExpeditionDestinationInfo) {
      return _iy43tqgd.ExpeditionDestinationInfo.fromJson(data) as T;
    }
    if (t == _iox0huuk.ExpeditionDetails) {
      return _iox0huuk.ExpeditionDetails.fromJson(data) as T;
    }
    if (t == _i0gzozny.ExpeditionEvent) {
      return _i0gzozny.ExpeditionEvent.fromJson(data) as T;
    }
    if (t == _ivqum1q1.ExpeditionEventType) {
      return _ivqum1q1.ExpeditionEventType.fromJson(data) as T;
    }
    if (t == _ira6ymrt.ExpeditionGeoGuess) {
      return _ira6ymrt.ExpeditionGeoGuess.fromJson(data) as T;
    }
    if (t == _i3phe1r7.ExpeditionHistoryEntry) {
      return _i3phe1r7.ExpeditionHistoryEntry.fromJson(data) as T;
    }
    if (t == _i6souilx.ExpeditionMember) {
      return _i6souilx.ExpeditionMember.fromJson(data) as T;
    }
    if (t == _ix2rr2h6.ExpeditionMemberInfo) {
      return _ix2rr2h6.ExpeditionMemberInfo.fromJson(data) as T;
    }
    if (t == _iqkp3zri.ExpeditionMemberRole) {
      return _iqkp3zri.ExpeditionMemberRole.fromJson(data) as T;
    }
    if (t == _i3354q3s.ExpeditionStage) {
      return _i3354q3s.ExpeditionStage.fromJson(data) as T;
    }
    if (t == _ihca4gz3.ExpeditionState) {
      return _ihca4gz3.ExpeditionState.fromJson(data) as T;
    }
    if (t == _icnn8fl1.ExpeditionStatus) {
      return _icnn8fl1.ExpeditionStatus.fromJson(data) as T;
    }
    if (t == _ishhzy9r.GlobalHeritageResult) {
      return _ishhzy9r.GlobalHeritageResult.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ihit256h.HeritageCluster) {
      return _ihit256h.HeritageCluster.fromJson(data) as T;
    }
    if (t == _i0puttkc.HeritageDetailBundle) {
      return _i0puttkc.HeritageDetailBundle.fromJson(data) as T;
    }
    if (t == _iv3sbkp0.HeritageEnrichment) {
      return _iv3sbkp0.HeritageEnrichment.fromJson(data) as T;
    }
    if (t == _i3c2k9y8.HeritageImage) {
      return _i3c2k9y8.HeritageImage.fromJson(data) as T;
    }
    if (t == _imovpp2i.HeritageSite) {
      return _imovpp2i.HeritageSite.fromJson(data) as T;
    }
    if (t == _ic3w5mvn.HeritageSiteNotFoundException) {
      return _ic3w5mvn.HeritageSiteNotFoundException.fromJson(data) as T;
    }
    if (t == _ijbrsaob.HistoricalFact) {
      return _ijbrsaob.HistoricalFact.fromJson(data) as T;
    }
    if (t == _ikawkn1p.LeaderboardEntry) {
      return _ikawkn1p.LeaderboardEntry.fromJson(data) as T;
    }
    if (t == _i4grox4r.MonumentOption) {
      return _i4grox4r.MonumentOption.fromJson(data) as T;
    }
    if (t == _i26ldrnz.MysteryLocation) {
      return _i26ldrnz.MysteryLocation.fromJson(data) as T;
    }
    if (t == _ik0hoz8r.NearbyHeritageSite) {
      return _ik0hoz8r.NearbyHeritageSite.fromJson(data) as T;
    }
    if (t == _iply18vd.PlayerProgress) {
      return _iply18vd.PlayerProgress.fromJson(data) as T;
    }
    if (t == _i9x5wn24.PlayerStats) {
      return _i9x5wn24.PlayerStats.fromJson(data) as T;
    }
    if (t == _ilu808q2.StreetImageryItem) {
      return _ilu808q2.StreetImageryItem.fromJson(data) as T;
    }
    if (t == _iuo6a447.StreetViewGame) {
      return _iuo6a447.StreetViewGame.fromJson(data) as T;
    }
    if (t == _i596af86.StreetViewGameResult) {
      return _i596af86.StreetViewGameResult.fromJson(data) as T;
    }
    if (t == _iausd06a.StreetViewGameStatus) {
      return _iausd06a.StreetViewGameStatus.fromJson(data) as T;
    }
    if (t == _itp66ao2.StreetViewGuess) {
      return _itp66ao2.StreetViewGuess.fromJson(data) as T;
    }
    if (t == _iq4395q9.StreetViewRound) {
      return _iq4395q9.StreetViewRound.fromJson(data) as T;
    }
    if (t == _iqpvgyf2.StreetViewRoundReveal) {
      return _iqpvgyf2.StreetViewRoundReveal.fromJson(data) as T;
    }
    if (t == _isd7a619.StreetViewRoundView) {
      return _isd7a619.StreetViewRoundView.fromJson(data) as T;
    }
    if (t == _i7iqgw8x.SubmissionStatus) {
      return _i7iqgw8x.SubmissionStatus.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _i6gc4kpj.VerificationStatus) {
      return _i6gc4kpj.VerificationStatus.fromJson(data) as T;
    }
    if (t == _is.getType<_ijvmy76x.Challenge?>()) {
      return (data != null ? _ijvmy76x.Challenge.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_icwieggc.ChallengeSubmission?>()) {
      return (data != null
              ? _icwieggc.ChallengeSubmission.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ige9e9ad.ChallengeType?>()) {
      return (data != null ? _ige9e9ad.ChallengeType.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0vicm60.ContentCoverageReport?>()) {
      return (data != null
              ? _i0vicm60.ContentCoverageReport.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ik2td68k.Expedition?>()) {
      return (data != null ? _ik2td68k.Expedition.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iu1m9d4u.ExpeditionDestination?>()) {
      return (data != null
              ? _iu1m9d4u.ExpeditionDestination.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iy43tqgd.ExpeditionDestinationInfo?>()) {
      return (data != null
              ? _iy43tqgd.ExpeditionDestinationInfo.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iox0huuk.ExpeditionDetails?>()) {
      return (data != null ? _iox0huuk.ExpeditionDetails.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0gzozny.ExpeditionEvent?>()) {
      return (data != null ? _i0gzozny.ExpeditionEvent.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ivqum1q1.ExpeditionEventType?>()) {
      return (data != null
              ? _ivqum1q1.ExpeditionEventType.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ira6ymrt.ExpeditionGeoGuess?>()) {
      return (data != null ? _ira6ymrt.ExpeditionGeoGuess.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3phe1r7.ExpeditionHistoryEntry?>()) {
      return (data != null
              ? _i3phe1r7.ExpeditionHistoryEntry.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i6souilx.ExpeditionMember?>()) {
      return (data != null ? _i6souilx.ExpeditionMember.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ix2rr2h6.ExpeditionMemberInfo?>()) {
      return (data != null
              ? _ix2rr2h6.ExpeditionMemberInfo.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqkp3zri.ExpeditionMemberRole?>()) {
      return (data != null
              ? _iqkp3zri.ExpeditionMemberRole.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i3354q3s.ExpeditionStage?>()) {
      return (data != null ? _i3354q3s.ExpeditionStage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ihca4gz3.ExpeditionState?>()) {
      return (data != null ? _ihca4gz3.ExpeditionState.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_icnn8fl1.ExpeditionStatus?>()) {
      return (data != null ? _icnn8fl1.ExpeditionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ishhzy9r.GlobalHeritageResult?>()) {
      return (data != null
              ? _ishhzy9r.GlobalHeritageResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ihit256h.HeritageCluster?>()) {
      return (data != null ? _ihit256h.HeritageCluster.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0puttkc.HeritageDetailBundle?>()) {
      return (data != null
              ? _i0puttkc.HeritageDetailBundle.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iv3sbkp0.HeritageEnrichment?>()) {
      return (data != null ? _iv3sbkp0.HeritageEnrichment.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i3c2k9y8.HeritageImage?>()) {
      return (data != null ? _i3c2k9y8.HeritageImage.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_imovpp2i.HeritageSite?>()) {
      return (data != null ? _imovpp2i.HeritageSite.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ic3w5mvn.HeritageSiteNotFoundException?>()) {
      return (data != null
              ? _ic3w5mvn.HeritageSiteNotFoundException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijbrsaob.HistoricalFact?>()) {
      return (data != null ? _ijbrsaob.HistoricalFact.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ikawkn1p.LeaderboardEntry?>()) {
      return (data != null ? _ikawkn1p.LeaderboardEntry.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i4grox4r.MonumentOption?>()) {
      return (data != null ? _i4grox4r.MonumentOption.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i26ldrnz.MysteryLocation?>()) {
      return (data != null ? _i26ldrnz.MysteryLocation.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ik0hoz8r.NearbyHeritageSite?>()) {
      return (data != null ? _ik0hoz8r.NearbyHeritageSite.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iply18vd.PlayerProgress?>()) {
      return (data != null ? _iply18vd.PlayerProgress.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i9x5wn24.PlayerStats?>()) {
      return (data != null ? _i9x5wn24.PlayerStats.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ilu808q2.StreetImageryItem?>()) {
      return (data != null ? _ilu808q2.StreetImageryItem.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iuo6a447.StreetViewGame?>()) {
      return (data != null ? _iuo6a447.StreetViewGame.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i596af86.StreetViewGameResult?>()) {
      return (data != null
              ? _i596af86.StreetViewGameResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iausd06a.StreetViewGameStatus?>()) {
      return (data != null
              ? _iausd06a.StreetViewGameStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_itp66ao2.StreetViewGuess?>()) {
      return (data != null ? _itp66ao2.StreetViewGuess.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iq4395q9.StreetViewRound?>()) {
      return (data != null ? _iq4395q9.StreetViewRound.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqpvgyf2.StreetViewRoundReveal?>()) {
      return (data != null
              ? _iqpvgyf2.StreetViewRoundReveal.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_isd7a619.StreetViewRoundView?>()) {
      return (data != null
              ? _isd7a619.StreetViewRoundView.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_i7iqgw8x.SubmissionStatus?>()) {
      return (data != null ? _i7iqgw8x.SubmissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i6gc4kpj.VerificationStatus?>()) {
      return (data != null ? _i6gc4kpj.VerificationStatus.fromJson(data) : null)
          as T;
    }
    if (t == List<_ix2rr2h6.ExpeditionMemberInfo>) {
      return (data as List)
              .map((e) => deserialize<_ix2rr2h6.ExpeditionMemberInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_iy43tqgd.ExpeditionDestinationInfo>) {
      return (data as List)
              .map((e) => deserialize<_iy43tqgd.ExpeditionDestinationInfo>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_iy43tqgd.ExpeditionDestinationInfo>?>()) {
      return (data != null
              ? (data as List)
                    .map(
                      (e) =>
                          deserialize<_iy43tqgd.ExpeditionDestinationInfo>(e),
                    )
                    .toList()
              : null)
          as T;
    }
    if (t == _is.getType<List<_ix2rr2h6.ExpeditionMemberInfo>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ix2rr2h6.ExpeditionMemberInfo>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_imovpp2i.HeritageSite>) {
      return (data as List)
              .map((e) => deserialize<_imovpp2i.HeritageSite>(e))
              .toList()
          as T;
    }
    if (t == List<_ihit256h.HeritageCluster>) {
      return (data as List)
              .map((e) => deserialize<_ihit256h.HeritageCluster>(e))
              .toList()
          as T;
    }
    if (t == List<_ijbrsaob.HistoricalFact>) {
      return (data as List)
              .map((e) => deserialize<_ijbrsaob.HistoricalFact>(e))
              .toList()
          as T;
    }
    if (t == List<_i3c2k9y8.HeritageImage>) {
      return (data as List)
              .map((e) => deserialize<_i3c2k9y8.HeritageImage>(e))
              .toList()
          as T;
    }
    if (t == List<_ilu808q2.StreetImageryItem>) {
      return (data as List)
              .map((e) => deserialize<_ilu808q2.StreetImageryItem>(e))
              .toList()
          as T;
    }
    if (t == List<_i4grox4r.MonumentOption>) {
      return (data as List)
              .map((e) => deserialize<_i4grox4r.MonumentOption>(e))
              .toList()
          as T;
    }
    if (t == List<_irubbewk.Challenge>) {
      return (data as List)
              .map((e) => deserialize<_irubbewk.Challenge>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i8y7xlpe.ExpeditionDestinationInfo>) {
      return (data as List)
              .map((e) => deserialize<_i8y7xlpe.ExpeditionDestinationInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_iaio8x6p.ExpeditionGeoGuess>) {
      return (data as List)
              .map((e) => deserialize<_iaio8x6p.ExpeditionGeoGuess>(e))
              .toList()
          as T;
    }
    if (t == List<_is11vj8w.NearbyHeritageSite>) {
      return (data as List)
              .map((e) => deserialize<_is11vj8w.NearbyHeritageSite>(e))
              .toList()
          as T;
    }
    if (t == List<_i2vkmodf.HeritageSite>) {
      return (data as List)
              .map((e) => deserialize<_i2vkmodf.HeritageSite>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i3d7nmhp.HistoricalFact>) {
      return (data as List)
              .map((e) => deserialize<_i3d7nmhp.HistoricalFact>(e))
              .toList()
          as T;
    }
    if (t == List<_iew1hd9h.HeritageImage>) {
      return (data as List)
              .map((e) => deserialize<_iew1hd9h.HeritageImage>(e))
              .toList()
          as T;
    }
    if (t == List<_ik8eou5v.StreetImageryItem>) {
      return (data as List)
              .map((e) => deserialize<_ik8eou5v.StreetImageryItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ih1q8m6q.LeaderboardEntry>) {
      return (data as List)
              .map((e) => deserialize<_ih1q8m6q.LeaderboardEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_idk70a0h.ExpeditionHistoryEntry>) {
      return (data as List)
              .map((e) => deserialize<_idk70a0h.ExpeditionHistoryEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_i5ednyer.StreetViewGameResult>) {
      return (data as List)
              .map((e) => deserialize<_i5ednyer.StreetViewGameResult>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _is.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ijvmy76x.Challenge => 'Challenge',
      _icwieggc.ChallengeSubmission => 'ChallengeSubmission',
      _ige9e9ad.ChallengeType => 'ChallengeType',
      _i0vicm60.ContentCoverageReport => 'ContentCoverageReport',
      _ik2td68k.Expedition => 'Expedition',
      _iu1m9d4u.ExpeditionDestination => 'ExpeditionDestination',
      _iy43tqgd.ExpeditionDestinationInfo => 'ExpeditionDestinationInfo',
      _iox0huuk.ExpeditionDetails => 'ExpeditionDetails',
      _i0gzozny.ExpeditionEvent => 'ExpeditionEvent',
      _ivqum1q1.ExpeditionEventType => 'ExpeditionEventType',
      _ira6ymrt.ExpeditionGeoGuess => 'ExpeditionGeoGuess',
      _i3phe1r7.ExpeditionHistoryEntry => 'ExpeditionHistoryEntry',
      _i6souilx.ExpeditionMember => 'ExpeditionMember',
      _ix2rr2h6.ExpeditionMemberInfo => 'ExpeditionMemberInfo',
      _iqkp3zri.ExpeditionMemberRole => 'ExpeditionMemberRole',
      _i3354q3s.ExpeditionStage => 'ExpeditionStage',
      _ihca4gz3.ExpeditionState => 'ExpeditionState',
      _icnn8fl1.ExpeditionStatus => 'ExpeditionStatus',
      _ishhzy9r.GlobalHeritageResult => 'GlobalHeritageResult',
      _izw8z7ou.Greeting => 'Greeting',
      _ihit256h.HeritageCluster => 'HeritageCluster',
      _i0puttkc.HeritageDetailBundle => 'HeritageDetailBundle',
      _iv3sbkp0.HeritageEnrichment => 'HeritageEnrichment',
      _i3c2k9y8.HeritageImage => 'HeritageImage',
      _imovpp2i.HeritageSite => 'HeritageSite',
      _ic3w5mvn.HeritageSiteNotFoundException =>
        'HeritageSiteNotFoundException',
      _ijbrsaob.HistoricalFact => 'HistoricalFact',
      _ikawkn1p.LeaderboardEntry => 'LeaderboardEntry',
      _i4grox4r.MonumentOption => 'MonumentOption',
      _i26ldrnz.MysteryLocation => 'MysteryLocation',
      _ik0hoz8r.NearbyHeritageSite => 'NearbyHeritageSite',
      _iply18vd.PlayerProgress => 'PlayerProgress',
      _i9x5wn24.PlayerStats => 'PlayerStats',
      _ilu808q2.StreetImageryItem => 'StreetImageryItem',
      _iuo6a447.StreetViewGame => 'StreetViewGame',
      _i596af86.StreetViewGameResult => 'StreetViewGameResult',
      _iausd06a.StreetViewGameStatus => 'StreetViewGameStatus',
      _itp66ao2.StreetViewGuess => 'StreetViewGuess',
      _iq4395q9.StreetViewRound => 'StreetViewRound',
      _iqpvgyf2.StreetViewRoundReveal => 'StreetViewRoundReveal',
      _isd7a619.StreetViewRoundView => 'StreetViewRoundView',
      _i7iqgw8x.SubmissionStatus => 'SubmissionStatus',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _i6gc4kpj.VerificationStatus => 'VerificationStatus',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('aneshannnn.', '');
    }

    switch (data) {
      case _ijvmy76x.Challenge():
        return 'Challenge';
      case _icwieggc.ChallengeSubmission():
        return 'ChallengeSubmission';
      case _ige9e9ad.ChallengeType():
        return 'ChallengeType';
      case _i0vicm60.ContentCoverageReport():
        return 'ContentCoverageReport';
      case _ik2td68k.Expedition():
        return 'Expedition';
      case _iu1m9d4u.ExpeditionDestination():
        return 'ExpeditionDestination';
      case _iy43tqgd.ExpeditionDestinationInfo():
        return 'ExpeditionDestinationInfo';
      case _iox0huuk.ExpeditionDetails():
        return 'ExpeditionDetails';
      case _i0gzozny.ExpeditionEvent():
        return 'ExpeditionEvent';
      case _ivqum1q1.ExpeditionEventType():
        return 'ExpeditionEventType';
      case _ira6ymrt.ExpeditionGeoGuess():
        return 'ExpeditionGeoGuess';
      case _i3phe1r7.ExpeditionHistoryEntry():
        return 'ExpeditionHistoryEntry';
      case _i6souilx.ExpeditionMember():
        return 'ExpeditionMember';
      case _ix2rr2h6.ExpeditionMemberInfo():
        return 'ExpeditionMemberInfo';
      case _iqkp3zri.ExpeditionMemberRole():
        return 'ExpeditionMemberRole';
      case _i3354q3s.ExpeditionStage():
        return 'ExpeditionStage';
      case _ihca4gz3.ExpeditionState():
        return 'ExpeditionState';
      case _icnn8fl1.ExpeditionStatus():
        return 'ExpeditionStatus';
      case _ishhzy9r.GlobalHeritageResult():
        return 'GlobalHeritageResult';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ihit256h.HeritageCluster():
        return 'HeritageCluster';
      case _i0puttkc.HeritageDetailBundle():
        return 'HeritageDetailBundle';
      case _iv3sbkp0.HeritageEnrichment():
        return 'HeritageEnrichment';
      case _i3c2k9y8.HeritageImage():
        return 'HeritageImage';
      case _imovpp2i.HeritageSite():
        return 'HeritageSite';
      case _ic3w5mvn.HeritageSiteNotFoundException():
        return 'HeritageSiteNotFoundException';
      case _ijbrsaob.HistoricalFact():
        return 'HistoricalFact';
      case _ikawkn1p.LeaderboardEntry():
        return 'LeaderboardEntry';
      case _i4grox4r.MonumentOption():
        return 'MonumentOption';
      case _i26ldrnz.MysteryLocation():
        return 'MysteryLocation';
      case _ik0hoz8r.NearbyHeritageSite():
        return 'NearbyHeritageSite';
      case _iply18vd.PlayerProgress():
        return 'PlayerProgress';
      case _i9x5wn24.PlayerStats():
        return 'PlayerStats';
      case _ilu808q2.StreetImageryItem():
        return 'StreetImageryItem';
      case _iuo6a447.StreetViewGame():
        return 'StreetViewGame';
      case _i596af86.StreetViewGameResult():
        return 'StreetViewGameResult';
      case _iausd06a.StreetViewGameStatus():
        return 'StreetViewGameStatus';
      case _itp66ao2.StreetViewGuess():
        return 'StreetViewGuess';
      case _iq4395q9.StreetViewRound():
        return 'StreetViewRound';
      case _iqpvgyf2.StreetViewRoundReveal():
        return 'StreetViewRoundReveal';
      case _isd7a619.StreetViewRoundView():
        return 'StreetViewRoundView';
      case _i7iqgw8x.SubmissionStatus():
        return 'SubmissionStatus';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
      case _i6gc4kpj.VerificationStatus():
        return 'VerificationStatus';
    }
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Challenge') {
      return deserialize<_ijvmy76x.Challenge>(data['data']);
    }
    if (dataClassName == 'ChallengeSubmission') {
      return deserialize<_icwieggc.ChallengeSubmission>(data['data']);
    }
    if (dataClassName == 'ChallengeType') {
      return deserialize<_ige9e9ad.ChallengeType>(data['data']);
    }
    if (dataClassName == 'ContentCoverageReport') {
      return deserialize<_i0vicm60.ContentCoverageReport>(data['data']);
    }
    if (dataClassName == 'Expedition') {
      return deserialize<_ik2td68k.Expedition>(data['data']);
    }
    if (dataClassName == 'ExpeditionDestination') {
      return deserialize<_iu1m9d4u.ExpeditionDestination>(data['data']);
    }
    if (dataClassName == 'ExpeditionDestinationInfo') {
      return deserialize<_iy43tqgd.ExpeditionDestinationInfo>(data['data']);
    }
    if (dataClassName == 'ExpeditionDetails') {
      return deserialize<_iox0huuk.ExpeditionDetails>(data['data']);
    }
    if (dataClassName == 'ExpeditionEvent') {
      return deserialize<_i0gzozny.ExpeditionEvent>(data['data']);
    }
    if (dataClassName == 'ExpeditionEventType') {
      return deserialize<_ivqum1q1.ExpeditionEventType>(data['data']);
    }
    if (dataClassName == 'ExpeditionGeoGuess') {
      return deserialize<_ira6ymrt.ExpeditionGeoGuess>(data['data']);
    }
    if (dataClassName == 'ExpeditionHistoryEntry') {
      return deserialize<_i3phe1r7.ExpeditionHistoryEntry>(data['data']);
    }
    if (dataClassName == 'ExpeditionMember') {
      return deserialize<_i6souilx.ExpeditionMember>(data['data']);
    }
    if (dataClassName == 'ExpeditionMemberInfo') {
      return deserialize<_ix2rr2h6.ExpeditionMemberInfo>(data['data']);
    }
    if (dataClassName == 'ExpeditionMemberRole') {
      return deserialize<_iqkp3zri.ExpeditionMemberRole>(data['data']);
    }
    if (dataClassName == 'ExpeditionStage') {
      return deserialize<_i3354q3s.ExpeditionStage>(data['data']);
    }
    if (dataClassName == 'ExpeditionState') {
      return deserialize<_ihca4gz3.ExpeditionState>(data['data']);
    }
    if (dataClassName == 'ExpeditionStatus') {
      return deserialize<_icnn8fl1.ExpeditionStatus>(data['data']);
    }
    if (dataClassName == 'GlobalHeritageResult') {
      return deserialize<_ishhzy9r.GlobalHeritageResult>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'HeritageCluster') {
      return deserialize<_ihit256h.HeritageCluster>(data['data']);
    }
    if (dataClassName == 'HeritageDetailBundle') {
      return deserialize<_i0puttkc.HeritageDetailBundle>(data['data']);
    }
    if (dataClassName == 'HeritageEnrichment') {
      return deserialize<_iv3sbkp0.HeritageEnrichment>(data['data']);
    }
    if (dataClassName == 'HeritageImage') {
      return deserialize<_i3c2k9y8.HeritageImage>(data['data']);
    }
    if (dataClassName == 'HeritageSite') {
      return deserialize<_imovpp2i.HeritageSite>(data['data']);
    }
    if (dataClassName == 'HeritageSiteNotFoundException') {
      return deserialize<_ic3w5mvn.HeritageSiteNotFoundException>(data['data']);
    }
    if (dataClassName == 'HistoricalFact') {
      return deserialize<_ijbrsaob.HistoricalFact>(data['data']);
    }
    if (dataClassName == 'LeaderboardEntry') {
      return deserialize<_ikawkn1p.LeaderboardEntry>(data['data']);
    }
    if (dataClassName == 'MonumentOption') {
      return deserialize<_i4grox4r.MonumentOption>(data['data']);
    }
    if (dataClassName == 'MysteryLocation') {
      return deserialize<_i26ldrnz.MysteryLocation>(data['data']);
    }
    if (dataClassName == 'NearbyHeritageSite') {
      return deserialize<_ik0hoz8r.NearbyHeritageSite>(data['data']);
    }
    if (dataClassName == 'PlayerProgress') {
      return deserialize<_iply18vd.PlayerProgress>(data['data']);
    }
    if (dataClassName == 'PlayerStats') {
      return deserialize<_i9x5wn24.PlayerStats>(data['data']);
    }
    if (dataClassName == 'StreetImageryItem') {
      return deserialize<_ilu808q2.StreetImageryItem>(data['data']);
    }
    if (dataClassName == 'StreetViewGame') {
      return deserialize<_iuo6a447.StreetViewGame>(data['data']);
    }
    if (dataClassName == 'StreetViewGameResult') {
      return deserialize<_i596af86.StreetViewGameResult>(data['data']);
    }
    if (dataClassName == 'StreetViewGameStatus') {
      return deserialize<_iausd06a.StreetViewGameStatus>(data['data']);
    }
    if (dataClassName == 'StreetViewGuess') {
      return deserialize<_itp66ao2.StreetViewGuess>(data['data']);
    }
    if (dataClassName == 'StreetViewRound') {
      return deserialize<_iq4395q9.StreetViewRound>(data['data']);
    }
    if (dataClassName == 'StreetViewRoundReveal') {
      return deserialize<_iqpvgyf2.StreetViewRoundReveal>(data['data']);
    }
    if (dataClassName == 'StreetViewRoundView') {
      return deserialize<_isd7a619.StreetViewRoundView>(data['data']);
    }
    if (dataClassName == 'SubmissionStatus') {
      return deserialize<_i7iqgw8x.SubmissionStatus>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    if (dataClassName == 'VerificationStatus') {
      return deserialize<_i6gc4kpj.VerificationStatus>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('aneshannnn', this);
    _iacs.Protocol().registerHostProtocol('aneshannnn', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _ijvmy76x.Challenge:
        return _ijvmy76x.Challenge.t;
      case _icwieggc.ChallengeSubmission:
        return _icwieggc.ChallengeSubmission.t;
      case _ik2td68k.Expedition:
        return _ik2td68k.Expedition.t;
      case _iu1m9d4u.ExpeditionDestination:
        return _iu1m9d4u.ExpeditionDestination.t;
      case _ira6ymrt.ExpeditionGeoGuess:
        return _ira6ymrt.ExpeditionGeoGuess.t;
      case _i6souilx.ExpeditionMember:
        return _i6souilx.ExpeditionMember.t;
      case _ihca4gz3.ExpeditionState:
        return _ihca4gz3.ExpeditionState.t;
      case _iv3sbkp0.HeritageEnrichment:
        return _iv3sbkp0.HeritageEnrichment.t;
      case _imovpp2i.HeritageSite:
        return _imovpp2i.HeritageSite.t;
      case _ijbrsaob.HistoricalFact:
        return _ijbrsaob.HistoricalFact.t;
      case _i26ldrnz.MysteryLocation:
        return _i26ldrnz.MysteryLocation.t;
      case _iply18vd.PlayerProgress:
        return _iply18vd.PlayerProgress.t;
      case _iuo6a447.StreetViewGame:
        return _iuo6a447.StreetViewGame.t;
      case _i596af86.StreetViewGameResult:
        return _i596af86.StreetViewGameResult.t;
      case _itp66ao2.StreetViewGuess:
        return _itp66ao2.StreetViewGuess.t;
      case _iq4395q9.StreetViewRound:
        return _iq4395q9.StreetViewRound.t;
      case _ir2mn8w1.UserProfile:
        return _ir2mn8w1.UserProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'aneshannnn';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
