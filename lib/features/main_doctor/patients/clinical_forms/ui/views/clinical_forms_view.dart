import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hospedale_provider_app/core/core.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/data/models/clinical_forms_response_model.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/logic/clinical_forms_cubit.dart';
import 'package:hospedale_provider_app/features/main_doctor/patients/clinical_forms/logic/clinical_forms_state.dart';
import 'package:intl/intl.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ClinicalFormsView extends StatefulWidget {
  const ClinicalFormsView({super.key});

  @override
  State<ClinicalFormsView> createState() => _ClinicalFormsViewState();
}

class _ClinicalFormsViewState extends State<ClinicalFormsView> {
  @override
  void initState() {
    super.initState();
    context.read<ClinicalFormsCubit>().loadClinicalFormsPage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: context.customColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.tr.clinical_forms,
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: context.customColors.textPrimary,
          ),
        ),
      ),
      body: BlocConsumer<ClinicalFormsCubit, ClinicalFormsState>(
        listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage ||
            previous.actionMessage != current.actionMessage,
        listener: (context, state) {
          if (state.errorMessage != null) {
            //AppHelper.showToast(state.errorMessage!, isError: true);
            context.read<ClinicalFormsCubit>().clearMessages();
          } else if (state.actionMessage != null) {
            AppHelper.showToast(state.actionMessage!);
            context.read<ClinicalFormsCubit>().clearMessages();
          }
        },
        builder: (context, state) {
          if (state.isInitialLoading) {
            return _buildInitialLoadingSkeleton(context);
          }

          return RefreshIndicator(
            color: context.customColors.brandPrimary,
            onRefresh: () =>
                context.read<ClinicalFormsCubit>().loadClinicalFormsPage(),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(16.r),
              children: [
                _HeroPanel(
                  templatesCount: state.forms.length,
                  submissionsCount: state.submissions.length,
                ),
                hGap20,
                _SectionHeader(
                  title: 'Completed Forms',
                  trailing: state.isLoadingSubmissions
                      ? SizedBox(
                          width: 18.r,
                          height: 18.r,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: context.customColors.brandPrimary,
                          ),
                        )
                      : null,
                ),
                hGap12,
                if (state.submissions.isEmpty)
                  _EmptyPanel(
                    icon: Icons.folder_open_outlined,
                    title: 'No submitted forms yet',
                    subtitle: 'Completed clinical forms will appear here.',
                  )
                else
                  ...state.submissions.map(_buildSubmissionCard),
                hGap24,
                _SectionHeader(
                  title: 'Form Templates',
                  trailing: state.isLoadingForms
                      ? SizedBox(
                          width: 18.r,
                          height: 18.r,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: context.customColors.brandPrimary,
                          ),
                        )
                      : null,
                ),
                hGap12,
                _buildTemplatesGrid(state.forms),
                hGap32,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInitialLoadingSkeleton(BuildContext context) {
    return AppSkeletonizer(
      enabled: true,
      child: ListView(
        padding: EdgeInsets.all(16.r),
        children: [
          const _HeroPanel(templatesCount: 0, submissionsCount: 0),
          hGap20,
          const _SectionHeader(title: 'Completed Forms'),
          hGap12,
          AppSkeletonCard(margin: EdgeInsets.only(bottom: 12.h)),
          AppSkeletonCard(margin: EdgeInsets.only(bottom: 12.h)),
          hGap24,
          const _SectionHeader(title: 'Form Templates'),
          hGap12,
          Row(
            children: [
              Expanded(
                child: Bone(
                  height: 140.h,
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
              wGap12,
              Expanded(
                child: Bone(
                  height: 140.h,
                  borderRadius: BorderRadius.circular(16.r),
                ),
              ),
            ],
          ),
          hGap32,
        ],
      ),
    );
  }

  Widget _buildTemplatesGrid(List<ClinicalFormModel> forms) {
    if (forms.isEmpty) {
      return _EmptyPanel(
        icon: Icons.description_outlined,
        title: 'No form templates found',
        subtitle: 'Pull to refresh and check again.',
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 650 ? 3 : 2;
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: forms.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 12.h,
            childAspectRatio: columns == 3 ? 1.55 : 1.02,
          ),
          itemBuilder: (context, index) {
            final form = forms[index];
            return _FormTemplateCard(
              form: form,
              onTap: () => _openForm(context, form),
            );
          },
        );
      },
    );
  }

  Widget _buildSubmissionCard(ClinicalFormSubmissionModel submission) {
    final locale = Localizations.localeOf(context).languageCode;
    final formName = submission.form?.localizedName(locale) ?? 'Clinical Form';
    final date = _formatDate(submission.createdAt);

    return InkWell(
      onTap: () => _openSubmission(context, submission),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.borderStrong),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            _IconBadge(
              icon: Icons.description_outlined,
              backgroundColor: context.customColors.accentBlueBg,
              color: context.customColors.accentBlue,
            ),
            wGap12,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formName,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w800,
                      color: context.customColors.textPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  hGap4,
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: context.customColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            _StatusPill(status: submission.status ?? 'submitted'),
            wGap8,
            Icon(Icons.chevron_right, color: context.customColors.textMuted),
          ],
        ),
      ),
    );
  }

  void _openForm(BuildContext context, ClinicalFormModel form) {
    final formId = form.id;
    if (formId == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<ClinicalFormsCubit>(),
          child: ClinicalFormDetailsView(formId: formId, fallbackForm: form),
        ),
      ),
    );
  }

  void _openSubmission(
    BuildContext context,
    ClinicalFormSubmissionModel submission,
  ) {
    final submissionId = submission.id;
    if (submissionId == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<ClinicalFormsCubit>(),
          child: ClinicalSubmissionDetailsView(
            submissionId: submissionId,
            fallbackSubmission: submission,
          ),
        ),
      ),
    );
  }

  String _formatDate(String? raw) {
    if (raw == null) return 'Recently submitted';
    try {
      final locale = Localizations.localeOf(context).languageCode;
      return DateFormat.yMMMd(locale).add_jm().format(DateTime.parse(raw));
    } catch (_) {
      return raw;
    }
  }
}

