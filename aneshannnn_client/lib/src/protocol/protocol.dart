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
import 'package:aneshannnn_client/src/protocol/challenge.dart' as _iyn32etr;
import 'package:aneshannnn_client/src/protocol/expedition_destination_info.dart'
    as _isetmm0e;
import 'package:aneshannnn_client/src/protocol/expedition_geo_guess.dart'
    as _ihcj2xlq;
import 'package:aneshannnn_client/src/protocol/expedition_history_entry.dart'
    as _inv7kfec;
import 'package:aneshannnn_client/src/protocol/heritage_image.dart'
    as _ispz3nj7;
import 'package:aneshannnn_client/src/protocol/heritage_site.dart' as _ibxwk7h4;
import 'package:aneshannnn_client/src/protocol/historical_fact.dart'
    as _iz5tbtp8;
import 'package:aneshannnn_client/src/protocol/leaderboard_entry.dart'
    as _iyakuhv1;
import 'package:aneshannnn_client/src/protocol/nearby_heritage_site.dart'
    as _ie59344r;
import 'package:aneshannnn_client/src/protocol/street_imagery_item.dart'
    as _iv9zfvad;
import 'package:aneshannnn_client/src/protocol/street_view_game_result.dart'
    as _iqkob1jp;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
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
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ijvmy76x.Challenge>,
          _isc.getType<_icwieggc.ChallengeSubmission>,
          _isc.getType<_ige9e9ad.ChallengeType>,
          _isc.getType<_i0vicm60.ContentCoverageReport>,
          _isc.getType<_ik2td68k.Expedition>,
          _isc.getType<_iu1m9d4u.ExpeditionDestination>,
          _isc.getType<_iy43tqgd.ExpeditionDestinationInfo>,
          _isc.getType<_iox0huuk.ExpeditionDetails>,
          _isc.getType<_i0gzozny.ExpeditionEvent>,
          _isc.getType<_ivqum1q1.ExpeditionEventType>,
          _isc.getType<_ira6ymrt.ExpeditionGeoGuess>,
          _isc.getType<_i3phe1r7.ExpeditionHistoryEntry>,
          _isc.getType<_i6souilx.ExpeditionMember>,
          _isc.getType<_ix2rr2h6.ExpeditionMemberInfo>,
          _isc.getType<_iqkp3zri.ExpeditionMemberRole>,
          _isc.getType<_i3354q3s.ExpeditionStage>,
          _isc.getType<_ihca4gz3.ExpeditionState>,
          _isc.getType<_icnn8fl1.ExpeditionStatus>,
          _isc.getType<_ishhzy9r.GlobalHeritageResult>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ihit256h.HeritageCluster>,
          _isc.getType<_i0puttkc.HeritageDetailBundle>,
          _isc.getType<_iv3sbkp0.HeritageEnrichment>,
          _isc.getType<_i3c2k9y8.HeritageImage>,
          _isc.getType<_imovpp2i.HeritageSite>,
          _isc.getType<_ic3w5mvn.HeritageSiteNotFoundException>,
          _isc.getType<_ijbrsaob.HistoricalFact>,
          _isc.getType<_ikawkn1p.LeaderboardEntry>,
          _isc.getType<_i4grox4r.MonumentOption>,
          _isc.getType<_i26ldrnz.MysteryLocation>,
          _isc.getType<_ik0hoz8r.NearbyHeritageSite>,
          _isc.getType<_iply18vd.PlayerProgress>,
          _isc.getType<_i9x5wn24.PlayerStats>,
          _isc.getType<_ilu808q2.StreetImageryItem>,
          _isc.getType<_iuo6a447.StreetViewGame>,
          _isc.getType<_i596af86.StreetViewGameResult>,
          _isc.getType<_iausd06a.StreetViewGameStatus>,
          _isc.getType<_itp66ao2.StreetViewGuess>,
          _isc.getType<_iq4395q9.StreetViewRound>,
          _isc.getType<_iqpvgyf2.StreetViewRoundReveal>,
          _isc.getType<_isd7a619.StreetViewRoundView>,
          _isc.getType<_i7iqgw8x.SubmissionStatus>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_i6gc4kpj.VerificationStatus>,
          _isc.getType<_ijvmy76x.Challenge?>,
          _isc.getType<_icwieggc.ChallengeSubmission?>,
          _isc.getType<_ige9e9ad.ChallengeType?>,
          _isc.getType<_i0vicm60.ContentCoverageReport?>,
          _isc.getType<_ik2td68k.Expedition?>,
          _isc.getType<_iu1m9d4u.ExpeditionDestination?>,
          _isc.getType<_iy43tqgd.ExpeditionDestinationInfo?>,
          _isc.getType<_iox0huuk.ExpeditionDetails?>,
          _isc.getType<_i0gzozny.ExpeditionEvent?>,
          _isc.getType<_ivqum1q1.ExpeditionEventType?>,
          _isc.getType<_ira6ymrt.ExpeditionGeoGuess?>,
          _isc.getType<_i3phe1r7.ExpeditionHistoryEntry?>,
          _isc.getType<_i6souilx.ExpeditionMember?>,
          _isc.getType<_ix2rr2h6.ExpeditionMemberInfo?>,
          _isc.getType<_iqkp3zri.ExpeditionMemberRole?>,
          _isc.getType<_i3354q3s.ExpeditionStage?>,
          _isc.getType<_ihca4gz3.ExpeditionState?>,
          _isc.getType<_icnn8fl1.ExpeditionStatus?>,
          _isc.getType<_ishhzy9r.GlobalHeritageResult?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ihit256h.HeritageCluster?>,
          _isc.getType<_i0puttkc.HeritageDetailBundle?>,
          _isc.getType<_iv3sbkp0.HeritageEnrichment?>,
          _isc.getType<_i3c2k9y8.HeritageImage?>,
          _isc.getType<_imovpp2i.HeritageSite?>,
          _isc.getType<_ic3w5mvn.HeritageSiteNotFoundException?>,
          _isc.getType<_ijbrsaob.HistoricalFact?>,
          _isc.getType<_ikawkn1p.LeaderboardEntry?>,
          _isc.getType<_i4grox4r.MonumentOption?>,
          _isc.getType<_i26ldrnz.MysteryLocation?>,
          _isc.getType<_ik0hoz8r.NearbyHeritageSite?>,
          _isc.getType<_iply18vd.PlayerProgress?>,
          _isc.getType<_i9x5wn24.PlayerStats?>,
          _isc.getType<_ilu808q2.StreetImageryItem?>,
          _isc.getType<_iuo6a447.StreetViewGame?>,
          _isc.getType<_i596af86.StreetViewGameResult?>,
          _isc.getType<_iausd06a.StreetViewGameStatus?>,
          _isc.getType<_itp66ao2.StreetViewGuess?>,
          _isc.getType<_iq4395q9.StreetViewRound?>,
          _isc.getType<_iqpvgyf2.StreetViewRoundReveal?>,
          _isc.getType<_isd7a619.StreetViewRoundView?>,
          _isc.getType<_i7iqgw8x.SubmissionStatus?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<_i6gc4kpj.VerificationStatus?>,
          _isc.getType<List<_ix2rr2h6.ExpeditionMemberInfo>>,
          _isc.getType<List<_iy43tqgd.ExpeditionDestinationInfo>>,
          _isc.getType<List<_iy43tqgd.ExpeditionDestinationInfo>?>,
          _isc.getType<List<_ix2rr2h6.ExpeditionMemberInfo>?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_imovpp2i.HeritageSite>>,
          _isc.getType<List<_ihit256h.HeritageCluster>>,
          _isc.getType<List<_ijbrsaob.HistoricalFact>>,
          _isc.getType<List<_i3c2k9y8.HeritageImage>>,
          _isc.getType<List<_ilu808q2.StreetImageryItem>>,
          _isc.getType<List<_i4grox4r.MonumentOption>>,
          _isc.getType<List<_iyn32etr.Challenge>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_isetmm0e.ExpeditionDestinationInfo>>,
          _isc.getType<List<_ihcj2xlq.ExpeditionGeoGuess>>,
          _isc.getType<List<_ie59344r.NearbyHeritageSite>>,
          _isc.getType<List<_ibxwk7h4.HeritageSite>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iz5tbtp8.HistoricalFact>>,
          _isc.getType<List<_ispz3nj7.HeritageImage>>,
          _isc.getType<List<_iv9zfvad.StreetImageryItem>>,
          _isc.getType<List<_iyakuhv1.LeaderboardEntry>>,
          _isc.getType<List<_inv7kfec.ExpeditionHistoryEntry>>,
          _isc.getType<List<_iqkob1jp.StreetViewGameResult>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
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

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _isc.getType<_ijvmy76x.Challenge?>()) {
      return (data != null ? _ijvmy76x.Challenge.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_icwieggc.ChallengeSubmission?>()) {
      return (data != null
              ? _icwieggc.ChallengeSubmission.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ige9e9ad.ChallengeType?>()) {
      return (data != null ? _ige9e9ad.ChallengeType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0vicm60.ContentCoverageReport?>()) {
      return (data != null
              ? _i0vicm60.ContentCoverageReport.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ik2td68k.Expedition?>()) {
      return (data != null ? _ik2td68k.Expedition.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iu1m9d4u.ExpeditionDestination?>()) {
      return (data != null
              ? _iu1m9d4u.ExpeditionDestination.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iy43tqgd.ExpeditionDestinationInfo?>()) {
      return (data != null
              ? _iy43tqgd.ExpeditionDestinationInfo.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iox0huuk.ExpeditionDetails?>()) {
      return (data != null ? _iox0huuk.ExpeditionDetails.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0gzozny.ExpeditionEvent?>()) {
      return (data != null ? _i0gzozny.ExpeditionEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivqum1q1.ExpeditionEventType?>()) {
      return (data != null
              ? _ivqum1q1.ExpeditionEventType.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ira6ymrt.ExpeditionGeoGuess?>()) {
      return (data != null ? _ira6ymrt.ExpeditionGeoGuess.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3phe1r7.ExpeditionHistoryEntry?>()) {
      return (data != null
              ? _i3phe1r7.ExpeditionHistoryEntry.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6souilx.ExpeditionMember?>()) {
      return (data != null ? _i6souilx.ExpeditionMember.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ix2rr2h6.ExpeditionMemberInfo?>()) {
      return (data != null
              ? _ix2rr2h6.ExpeditionMemberInfo.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqkp3zri.ExpeditionMemberRole?>()) {
      return (data != null
              ? _iqkp3zri.ExpeditionMemberRole.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i3354q3s.ExpeditionStage?>()) {
      return (data != null ? _i3354q3s.ExpeditionStage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihca4gz3.ExpeditionState?>()) {
      return (data != null ? _ihca4gz3.ExpeditionState.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icnn8fl1.ExpeditionStatus?>()) {
      return (data != null ? _icnn8fl1.ExpeditionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ishhzy9r.GlobalHeritageResult?>()) {
      return (data != null
              ? _ishhzy9r.GlobalHeritageResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihit256h.HeritageCluster?>()) {
      return (data != null ? _ihit256h.HeritageCluster.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0puttkc.HeritageDetailBundle?>()) {
      return (data != null
              ? _i0puttkc.HeritageDetailBundle.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iv3sbkp0.HeritageEnrichment?>()) {
      return (data != null ? _iv3sbkp0.HeritageEnrichment.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3c2k9y8.HeritageImage?>()) {
      return (data != null ? _i3c2k9y8.HeritageImage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imovpp2i.HeritageSite?>()) {
      return (data != null ? _imovpp2i.HeritageSite.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ic3w5mvn.HeritageSiteNotFoundException?>()) {
      return (data != null
              ? _ic3w5mvn.HeritageSiteNotFoundException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijbrsaob.HistoricalFact?>()) {
      return (data != null ? _ijbrsaob.HistoricalFact.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikawkn1p.LeaderboardEntry?>()) {
      return (data != null ? _ikawkn1p.LeaderboardEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4grox4r.MonumentOption?>()) {
      return (data != null ? _i4grox4r.MonumentOption.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i26ldrnz.MysteryLocation?>()) {
      return (data != null ? _i26ldrnz.MysteryLocation.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ik0hoz8r.NearbyHeritageSite?>()) {
      return (data != null ? _ik0hoz8r.NearbyHeritageSite.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iply18vd.PlayerProgress?>()) {
      return (data != null ? _iply18vd.PlayerProgress.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9x5wn24.PlayerStats?>()) {
      return (data != null ? _i9x5wn24.PlayerStats.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ilu808q2.StreetImageryItem?>()) {
      return (data != null ? _ilu808q2.StreetImageryItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iuo6a447.StreetViewGame?>()) {
      return (data != null ? _iuo6a447.StreetViewGame.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i596af86.StreetViewGameResult?>()) {
      return (data != null
              ? _i596af86.StreetViewGameResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iausd06a.StreetViewGameStatus?>()) {
      return (data != null
              ? _iausd06a.StreetViewGameStatus.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_itp66ao2.StreetViewGuess?>()) {
      return (data != null ? _itp66ao2.StreetViewGuess.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iq4395q9.StreetViewRound?>()) {
      return (data != null ? _iq4395q9.StreetViewRound.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqpvgyf2.StreetViewRoundReveal?>()) {
      return (data != null
              ? _iqpvgyf2.StreetViewRoundReveal.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_isd7a619.StreetViewRoundView?>()) {
      return (data != null
              ? _isd7a619.StreetViewRoundView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i7iqgw8x.SubmissionStatus?>()) {
      return (data != null ? _i7iqgw8x.SubmissionStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6gc4kpj.VerificationStatus?>()) {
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
    if (t == _isc.getType<List<_iy43tqgd.ExpeditionDestinationInfo>?>()) {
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
    if (t == _isc.getType<List<_ix2rr2h6.ExpeditionMemberInfo>?>()) {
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
    if (t == List<_iyn32etr.Challenge>) {
      return (data as List)
              .map((e) => deserialize<_iyn32etr.Challenge>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_isetmm0e.ExpeditionDestinationInfo>) {
      return (data as List)
              .map((e) => deserialize<_isetmm0e.ExpeditionDestinationInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_ihcj2xlq.ExpeditionGeoGuess>) {
      return (data as List)
              .map((e) => deserialize<_ihcj2xlq.ExpeditionGeoGuess>(e))
              .toList()
          as T;
    }
    if (t == List<_ie59344r.NearbyHeritageSite>) {
      return (data as List)
              .map((e) => deserialize<_ie59344r.NearbyHeritageSite>(e))
              .toList()
          as T;
    }
    if (t == List<_ibxwk7h4.HeritageSite>) {
      return (data as List)
              .map((e) => deserialize<_ibxwk7h4.HeritageSite>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iz5tbtp8.HistoricalFact>) {
      return (data as List)
              .map((e) => deserialize<_iz5tbtp8.HistoricalFact>(e))
              .toList()
          as T;
    }
    if (t == List<_ispz3nj7.HeritageImage>) {
      return (data as List)
              .map((e) => deserialize<_ispz3nj7.HeritageImage>(e))
              .toList()
          as T;
    }
    if (t == List<_iv9zfvad.StreetImageryItem>) {
      return (data as List)
              .map((e) => deserialize<_iv9zfvad.StreetImageryItem>(e))
              .toList()
          as T;
    }
    if (t == List<_iyakuhv1.LeaderboardEntry>) {
      return (data as List)
              .map((e) => deserialize<_iyakuhv1.LeaderboardEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_inv7kfec.ExpeditionHistoryEntry>) {
      return (data as List)
              .map((e) => deserialize<_inv7kfec.ExpeditionHistoryEntry>(e))
              .toList()
          as T;
    }
    if (t == List<_iqkob1jp.StreetViewGameResult>) {
      return (data as List)
              .map((e) => deserialize<_iqkob1jp.StreetViewGameResult>(e))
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
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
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
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('aneshannnn', this);
    _iacc.Protocol().registerHostProtocol('aneshannnn', this);
  }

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
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
