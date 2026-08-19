import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/core/dependency_injection/injector.dart';
import 'package:hospedale_provider_app/features/chat/data/models/chat_model.dart';
import 'package:hospedale_provider_app/features/chat/logic/add_chat_cubit.dart';
import 'package:hospedale_provider_app/features/chat/logic/add_chat_state.dart';
import 'package:hospedale_provider_app/features/chat/logic/chat_cubit.dart';

// Notification to tell the NavBar to switch the active tab index
class ChangeTabNotification extends Notification {
  const ChangeTabNotification(this.index);
  final int index;
}

class AddChatView extends StatelessWidget {
  const AddChatView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<AddChatCubit>()..fetchMyDoctors(),
      child: const _AddChatViewBody(),
    );
  }
}

class _AddChatViewBody extends StatefulWidget {
  const _AddChatViewBody();

  @override
  State<_AddChatViewBody> createState() => _AddChatViewBodyState();
}

class _AddChatViewBodyState extends State<_AddChatViewBody>
    with SingleTickerProviderStateMixin {
  // 0 = Doctor, 1 = Support
  int _chatMode = 0;
  MyDoctorModel? _selectedDoctor;
  final TextEditingController _messageController = TextEditingController();
  late AnimationController _animController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeInOut,
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _switchMode(int mode) {
    if (_chatMode == mode) return;
    _animController.reverse().then((_) {
      setState(() {
        _chatMode = mode;
        _selectedDoctor = null;
      });
      _animController.forward();
    });
  }

  void _send(BuildContext context) {
    final msg = _messageController.text.trim();
    if (msg.isEmpty) {
      AppHelper.showToast(context.tr.please_enter_message, isError: true);
      return;
    }
    if (_chatMode == 0) {
      final doctorsList = context.read<AddChatCubit>().state.maybeWhen(
        fetchDoctorsSuccess: (list) => list,
        orElse: () => <MyDoctorModel>[],
      );
      final activeDoctor = _selectedDoctor != null
          ? doctorsList.firstWhere(
              (d) => d.id == _selectedDoctor!.id,
              orElse: () => _selectedDoctor!,
            )
          : null;

      if (activeDoctor == null || !doctorsList.contains(activeDoctor)) {
        AppHelper.showToast(context.tr.please_select_doctor, isError: true);
        return;
      }
      context.read<AddChatCubit>().startChatWithDoctor(
        doctorId: activeDoctor.id!,
        message: msg,
      );
    } else {
      context.read<AddChatCubit>().startChatWithSupport(message: msg);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddChatCubit, AddChatState>(
      listener: (context, state) {
        state.maybeWhen(
          startChatSuccess: (data) {
            _messageController.clear();
            // Refresh the chat list
            try {
              context.read<ChatCubit>().getChats();
            } catch (_) {}

            // Build a ChatModel-compatible object to open ChatView
            final chatModel = ChatModel(
              id: data.conversationId,
              otherUser: data.otherUser,
              lastMessage: null,
              unreadCount: 0,
            );
            // Navigate to the conversation detail
            Navigator.pushNamed(
              context,
              chatPageRoute,
              arguments: chatModel,
            ).then((_) {
              // After returning from chat, refresh list and jump to it
              if (context.mounted) {
                try {
                  context.read<ChatCubit>().getChats();
                } catch (_) {}
                // Switch NavBar to Chat tab (index 3)
                const ChangeTabNotification(3).dispatch(context);
              }
            });
          },
          startChatError: (msg) {
            AppHelper.showToast(msg, isError: true);
          },
          fetchDoctorsError: (msg) {
            AppHelper.showToast(msg, isError: true);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          startChatLoading: () => true,
          orElse: () => false,
        );

        final doctors = state.maybeWhen(
          fetchDoctorsSuccess: (list) => list,
          orElse: () => <MyDoctorModel>[],
        );

        final isDoctorsLoading = state.maybeWhen(
          fetchDoctorsLoading: () => true,
          orElse: () => false,
        );

        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Scaffold(
            backgroundColor: context.customColors.scaffoldBackground,
            body: CustomScrollView(
              slivers: [
                _buildSliverAppBar(context),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 120.h),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildModeSelector(),
                          hGap24,
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: _chatMode == 0
                                ? _buildDoctorSection(
                                    context,
                                    doctors,
                                    isDoctorsLoading,
                                  )
                                : _buildSupportSection(),
                          ),
                          hGap24,
                          _buildMessageField(),
                          hGap32,
                          _buildSendButton(context, isLoading),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 140.h,
      pinned: true,
      backgroundColor: context.customColors.brandPrimary,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                context.customColors.brandPrimary,
                context.customColors.brandPrimary.withValues(alpha: 0.75),
              ],
            ),
          ),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10.r),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: Icon(
                          Icons.add_comment_rounded,
                          color: Colors.white,
                          size: 22.sp,
                        ),
                      ),
                      wGap12,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.tr.add_chat_title,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w800,
                              fontFamily: 'Inter',
                            ),
                          ),
                          Text(
                            context.tr.add_chat_subtitle,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.75),
                              fontSize: 11.sp,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModeSelector() {
    return Container(
      padding: EdgeInsets.all(4.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildModeTab(
            index: 0,
            icon: Icons.medical_services_rounded,
            label: context.tr.chat_with_doctor,
          ),
          _buildModeTab(
            index: 1,
            icon: Icons.support_agent_rounded,
            label: context.tr.chat_with_support,
          ),
        ],
      ),
    );
  }

  Widget _buildModeTab({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isActive = _chatMode == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => _switchMode(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          padding: EdgeInsets.symmetric(vertical: 14.h),
          decoration: BoxDecoration(
            gradient: isActive
                ? LinearGradient(
                    colors: [
                      context.customColors.brandPrimary,
                      context.customColors.brandPrimary.withValues(alpha: 0.8),
                    ],
                  )
                : null,
            borderRadius: BorderRadius.circular(13.r),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: context.customColors.brandPrimary.withValues(
                        alpha: 0.3,
                      ),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18.sp,
                color: isActive ? Colors.white : context.customColors.textMuted,
              ),
              wGap8,
              Text(
                label,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: isActive
                      ? Colors.white
                      : context.customColors.textMuted,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorSection(
    BuildContext context,
    List<MyDoctorModel> doctors,
    bool isLoading,
  ) {
    final resolvedDoctor = _selectedDoctor != null
        ? doctors.firstWhere(
            (d) => d.id == _selectedDoctor!.id,
            orElse: () => _selectedDoctor!,
          )
        : null;

    return Column(
      key: const ValueKey('doctor'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(
          icon: Icons.person_search_rounded,
          title: context.tr.select_doctor_title,
          subtitle: context.tr.select_doctor_subtitle,
        ),
        hGap12,
        if (isLoading)
          Container(
            height: 56.h,
            decoration: BoxDecoration(
              color: context.customColors.surface,
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Center(
              child: SizedBox(
                height: 20.h,
                width: 20.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: context.customColors.brandPrimary,
                ),
              ),
            ),
          )
        else if (doctors.isEmpty)
          _buildEmptyDoctors(context)
        else
          _buildDoctorDropdown(doctors, resolvedDoctor),
        if (resolvedDoctor != null) ...[
          hGap12,
          _buildDoctorCard(resolvedDoctor),
        ],
      ],
    );
  }

  Widget _buildDoctorDropdown(
    List<MyDoctorModel> doctors,
    MyDoctorModel? resolvedDoctor,
  ) {
    final dropdownValue =
        resolvedDoctor != null && doctors.contains(resolvedDoctor)
        ? resolvedDoctor
        : null;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(
          color: dropdownValue != null
              ? context.customColors.brandPrimary.withValues(alpha: 0.3)
              : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<MyDoctorModel>(
          value: dropdownValue,
          isExpanded: true,
          hint: Row(
            children: [
              Icon(
                Icons.person_outline_rounded,
                color: context.customColors.textMuted,
                size: 18.sp,
              ),
              wGap8,
              Text(
                context.tr.choose_doctor_hint,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: context.customColors.textMuted,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: context.customColors.textPrimary,
            size: 22.sp,
          ),
          dropdownColor: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          onChanged: (doctor) {
            setState(() => _selectedDoctor = doctor);
          },
          items: doctors.map<DropdownMenuItem<MyDoctorModel>>((doc) {
            return DropdownMenuItem<MyDoctorModel>(
              value: doc,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16.r,
                    backgroundColor: context.customColors.brandPrimary
                        .withValues(
                          alpha: 0.1,
                        ),
                    backgroundImage: doc.avatar != null
                        ? NetworkImage(doc.avatar!)
                        : null,
                    child: doc.avatar == null
                        ? Text(
                            (doc.name ?? 'D')[0].toUpperCase(),
                            style: TextStyle(
                              color: context.customColors.textPrimary,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          )
                        : null,
                  ),
                  wGap10,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          doc.name ?? context.tr.unknown_doctor,
                          style: TextStyle(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700,
                            color: context.customColors.textPrimary,
                            fontFamily: 'Inter',
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (doc.specialization != null)
                          Text(
                            doc.specialization!,
                            style: TextStyle(
                              fontSize: 10.sp,
                              color: context.customColors.textMuted,
                              fontFamily: 'Inter',
                            ),
                          ),
                      ],
                    ),
                  ),
                  _buildAvailabilityDot(doc.availabilityStatus),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildDoctorCard(MyDoctorModel doctor) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutBack,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            context.customColors.brandPrimary.withValues(alpha: 0.06),
            context.customColors.brandPrimary.withValues(alpha: 0.02),
          ],
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: context.customColors.brandPrimary.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 52.w,
            height: 52.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [
                  context.customColors.brandPrimary,
                  context.customColors.brandPrimary.withValues(alpha: 0.7),
                ],
              ),
            ),
            child: Center(
              child: Text(
                (doctor.name ?? 'D')[0].toUpperCase(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Inter',
                ),
              ),
            ),
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  doctor.name ?? '',
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                hGap4,
                Text(
                  doctor.specialization ?? context.tr.general_practitioner,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: context.customColors.textSecondary,
                    fontFamily: 'Inter',
                  ),
                ),
                hGap5,
                Row(
                  children: [
                    _buildAvailabilityDot(doctor.availabilityStatus),
                    wGap4,
                    Text(
                      _availabilityLabel(doctor.availabilityStatus),
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: _availabilityColor(doctor.availabilityStatus),
                        fontFamily: 'Inter',
                      ),
                    ),
                    wGap12,
                    Icon(
                      Icons.star_rounded,
                      size: 14.sp,
                      color: context.customColors.warning,
                    ),
                    wGap2,
                    Text(
                      doctor.rating ?? '—',
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        color: context.customColors.textSecondary,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.check_circle_rounded,
            color: context.customColors.textPrimary,
            size: 22.sp,
          ),
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return Column(
      key: const ValueKey('support'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(
          icon: Icons.support_agent_rounded,
          title: context.tr.support_team_title,
          subtitle: context.tr.support_team_subtitle,
        ),
        hGap12,
        Container(
          padding: EdgeInsets.all(20.r),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                context.customColors.accentBlue.withValues(alpha: 0.08),
                context.customColors.purple.withValues(alpha: 0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: context.customColors.accentBlue.withValues(alpha: 0.2),
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      context.customColors.accentBlue,
                      context.customColors.purple,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: context.customColors.accentBlue.withValues(
                        alpha: 0.35,
                      ),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.headset_mic_rounded,
                  color: Colors.white,
                  size: 28.sp,
                ),
              ),
              wGap16,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.tr.hospedale_support,
                      style: TextStyle(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800,
                        color: context.customColors.textPrimary,
                        fontFamily: 'Inter',
                      ),
                    ),
                    hGap4,
                    Text(
                      context.tr.support_description,
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: context.customColors.textSecondary,
                        height: 1.4,
                        fontFamily: 'Inter',
                      ),
                    ),
                    hGap8,
                    Row(
                      children: [
                        Container(
                          width: 8.w,
                          height: 8.w,
                          decoration: BoxDecoration(
                            color: context.customColors.success,
                            shape: BoxShape.circle,
                          ),
                        ),
                        wGap10,
                        Text(
                          context.tr.online_now,
                          style: TextStyle(
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                            color: context.customColors.success,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyDoctors(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 28.h, horizontal: 20.w),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Center(
        child: Column(
          children: [
            Icon(
              Icons.person_off_outlined,
              size: 38.sp,
              color: context.customColors.hintDisabled,
            ),
            hGap10,
            Text(
              context.tr.no_doctors_found,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: context.customColors.textMuted,
                fontFamily: 'Inter',
              ),
            ),
            hGap4,
            Text(
              context.tr.no_doctors_description,
              style: TextStyle(
                fontSize: 12.sp,
                color: context.customColors.hintDisabled,
                fontFamily: 'Inter',
              ),
              textAlign: TextAlign.center,
            ),
            hGap15,
            TextButton.icon(
              onPressed: () {
                context.read<AddChatCubit>().fetchMyDoctors();
              },
              icon: Icon(Icons.refresh_rounded, size: 16.sp),
              label: Text(
                context.tr.retry,
                style: TextStyle(fontSize: 13.sp),
              ),
              style: TextButton.styleFrom(
                foregroundColor: context.customColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionLabel({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.r),
          decoration: BoxDecoration(
            color: context.customColors.brandPrimary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(
            icon,
            color: context.customColors.textPrimary,
            size: 18.sp,
          ),
        ),
        wGap10,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11.sp,
                color: context.customColors.textMuted,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMessageField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionLabel(
          icon: Icons.edit_note_rounded,
          title: context.tr.message_label,
          subtitle: context.tr.message_write_subtitle,
        ),
        hGap12,
        Container(
          decoration: BoxDecoration(
            color: context.customColors.surface,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: _messageController,
            maxLines: 5,
            minLines: 4,
            style: TextStyle(
              fontSize: 14.sp,
              color: context.customColors.textPrimary,
              fontFamily: 'Inter',
              height: 1.5,
            ),
            decoration: InputDecoration(
              hintText: _chatMode == 0
                  ? context.tr.message_hint_doctor
                  : context.tr.message_hint_support,
              hintStyle: TextStyle(
                fontSize: 13.sp,
                color: context.customColors.hintDisabled,
                fontFamily: 'Inter',
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 18.w,
                vertical: 16.h,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.r),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20.r),
                borderSide: BorderSide(
                  color: context.customColors.brandPrimary.withValues(
                    alpha: 0.4,
                  ),
                  width: 1.5,
                ),
              ),
              fillColor: context.customColors.surface,
              filled: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSendButton(BuildContext context, bool isLoading) {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: isLoading ? null : () => _send(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: context.customColors.brandPrimary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: context.customColors.brandPrimary.withValues(
            alpha: 0.5,
          ),
          elevation: 4,
          shadowColor: context.customColors.brandPrimary.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18.r),
          ),
        ),
        child: isLoading
            ? SizedBox(
                height: 22.h,
                width: 22.h,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.send_rounded, size: 18.sp),
                  wGap10,
                  Text(
                    _chatMode == 0
                        ? context.tr.start_chat_doctor
                        : context.tr.contact_support,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  Widget _buildAvailabilityDot(String? status) {
    return Container(
      width: 8.w,
      height: 8.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _availabilityColor(status),
        boxShadow: [
          BoxShadow(
            color: _availabilityColor(status).withValues(alpha: 0.4),
            blurRadius: 4,
          ),
        ],
      ),
    );
  }

  Color _availabilityColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'available':
        return context.customColors.success;
      case 'busy':
        return context.customColors.warning;
      default:
        return context.customColors.hintDisabled;
    }
  }

  String _availabilityLabel(String? status) {
    switch (status?.toLowerCase()) {
      case 'available':
        return context.tr.availability_available;
      case 'busy':
        return context.tr.availability_busy;
      default:
        return context.tr.availability_offline;
    }
  }
}
