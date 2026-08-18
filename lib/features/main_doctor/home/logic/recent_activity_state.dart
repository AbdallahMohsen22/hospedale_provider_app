import 'package:hospedale_provider_app/features/main_doctor/home/data/models/recent_activity_model.dart';

class RecentActivityState {
  const RecentActivityState({this.isLoading = false, this.items = const []});

  final bool isLoading;
  final List<RecentActivityItem> items;

  RecentActivityState copyWith({bool? isLoading, List<RecentActivityItem>? items}) {
    return RecentActivityState(
      isLoading: isLoading ?? this.isLoading,
      items: items ?? this.items,
    );
  }
}
