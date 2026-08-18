import 'package:hospedale_provider_app/features/main_doctor/patients/health_feed/data/models/health_feed_model.dart';

class HealthFeedState {
  const HealthFeedState({this.isLoading = false, this.events = const []});

  final bool isLoading;
  final List<HealthFeedEvent> events;

  HealthFeedState copyWith({bool? isLoading, List<HealthFeedEvent>? events}) {
    return HealthFeedState(
      isLoading: isLoading ?? this.isLoading,
      events: events ?? this.events,
    );
  }
}