class ClinicalFormDetailsView extends StatefulWidget {
  const ClinicalFormDetailsView({
    required this.formId,
    this.fallbackForm,
    this.submissionId,
    this.initialAnswers = const {},
    super.key,
  });

  final int formId;
  final ClinicalFormModel? fallbackForm;
  final int? submissionId;
  final Map<String, dynamic> initialAnswers;

  @override
  State<ClinicalFormDetailsView> createState() =>
      _ClinicalFormDetailsViewState();
}

class _ClinicalFormDetailsViewState extends State<ClinicalFormDetailsView> {
  final _formKey = GlobalKey<FormState>();
  final Map<String, TextEditingController> _controllers = {};
  final Map<String, dynamic> _values = {};
  int? _configuredFormId;

  @override
  void initState() {
    super.initState();
    context.read<ClinicalFormsCubit>().getClinicalFormDetails(widget.formId);
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClinicalFormsCubit, ClinicalFormsState>(
      builder: (context, state) {
        final form = state.selectedForm?.id == widget.formId
            ? state.selectedForm
            : widget.fallbackForm;

        if (state.isLoadingFormDetails && (form?.fields?.isEmpty ?? true)) {
          return _LoadingScaffold(
            title: form?.name ?? context.tr.clinical_forms,
          );
        }

        if (form == null) {
          return _ErrorScaffold(
            title: context.tr.clinical_forms,
            message: state.errorMessage ?? 'Unable to load this form.',
            onRetry: () => context
                .read<ClinicalFormsCubit>()
                .getClinicalFormDetails(widget.formId),
          );
        }

        _configureForm(form);
        final locale = Localizations.localeOf(context).languageCode;
        final title = form.localizedName(locale);

        return Scaffold(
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
              title,
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          body: Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.all(16.r),
              children: [
                _FormIntroCard(form: form),
                hGap16,
                ...(form.fields ?? []).map(_buildField),
                hGap20,
                ElevatedButton(
                  onPressed: state.isSubmitting ? null : () => _submit(form),
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(double.infinity, 54.h),
                    backgroundColor: context.customColors.brandPrimary,
                    disabledBackgroundColor: context.customColors.textMuted,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: state.isSubmitting
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          widget.submissionId == null
                              ? context.tr.submit
                              : 'Update Submission',
                          style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                ),
                hGap24,
              ],
            ),
          ),
        );
      },
    );
  }

  void _configureForm(ClinicalFormModel form) {
    if (_configuredFormId == form.id) return;
    _configuredFormId = form.id;
    _values
      ..clear()
      ..addAll(widget.initialAnswers);

    for (final field in form.fields ?? <ClinicalFormFieldModel>[]) {
      final key = field.key;
      if (key == null) continue;
      if (_isTextField(field)) {
        _controllers[key] = TextEditingController(
          text: widget.initialAnswers[key]?.toString() ?? '',
        );
      } else {
        _values[key] = widget.initialAnswers[key];
      }
    }
  }

  Widget _buildField(ClinicalFormFieldModel field) {
    final key = field.key;
    if (key == null) return const SizedBox.shrink();

    final locale = Localizations.localeOf(context).languageCode;
    final label = field.localizedLabel(locale);
    final type = field.type?.toLowerCase() ?? 'text';

    if (type == 'select') {
      return _FieldShell(
        label: label,
        required: field.required,
        child: DropdownButtonFormField<String>(
          value: _values[key]?.toString().isNotEmpty ?? false
              ? _values[key].toString()
              : null,
          items: (field.options ?? [])
              .map(
                (option) => DropdownMenuItem(
                  value: option,
                  child: Text(option),
                ),
              )
              .toList(),
          onChanged: (value) => setState(() => _values[key] = value),
          validator: (value) =>
              field.required && (value == null || value.isEmpty)
              ? context.tr.field_is_required
              : null,
          decoration: _inputDecoration(context),
        ),
      );
    }

    if (type == 'checkbox' || type == 'boolean') {
      return Container(
        margin: EdgeInsets.only(bottom: 14.h),
        decoration: _fieldDecoration(context),
        child: CheckboxListTile(
          value: _values[key] == true,
          onChanged: (value) => setState(() => _values[key] = value ?? false),
          activeColor: context.customColors.brandPrimary,
          title: Text(
            label,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textPrimary,
            ),
          ),
          controlAffinity: ListTileControlAffinity.leading,
        ),
      );
    }

    if (type == 'date') {
      final controller = _controllers.putIfAbsent(
        key,
        () => TextEditingController(
          text: widget.initialAnswers[key]?.toString() ?? '',
        ),
      );
      return _FieldShell(
        label: label,
        required: field.required,
        child: TextFormField(
          controller: controller,
          readOnly: true,
          onTap: () => _pickDate(key, controller),
          validator: (value) =>
              field.required && (value?.trim().isEmpty ?? true)
              ? context.tr.field_is_required
              : null,
          decoration: _inputDecoration(
            context,
            suffixIcon: const Icon(Icons.calendar_month_outlined),
          ),
        ),
      );
    }

    final controller = _controllers.putIfAbsent(
      key,
      () => TextEditingController(
        text: widget.initialAnswers[key]?.toString() ?? '',
      ),
    );
    final isLongText = type == 'textarea';
    final isNumber = type == 'number' || type == 'integer';

    return _FieldShell(
      label: label,
      required: field.required,
      child: TextFormField(
        controller: controller,
        minLines: isLongText ? 3 : 1,
        maxLines: isLongText ? 5 : 1,
        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        validator: (value) => field.required && (value?.trim().isEmpty ?? true)
            ? context.tr.field_is_required
            : null,
        decoration: _inputDecoration(context),
      ),
    );
  }

  Future<void> _pickDate(
    String key,
    TextEditingController controller,
  ) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1900),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
      initialDate: DateTime.tryParse(controller.text) ?? DateTime.now(),
    );
    if (picked == null) return;
    final value = DateFormat('yyyy-MM-dd').format(picked);
    controller.text = value;
    _values[key] = value;
  }

  Future<void> _submit(ClinicalFormModel form) async {
    if (!_formKey.currentState!.validate()) return;

    final answers = <String, dynamic>{};
    for (final field in form.fields ?? <ClinicalFormFieldModel>[]) {
      final key = field.key;
      if (key == null) continue;
      if (_controllers.containsKey(key)) {
        final value = _controllers[key]!.text.trim();
        if (value.isNotEmpty || field.required) answers[key] = value;
      } else if (_values.containsKey(key)) {
        answers[key] = _values[key];
      }
    }

    final cubit = context.read<ClinicalFormsCubit>();
    final succeeded = widget.submissionId == null
        ? await cubit.submitClinicalForm(
            formId: widget.formId,
            answers: answers,
          )
        : await cubit.updateSubmission(
            submissionId: widget.submissionId!,
            answers: answers,
          );

    if (!mounted) return;
    if (succeeded) Navigator.pop(context);
  }

  bool _isTextField(ClinicalFormFieldModel field) {
    final type = field.type?.toLowerCase() ?? 'text';
    return type == 'text' ||
        type == 'textarea' ||
        type == 'number' ||
        type == 'integer' ||
        type == 'date';
  }
}

