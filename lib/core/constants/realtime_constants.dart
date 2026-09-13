/// Configuration for the two real-time services backing online (video/voice)
/// consultations for doctors and nurses: Agora RTC (the media layer) and
/// Pusher (the call-lifecycle signaling layer - "patient joined", "call
/// ended remotely", etc., over `private-call.{bookingId}` channels
/// authorized via `ApiConstants.broadcastingAuthApi`).
///
/// TODO(backend): [agoraAppId]/[pusherAppKey]/[pusherCluster] are still
/// placeholders. This is the same Laravel backend (admin.hospedale.com) the
/// sibling patient app already talks to for its own Agora/Pusher-backed
/// calls, so it likely shares one Agora project and one Pusher app across
/// both clients - but that has not been confirmed here, so the real values
/// must be filled in (from the same project, or a provider-specific one)
/// before this feature can go live. Left empty rather than guessed values,
/// per [isPusherConfigured]/[isAgoraConfigured] below, which fail loudly
/// with a clear log instead of silently misbehaving until then.
class RealtimeConstants {
  RealtimeConstants._();

  /// Agora App ID - safe to ship in the client; unlike the App Certificate
  /// (which must never leave the server), the App ID is a public project
  /// identifier. The backend's `call-token` response should still be
  /// preferred when it includes its own `agora_app_id` (keeps the client
  /// working even if the project's App ID ever changes server-side); this
  /// is only the fallback for when that field is absent.
  static const String agoraAppId = "e1e2bb42c2ad4303962ca6522e10fa74";

  /// Pusher app key and cluster. These are the public identifiers Pusher's
  /// client SDKs are designed to ship with - unlike `PUSHER_APP_ID` and
  /// `PUSHER_APP_SECRET` (from the Laravel app's `broadcasting.php` /
  /// `.env`), which must NEVER appear here or anywhere else in this client:
  /// the secret is what signs private-channel auth server-side, and leaking
  /// it would let anyone impersonate any user's channel subscriptions.
  static const String pusherAppKey = "e056f1cdf080d398bbf5";
  static const String pusherCluster = "eu";

  static bool get isPusherConfigured =>
      pusherAppKey.isNotEmpty && pusherCluster.isNotEmpty;

  static bool get isAgoraConfigured => agoraAppId.isNotEmpty;
}
