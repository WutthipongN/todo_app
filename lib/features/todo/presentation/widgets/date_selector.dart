import 'package:flutter/material.dart';
import 'package:todo_app/core/theme/app_theme.dart';
import 'package:todo_app/util/date_utils.dart';

class DateSelector extends StatelessWidget {
  final DateTime selectedDate;
  final List<DateTime> availableDates;
  final ValueChanged<DateTime> onDateSelected;

  const DateSelector({
    super.key,
    required this.selectedDate,
    required this.availableDates,
    required this.onDateSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: availableDates.length,
        itemBuilder: (context, index) {
          final date = availableDates[index];
          final isSelected = TodoDateUtils.isSameDay(date, selectedDate);
          return _buildDateItem(context, date, isSelected);
        },
      ),
    );
  }

  Widget _buildDateItem(BuildContext context, DateTime date, bool isSelected) {
    final isFuture = TodoDateUtils.isFutureDate(date);
    final dayLabel = TodoDateUtils.getDayLabel(date);

    // Use different color for future dates
    final baseColor = isFuture ? Colors.orange : AppTheme.primaryColor;

    return GestureDetector(
      onTap: () => onDateSelected(date),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 70,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: isSelected ? baseColor : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? baseColor : (isFuture ? Colors.orange.shade200 : Colors.grey.shade300),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: baseColor.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              dayLabel,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white70 : (isFuture ? Colors.orange : AppTheme.textSecondary),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              date.day.toString(),
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : (isFuture ? Colors.orange.shade700 : AppTheme.textPrimary),
              ),
            ),
            Text(
              TodoDateUtils.getMonthName(date.month),
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white70 : (isFuture ? Colors.orange : AppTheme.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
