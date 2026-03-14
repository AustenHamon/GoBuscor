import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/theme/app_theme.dart';

class EmptyScheduleWidget extends StatelessWidget {
  final bool isWeekend;
  const EmptyScheduleWidget({super.key, required this.isWeekend});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isWeekend
                  ? Icons.weekend_rounded
                  : Icons.directions_bus_filled_rounded,
              size: 64,
              color: AppTheme.textSecondary.withOpacity(0.3),
            ),
            const SizedBox(height: 20),
            Text(
              isWeekend ? 'No Weekend Service' : 'No Buses Today',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              isWeekend
                  ? 'The Mon–Fri schedule is not active on weekends. Limited Malelane and Barberton routes may still operate.'
                  : 'There are no scheduled buses available for this route today.',
              textAlign: TextAlign.center,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 13,
                color: AppTheme.textSecondary.withOpacity(0.6),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}