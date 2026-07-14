import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/data/models/feedback_response_model.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/feedback_cubit.dart';
import 'package:hospedale_provider_app/features/main_patient/settings/logic/feedback_state.dart';
import 'package:intl/intl.dart';

class FeedBackView extends StatefulWidget {
  const FeedBackView({super.key});

  @override
  State<FeedBackView> createState() => _FeedBackViewState();
}

class _FeedBackViewState extends State<FeedBackView> {
  @override
  void initState() {
    super.initState();
    context.read<FeedbackCubit>().getFeedbackList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      body: BlocConsumer<FeedbackCubit, FeedbackState>(
        listener: (context, state) {
          state.maybeWhen(
            submitFeedbackSuccess: (response) {
              AppHelper.showToast(
                response.message ?? context.tr.feedback_submitted,
              );
            },
            submitFeedbackError: (message) {
              AppHelper.showToast(message, isError: true);
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return state.maybeWhen(
            getFeedbackLoading: () =>
                const Center(child: CircularProgressIndicator()),
            getFeedbackError: (message) => Center(child: Text(message)),
            orElse: () {
              // We use a shared state, so we might need to handle the case where we are in a submit state but want to show the list.
              // However, getFeedbackSuccess is where we have the data.
              // In a more robust implementation, we'd store the list in the cubit or state properly.
              // For now, let's just trigger another fetch or assume we have it.

              // If we are in Success state, show the list.
              // If we just submitted successfully, the cubit calls getFeedbackList() which triggers getFeedbackLoading then getFeedbackSuccess.

              return BlocBuilder<FeedbackCubit, FeedbackState>(
                buildWhen: (previous, current) =>
                    current is GetFeedbackSuccess ||
                    current is GetFeedbackLoading ||
                    current is GetFeedbackError,
                builder: (context, listState) {
                  return listState.maybeWhen(
                    getFeedbackSuccess: _buildFeedbackList,
                    getFeedbackLoading: () =>
                        const Center(child: CircularProgressIndicator()),
                    getFeedbackError: (message) => Center(child: Text(message)),
                    orElse: () => Center(child: Text(context.tr.no_feedback_yet)),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddFeedbackDialog(context),
        backgroundColor: AppColors.primaryColor,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        context.tr.feedback_title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w800,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }

  Widget _buildFeedbackList(List<FeedbackModel> feedbacks) {
    if (feedbacks.isEmpty) {
      return Center(child: Text(context.tr.no_feedback_available));
    }

    return ListView.separated(
      padding: EdgeInsets.all(12.w),
      itemCount: feedbacks.length,
      separatorBuilder: (context, index) => hGap16,
      itemBuilder: (context, index) {
        final feedback = feedbacks[index];
        return _buildFeedbackCard(feedback);
      },
    );
  }

  Widget _buildFeedbackCard(FeedbackModel feedback) {
    final date = feedback.createdAt != null
        ? DateFormat('dd MMM yyyy').format(DateTime.parse(feedback.createdAt!))
        : "";

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RatingBarIndicator(
                rating: feedback.ratingInt.toDouble(),
                itemBuilder: (context, index) => const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
                itemSize: 18.sp,
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 10.sp,
                  color: const Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
          hGap12,
          Text(
            feedback.comment ?? "",
            style: TextStyle(
              fontSize: 12.sp,
              color: const Color(0xFF1E293B),
              height: 1.5,
            ),
          ),
          hGap8,
          Text(
            "${context.tr.by_label}: ${feedback.type?.toUpperCase() ?? "UNKNOWN"}",
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddFeedbackDialog(BuildContext context) {
    final commentController = TextEditingController();
    double rating = 5;

    final feedbackCubit = context.read<FeedbackCubit>();
    final userCubit = context.read<UserCubit>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20.w,
          right: 20.w,
          top: 20.h,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.tr.rate_experience,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.primaryColor,
              ),
            ),
            hGap16,
            Center(
              child: RatingBar.builder(
                initialRating: 5,
                minRating: 1,
                itemPadding: EdgeInsets.symmetric(horizontal: 4.0.w),
                itemBuilder: (context, _) => const Icon(
                  Icons.star,
                  color: Colors.amber,
                ),
                onRatingUpdate: (r) {
                  rating = r;
                },
              ),
            ),
            hGap24,
            Text(
              context.tr.your_comment,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryColor,
              ),
            ),
            hGap8,
            TextField(
              controller: commentController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: context.tr.tell_us_more,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                ),
                filled: true,
                fillColor: const Color(0xFFF8FAFC),
              ),
            ),
            hGap24,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final userState = userCubit.state;
                  final userRole = userState.maybeWhen(
                    loaded: (user) => user.role,
                    orElse: () => "patient",
                  );

                  final type = (userRole?.toLowerCase() == 'doctor')
                      ? 'doctor'
                      : 'patient';

                  feedbackCubit.submitFeedback(
                    type: type,
                    rating: rating.toInt(),
                    comment: commentController.text,
                  );
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
                child: Text(
                  context.tr.submit_feedback,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            hGap32,
          ],
        ),
      ),
    );
  }
}
