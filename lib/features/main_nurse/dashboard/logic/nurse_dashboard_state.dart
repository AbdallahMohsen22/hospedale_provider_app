import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hospedale_provider_app/features/main_nurse/dashboard/data/models/nurse_dashboard_stats_model.dart';

part 'nurse_dashboard_state.freezed.dart';

@freezed
class NurseDashboardState with _$NurseDashboardState {
  const factory NurseDashboardState.initial() = _Initial;
  const factory NurseDashboardState.loading() = _Loading;
  const factory NurseDashboardState.success(NurseDashboardStatsData stats) =
      _Success;
  const factory NurseDashboardState.error(String message) = _Error;
}