class ClinicalSubmissionDetailsView extends StatefulWidget {
  const ClinicalSubmissionDetailsView({
    required this.submissionId,
    this.fallbackSubmission,
    super.key,
  });

  final int submissionId;
  final ClinicalFormSubmissionModel? fallbackSubmission;

  @override
  State<ClinicalSubmissionDetailsView> createState() =>
      _ClinicalSubmissionDetailsViewState();
}

class _ClinicalSubmissionDetailsViewState
    extends State<ClinicalSubmissionDetailsView> {
  @override
  void initState() {
    super.initState();
    context.read<ClinicalFormsCubit>().getSubmissionDetails(
      widget.submissionId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClinicalFormsCubit, ClinicalFormsState>(
      builder: (context, state) {
        final submission = state.selectedSubmission?.id == widget.submissionId
            ? state.selectedSubmission
            : widget.fallbackSubmission;

        if (state.isLoadingSubmissionDetails && submission == null) {
          return const _LoadingScaffold(title: 'Submission Details');
        }

        if (submission == null) {
          return _ErrorScaffold(
            title: 'Submission Details',
            message: state.errorMessage ?? 'Unable to load this submission.',
            onRetry: () => context
                .read<ClinicalFormsCubit>()
                .getSubmissionDetails(widget.submissionId),
          );
        }

        final locale = Localizations.localeOf(context).languageCode;
        final formName =
            submission.form?.localizedName(locale) ?? 'Clinical Form';

        return Scaffold(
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
              formName,
              style: TextStyle(
                fontSize: 17.sp,
                fontWeight: FontWeight.w800,
                color: context.customColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          body: ListView(
            padding: EdgeInsets.all(16.r),
            children: [
              _SubmissionSummaryCard(submission: submission),
              hGap16,
              _SectionHeader(title: 'Answers'),
              hGap12,
              if (submission.answers.isEmpty)
                _EmptyPanel(
                  icon: Icons.notes_outlined,
                  title: 'No answers found',
                  subtitle: 'This submission does not contain answer data.',
                )
              else
                ...submission.answers.entries.map(
                  (entry) => _AnswerRow(label: entry.key, value: entry.value),
                ),
              hGap20,
              if (submission.form?.id != null)
                OutlinedButton.icon(
                  onPressed: () => _editSubmission(submission),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('Edit Submission'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(double.infinity, 52.h),
                    foregroundColor: context.customColors.textPrimary,
                    side: BorderSide(color: context.customColors.textPrimary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                ),
              hGap12,
              OutlinedButton.icon(
                onPressed: state.isDeleting
                    ? null
                    : () => _confirmDelete(widget.submissionId),
                icon: const Icon(Icons.delete_outline),
                label: Text(context.tr.delete),
                style: OutlinedButton.styleFrom(
                  minimumSize: Size(double.infinity, 52.h),
                  foregroundColor: context.customColors.danger,
                  side: BorderSide(color: context.customColors.danger),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                ),
              ),
              hGap24,
            ],
          ),
        );
      },
    );
  }

  void _editSubmission(ClinicalFormSubmissionModel submission) {
    final formId = submission.form?.id;
    if (formId == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<ClinicalFormsCubit>(),
          child: ClinicalFormDetailsView(
            formId: formId,
            fallbackForm: submission.form,
            submissionId: submission.id,
            initialAnswers: submission.answers,
          ),
        ),
      ),
    );
  }

  void _confirmDelete(int submissionId) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.tr.delete),
        content: const Text('Delete this clinical form submission?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.tr.cancel),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(dialogContext);
              final deleted = await context
                  .read<ClinicalFormsCubit>()
                  .deleteSubmission(submissionId);
              if (!mounted) return;
              if (deleted) Navigator.pop(context);
            },
            child: Text(
              context.tr.delete,
              style: TextStyle(color: context.customColors.danger),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({
    required this.templatesCount,
    required this.submissionsCount,
  });

  final int templatesCount;
  final int submissionsCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(20.r),
        boxShadow: [
          BoxShadow(
            color: context.customColors.brandPrimary.withValues(alpha: 0.18),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(12.r),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16.r),
            ),
            child: Icon(
              Icons.assignment_turned_in_outlined,
              color: Colors.white,
              size: 28.sp,
            ),
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr.clinical_forms,
                  style: TextStyle(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                hGap5,
                Text(
                  '$templatesCount templates - $submissionsCount submitted',
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.white.withValues(alpha: 0.72),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w900,
              color: context.customColors.textSecondary,
              letterSpacing: 0.7,
            ),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _FormTemplateCard extends StatelessWidget {
  const _FormTemplateCard({required this.form, required this.onTap});

  final ClinicalFormModel form;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final title = form.localizedName(locale);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: context.customColors.surface,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: context.customColors.borderStrong),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _IconBadge(
              icon: _iconForForm(form),
              backgroundColor: _colorForForm(
                context,
                form,
              ).withValues(alpha: 0.12),
              color: _colorForForm(context, form),
            ),
            const Spacer(),
            Text(
              title,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w900,
                color: context.customColors.textPrimary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            hGap4,
            Text(
              form.description ?? form.category ?? '',
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.w600,
                color: context.customColors.textSecondary,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  IconData _iconForForm(ClinicalFormModel form) {
    final key = '${form.key ?? ''} ${form.category ?? ''}'.toLowerCase();
    if (key.contains('nursing')) return Icons.local_hospital_outlined;
    if (key.contains('rehabilitation')) return Icons.accessible_forward;
    if (key.contains('geriatric')) return Icons.psychology_outlined;
    if (key.contains('cardiac')) return Icons.favorite;
    if (key.contains('wound')) return Icons.healing_outlined;
    if (key.contains('fall')) return Icons.warning_amber_outlined;
    if (key.contains('paramedical')) return Icons.edit_note_outlined;
    return Icons.description_outlined;
  }

  Color _colorForForm(BuildContext context, ClinicalFormModel form) {
    final key = '${form.key ?? ''} ${form.category ?? ''}'.toLowerCase();
    if (key.contains('nursing')) return context.customColors.accentBlue;
    if (key.contains('rehabilitation')) return context.customColors.purple;
    if (key.contains('geriatric')) return context.customColors.purple;
    if (key.contains('cardiac')) return context.customColors.dangerStrong;
    if (key.contains('wound')) return context.customColors.accentBlue;
    if (key.contains('fall')) return context.customColors.warning;
    if (key.contains('paramedical')) return context.customColors.success;
    return context.customColors.brandPrimary;
  }
}

class _FormIntroCard extends StatelessWidget {
  const _FormIntroCard({required this.form});

  final ClinicalFormModel form;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: context.customColors.borderStrong),
      ),
      child: Row(
        children: [
          _IconBadge(
            icon: Icons.description_outlined,
            backgroundColor: context.customColors.accentBlueBg,
            color: context.customColors.accentBlue,
          ),
          wGap12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  form.localizedName(locale),
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w900,
                    color: context.customColors.textPrimary,
                  ),
                ),
                if (form.description?.isNotEmpty ?? false) ...[
                  hGap5,
                  Text(
                    form.description!,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: context.customColors.textSecondary,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SubmissionSummaryCard extends StatelessWidget {
  const _SubmissionSummaryCard({required this.submission});

  final ClinicalFormSubmissionModel submission;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).languageCode;
    final formName = submission.form?.localizedName(locale) ?? 'Clinical Form';
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        color: context.customColors.brandPrimary,
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.assignment_turned_in_outlined,
                color: Colors.white,
                size: 24.sp,
              ),
              wGap10,
              Expanded(
                child: Text(
                  formName,
                  style: TextStyle(
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          hGap12,
          _SummaryLine(label: 'Status', value: submission.status ?? '--'),
          _SummaryLine(
            label: 'Submitted',
            value: _formatDate(context, submission.createdAt),
          ),
          if (submission.reviewedAt != null)
            _SummaryLine(
              label: 'Reviewed',
              value: _formatDate(context, submission.reviewedAt),
            ),
        ],
      ),
    );
  }

  String _formatDate(BuildContext context, String? raw) {
    if (raw == null) return '--';
    try {
      final locale = Localizations.localeOf(context).languageCode;
      return DateFormat.yMMMd(locale).add_jm().format(DateTime.parse(raw));
    } catch (_) {
      return raw;
    }
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 7.h),
      child: Row(
        children: [
          SizedBox(
            width: 86.w,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: Colors.white.withValues(alpha: 0.62),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnswerRow extends StatelessWidget {
  const _AnswerRow({required this.label, required this.value});

  final String label;
  final dynamic value;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: context.customColors.borderStrong),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _humanize(label),
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textSecondary,
            ),
          ),
          hGap5,
          Text(
            '$value',
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w700,
              color: context.customColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  String _humanize(String value) {
    return value
        .replaceAll('_', ' ')
        .split(' ')
        .where((part) => part.isNotEmpty)
        .map((part) => part[0].toUpperCase() + part.substring(1))
        .join(' ');
  }
}

class _FieldShell extends StatelessWidget {
  const _FieldShell({
    required this.label,
    required this.required,
    required this.child,
  });

  final String label;
  final bool required;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 14.h),
      padding: EdgeInsets.all(14.r),
      decoration: _fieldDecoration(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: context.customColors.textPrimary,
                  ),
                ),
              ),
              if (required)
                Text(
                  ' *',
                  style: TextStyle(color: context.customColors.danger),
                ),
            ],
          ),
          hGap8,
          child,
        ],
      ),
    );
  }
}

