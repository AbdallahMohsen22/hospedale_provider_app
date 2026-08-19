import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/data/models/earnings_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/logic/earnings_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/logic/earnings_state.dart';
import 'package:hospedale_provider_app/features/main_doctor/earnings/ui/views/payout_status_view.dart';

class RequestPayoutView extends StatefulWidget {
  const RequestPayoutView({
    required this.availableBalance,
    required this.methods,
    super.key,
  });

  final double availableBalance;
  final List<PayoutMethod> methods;

  @override
  State<RequestPayoutView> createState() => _RequestPayoutViewState();
}

class _RequestPayoutViewState extends State<RequestPayoutView> {
  final _amountController = TextEditingController();
  String? _selectedMethodId;
  double _amount = 0;

  static const _feeRate = 0.015;

  @override
  void initState() {
    super.initState();
    _selectedMethodId = widget.methods.isNotEmpty
        ? widget.methods.first.id
        : null;
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  double get _fee => _amount * _feeRate;
  double get _net => (_amount - _fee).clamp(0, double.infinity);

  @override
  Widget build(BuildContext context) {
    return BlocListener<EarningsCubit, EarningsState>(
      listenWhen: (p, c) =>
          p.payoutResult != c.payoutResult && c.payoutResult != null,
      listener: (context, state) {
        if (state.payoutResult != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PayoutStatusView(result: state.payoutResult!),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: context.customColors.scaffoldBackground,
        appBar: AppBar(
          backgroundColor: context.customColors.surface,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: context.customColors.textPrimary,
            ),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            context.tr.request_payout,
            style: TextStyle(
              fontSize: 17.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
        ),
        body: ResponsiveScaffoldBody(
          child: ListView(
            padding: EdgeInsets.all(16.r),
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20.r),
                decoration: BoxDecoration(
                  color: context.customColors.brandPrimary,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr.available_balance_caps,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white.withValues(alpha: 0.6),
                        letterSpacing: 0.5,
                      ),
                    ),
                    hGap4,
                    Text(
                      '\$${widget.availableBalance.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 26.sp,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              hGap20,
              Text(
                context.tr.withdrawal_amount_caps,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textMuted,
                  letterSpacing: 0.5,
                ),
              ),
              hGap8,
              TextField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (v) =>
                    setState(() => _amount = double.tryParse(v) ?? 0),
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: context.customColors.textPrimary,
                ),
                decoration: InputDecoration(
                  prefixText: '\$ ',
                  hintText: '0.00',
                  filled: true,
                  fillColor: context.customColors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: BorderSide(
                      color: context.customColors.borderStrong,
                    ),
                  ),
                ),
              ),
              hGap20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    context.tr.select_payout_method_caps,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textMuted,
                      letterSpacing: 0.5,
                    ),
                  ),
                  Text(
                    context.tr.add_new_label,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                ],
              ),
              hGap12,
              ...widget.methods.map(_buildMethodTile),
              hGap20,
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: context.customColors.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: context.customColors.border),
                ),
                child: Column(
                  children: [
                    _summaryRow(context.tr.requested_amount, _amount),
                    hGap8,
                    _summaryRow(context.tr.processing_fee, _fee),
                    const Divider(height: 20),
                    _summaryRow(context.tr.net_amount, _net, bold: true),
                  ],
                ),
              ),
              hGap24,
              BlocBuilder<EarningsCubit, EarningsState>(
                builder: (context, state) {
                  final selectedMethod = widget.methods
                      .where((m) => m.id == _selectedMethodId)
                      .cast<PayoutMethod?>()
                      .firstWhere((_) => true, orElse: () => null);
                  final canSubmit =
                      _amount > 0 &&
                      _amount <= widget.availableBalance &&
                      selectedMethod != null;
                  return ElevatedButton(
                    onPressed: !canSubmit || state.isRequestingPayout
                        ? null
                        : () => context.read<EarningsCubit>().requestPayout(
                            amount: _amount,
                            methodId: selectedMethod.id,
                            destinationLabel:
                                '${selectedMethod.name} (${selectedMethod.subtitle})',
                          ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: context.customColors.brandPrimary,
                      disabledBackgroundColor:
                          context.customColors.hintDisabled,
                      foregroundColor: context.customColors.onBrandPrimary,
                      minimumSize: Size(double.infinity, 56.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      elevation: 0,
                    ),
                    child: state.isRequestingPayout
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2.5,
                            ),
                          )
                        : Text(
                            context.tr.confirm_request,
                            style: TextStyle(
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  );
                },
              ),
              hGap12,
              Text(
                context.tr.payout_processing_note,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: context.customColors.textMuted,
                ),
              ),
              hGap24,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMethodTile(PayoutMethod method) {
    final selected = method.id == _selectedMethodId;
    return GestureDetector(
      onTap: () => setState(() => _selectedMethodId = method.id),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: selected
                ? context.customColors.brandPrimary
                : context.customColors.borderStrong,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                color: context.customColors.surfaceMuted,
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                method.isBank ? Icons.account_balance : Icons.payments_outlined,
                color: context.customColors.textPrimary,
              ),
            ),
            wGap12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    method.name,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                  ),
                  Text(
                    method.subtitle,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected
                  ? context.customColors.brandPrimary
                  : context.customColors.hintDisabled,
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String label, double value, {bool bold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: bold ? 14.sp : 12.sp,
            fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
            color: bold
                ? context.customColors.textPrimary
                : context.customColors.textSecondary,
          ),
        ),
        Text(
          '\$${value.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: bold ? 16.sp : 13.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
