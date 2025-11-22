import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:jects/core/theme.dart';
import 'package:jects/core/utils.dart';
import 'package:jects/features/projects/logic/provider.dart';

class CustomDatePicker extends ConsumerStatefulWidget {
  const CustomDatePicker({
    super.key,
    required this.startOrEnd,
    this.validator,
    this.startDate,
  });
  final String startOrEnd;
  final String? Function(DateTime?)? validator;
  final DateTime? startDate;

  @override
  ConsumerState<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends ConsumerState<CustomDatePicker> {
  void _showDatePicker(FormFieldState<DateTime?> fieldState) {
    showDialog(
      context: context,
      builder: (context) => Consumer(
        builder: (context, ref, child) {
          final projectForm = ref.watch(projectFormProvider);
          final currentDate = widget.startOrEnd == 'start'
              ? projectForm.project.startDate
              : projectForm.project.endDate;
          return AlertDialog(
            content: SizedBox(
              width: 400,
              height: 300,
              child: CalendarDatePicker2(
                config: CalendarDatePicker2Config(
                  calendarType: CalendarDatePicker2Type.single,
                  disableVibration: true,
                  currentDate: DateTime.now(),
                  calendarViewMode: CalendarDatePicker2Mode.day,
                  useAbbrLabelForMonthModePicker: true,
                  centerAlignModePicker: true,
                  selectedDayTextStyle: TextStyle(color: AppColors.white),
                  selectedMonthTextStyle: TextStyle(color: AppColors.white),
                  selectedYearTextStyle: TextStyle(color: AppColors.white),
                ),
                value: currentDate != null ? [currentDate] : [],
                onValueChanged: (dates) {
                  if (dates.isNotEmpty) {
                    final selectedDate = dates.first;
                    // Update the FormField value
                    fieldState.didChange(selectedDate);
                    // Update the provider
                    if (widget.startOrEnd == 'start') {
                      ref
                          .read(projectFormProvider.notifier)
                          .updateProject(
                            projectForm.project.copyWith(
                              startDate: selectedDate,
                            ),
                          );
                    } else {
                      ref
                          .read(projectFormProvider.notifier)
                          .updateProject(
                            projectForm.project.copyWith(endDate: selectedDate),
                          );
                    }
                  }
                  // Unfocus to prevent focus returning to text fields
                  FocusScope.of(context).unfocus();
                  context.pop();
                },
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final projectForm = ref.watch(projectFormProvider);
    return FormField<DateTime?>(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      initialValue: widget.startOrEnd == 'start'
          ? projectForm.project.startDate
          : projectForm.project.endDate,
      validator:
          widget.validator ??
          (value) => value != null ? null : 'Date is required',
      // onSaved: (value) {
      //   if (value != null) {
      //     if (widget.startOrEnd == 'start') {
      //       ref
      //           .read(projectFormProvider.notifier)
      //           .updateProject(projectForm.project.copyWith(startDate: value));
      //     } else {
      //       ref
      //           .read(projectFormProvider.notifier)
      //           .updateProject(projectForm.project.copyWith(endDate: value));
      //     }
      //   }
      // },
      builder: (field) {
        final currentDate =
            field.value ??
            (widget.startOrEnd == 'start'
                ? projectForm.project.startDate
                : projectForm.project.endDate);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {
                _showDatePicker(field);
              },
              child: Container(
                width: 150,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: AppColors.offWhite,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    currentDate?.formatDate() ?? 'Select Date',
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            if (field.hasError) ...[
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  field.errorText ?? '',
                  style: TextStyle(color: AppColors.red, fontSize: 12),
                ),
              ),
            ] else ...[
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text('', style: TextStyle(fontSize: 12)),
              ),
            ],
          ],
        );
      },
    );
  }
}
