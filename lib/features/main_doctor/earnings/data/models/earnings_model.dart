import 'package:hospedale_provider_app/core/utils/json_extract.dart';

double _asDouble(dynamic v) => (v as num?)?.toDouble() ?? 0;
String _asString(dynamic v) => v?.toString() ?? '';

class DayEarning {
  const DayEarning({required this.label, required this.amount});

  factory DayEarning.fromJson(Map<String, dynamic> json) => DayEarning(
    label: _asString(json['label'] ?? json['day']),
    amount: _asDouble(json['amount']),
  );
  final String label;
  final double amount;
}

class PayoutMethod {
  const PayoutMethod({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.isBank,
  });

  factory PayoutMethod.fromJson(Map<String, dynamic> json) => PayoutMethod(
    id: _asString(json['id']),
    name: _asString(json['name'] ?? json['bank_name'] ?? json['provider']),
    subtitle: _asString(json['subtitle'] ?? json['details']),
    isBank: (json['is_bank'] ?? json['type'] == 'bank') == true,
  );
  final String id;
  final String name;
  final String subtitle;
  final bool isBank;
}

class RecentPayout {
  const RecentPayout({
    required this.id,
    required this.amount,
    required this.date,
    required this.status,
  });

  factory RecentPayout.fromJson(Map<String, dynamic> json) => RecentPayout(
    id: _asString(json['id']),
    amount: _asDouble(json['amount']),
    date: _asString(json['date'] ?? json['created_at']),
    status: _asString(json['status']),
  );
  final String id;
  final double amount;
  final String date;
  final String status;
}

class RecentVisitEarning {
  const RecentVisitEarning({
    required this.patientName,
    required this.visitType,
    required this.date,
    required this.amount,
  });

  factory RecentVisitEarning.fromJson(Map<String, dynamic> json) =>
      RecentVisitEarning(
        patientName: _asString(json['patient_name'] ?? json['patient']),
        visitType: _asString(json['visit_type'] ?? json['type']),
        date: _asString(json['date'] ?? json['visit_date']),
        amount: _asDouble(json['amount']),
      );
  final String patientName;
  final String visitType;
  final String date;
  final double amount;
}

class EarningsSummary {
  const EarningsSummary({
    required this.availableForPayout,
    required this.totalEarningsMtd,
    required this.mtdChangePercent,
    required this.pendingPayout,
    required this.currency,
    required this.weeklyPerformance,
    required this.payoutMethods,
    required this.recentPayouts,
    required this.recentVisits,
  });

  factory EarningsSummary.fromJson(Map<String, dynamic> json) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return EarningsSummary(
      availableForPayout: _asDouble(
        data['available_for_payout'] ?? data['available_balance'],
      ),
      totalEarningsMtd: _asDouble(
        data['total_mtd'] ??
            data['total_earnings_mtd'] ??
            data['total_earnings'] ??
            data['month_earnings'],
      ),
      mtdChangePercent: _asDouble(
        data['mtd_growth_percentage'] ??
            data['growth_percentage'] ??
            data['mtd_change_percent'] ??
            data['change_percent'],
      ),
      pendingPayout: _asDouble(data['pending_payout']),
      currency: data['currency']?.toString().isNotEmpty ?? false
          ? data['currency'].toString()
          : r'$',
      // The backend doesn't return a day-by-day breakdown yet (only rolled
      // up totals) - this stays empty until it does, rather than fabricating
      // a fake chart.
      weeklyPerformance:
          extractJsonList(
            data,
            keys: const ['weekly_performance', 'weekly_chart'],
          )?.map(DayEarning.fromJson).toList() ??
          const [],
      payoutMethods:
          extractJsonList(
            data,
            keys: const ['payout_methods'],
          )?.map(PayoutMethod.fromJson).toList() ??
          const [],
      recentPayouts:
          extractJsonList(
            data,
            keys: const ['recent_payouts'],
          )?.map(RecentPayout.fromJson).toList() ??
          const [],
      recentVisits:
          extractJsonList(
            data,
            keys: const ['recent_visits', 'payments'],
          )?.map(RecentVisitEarning.fromJson).toList() ??
          const [],
    );
  }
  final double availableForPayout;
  final double totalEarningsMtd;
  final double mtdChangePercent;
  final double pendingPayout;
  final String currency;
  final List<DayEarning> weeklyPerformance;
  final List<PayoutMethod> payoutMethods;
  final List<RecentPayout> recentPayouts;
  final List<RecentVisitEarning> recentVisits;
}

class PayoutRequestResult {
  const PayoutRequestResult({
    required this.amount,
    required this.destinationLabel,
    required this.estimatedArrival,
  });

  factory PayoutRequestResult.fromJson(
    Map<String, dynamic> json, {
    required double fallbackAmount,
    required String fallbackDestinationLabel,
  }) {
    final data = (json['data'] as Map<String, dynamic>?) ?? json;
    return PayoutRequestResult(
      amount: data['amount'] != null
          ? _asDouble(data['amount'])
          : fallbackAmount,
      destinationLabel:
          _asString(
            data['destination_label'] ?? data['destination'],
          ).isEmpty
          ? fallbackDestinationLabel
          : _asString(data['destination_label'] ?? data['destination']),
      estimatedArrival: _asString(
        data['estimated_arrival'] ?? data['eta'] ?? '2-3 business days',
      ),
    );
  }
  final double amount;
  final String destinationLabel;
  final String estimatedArrival;
}