class _EmptyPanel extends StatelessWidget {
  const _EmptyPanel({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(22.r),
      decoration: BoxDecoration(
        color: context.customColors.surface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.customColors.borderStrong),
      ),
      child: Column(
        children: [
          Icon(icon, size: 38.sp, color: context.customColors.textMuted),
          hGap10,
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: context.customColors.textPrimary,
            ),
          ),
          hGap4,
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.sp,
              color: context.customColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: context.customColors.successBg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          fontSize: 9.sp,
          fontWeight: FontWeight.w900,
          color: context.customColors.success,
        ),
      ),
    );
  }
}

class _IconBadge extends StatelessWidget {
  const _IconBadge({
    required this.icon,
    required this.backgroundColor,
    required this.color,
  });

  final IconData icon;
  final Color backgroundColor;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(9.r),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Icon(icon, color: color, size: 21.sp),
    );
  }
}

class _LoadingScaffold extends StatelessWidget {
  const _LoadingScaffold({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        title: Text(title),
      ),
      body: AppSkeletonizer(
        enabled: true,
        child: ListView(
          padding: EdgeInsets.all(16.r),
          children: [
            Container(
              padding: EdgeInsets.all(18.r),
              decoration: BoxDecoration(
                color: context.customColors.surface,
                borderRadius: BorderRadius.circular(18.r),
                border: Border.all(color: context.customColors.borderStrong),
              ),
              child: Row(
                children: [
                  Bone.circle(size: 40.r),
                  wGap12,
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Bone.text(width: 160, fontSize: 16),
                        Bone.text(width: 100),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            hGap16,
            for (var i = 0; i < 4; i++)
              Container(
                margin: EdgeInsets.only(bottom: 14.h),
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: context.customColors.surface,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: context.customColors.borderStrong,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Bone.text(width: 90),
                    SizedBox(height: 8),
                    Bone(width: double.infinity, height: 40),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ErrorScaffold extends StatelessWidget {
  const _ErrorScaffold({
    required this.title,
    required this.message,
    required this.onRetry,
  });

  final String title;
  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.customColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: context.customColors.surface,
        elevation: 0,
        title: Text(title),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24.r),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 48.sp,
                color: context.customColors.danger,
              ),
              hGap12,
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: context.customColors.textSecondary,
                ),
              ),
              hGap16,
              ElevatedButton(
                onPressed: onRetry,
                style: ElevatedButton.styleFrom(
                  backgroundColor: context.customColors.brandPrimary,
                ),
                child: Text(
                  context.tr.retry,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

InputDecoration _inputDecoration(BuildContext context, {Widget? suffixIcon}) {
  return InputDecoration(
    filled: true,
    fillColor: context.customColors.scaffoldBackground,
    suffixIcon: suffixIcon,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: context.customColors.borderStrong),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: context.customColors.borderStrong),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(
        color: context.customColors.textPrimary,
        width: 1.5,
      ),
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
  );
}

BoxDecoration _fieldDecoration(BuildContext context) {
  return BoxDecoration(
    color: context.customColors.surface,
    borderRadius: BorderRadius.circular(16.r),
    border: Border.all(color: context.customColors.borderStrong),
  );
}
