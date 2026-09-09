import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/bus_trip.dart' show BusTrip, TripStatus, RouteType;
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/time_utils.dart';

class BusTripCard extends StatelessWidget {
  final BusTrip trip;
  final DateTime now;

  const BusTripCard({super.key, required this.trip, required this.now});

  Color _statusColor(TripStatus s) {
    switch (s) {
      case TripStatus.current:
        return AppTheme.statusCurrent;
      case TripStatus.upcoming:
        return AppTheme.statusUpcoming;
      case TripStatus.later:
        return AppTheme.statusLater;
      case TripStatus.departed:
        return AppTheme.statusDeparted;
    }
  }

  String _statusLabel(TripStatus s) {
    switch (s) {
      case TripStatus.current:
        return 'ON ROUTE';
      case TripStatus.upcoming:
        return 'SOON';
      case TripStatus.later:
        return 'LATER';
      case TripStatus.departed:
        return 'DEPARTED';
    }
  }

  IconData _routeIcon(RouteType r) {
    switch (r) {
      case RouteType.nelspruitToMatsulu:
      case RouteType.matsuluToNelspruit:
        return Icons.directions_bus_rounded;
      case RouteType.matsuluToMalelane:
      case RouteType.malelaneToMatsulu:
      case RouteType.nelspruitToMalelane:
        return Icons.route_rounded;
      case RouteType.matsuluToBarberton:
        return Icons.forest_rounded;
      case RouteType.umpToMatsulu:
        return Icons.forest_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final status = trip.getStatus(now);
    final statusColor = _statusColor(status);
    final isDeparted = status == TripStatus.departed;

    return Opacity(
      opacity: isDeparted ? 0.45 : 1.0,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: AppTheme.surfaceCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: statusColor.withOpacity(isDeparted ? 0.15 : 0.35),
            width: 1.5,
          ),
          boxShadow: isDeparted
              ? []
              : [
                  BoxShadow(
                    color: statusColor.withOpacity(0.12),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: statusColor.withOpacity(0.5),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: statusColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _statusLabel(status),
                          style: GoogleFonts.spaceMono(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: statusColor,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  if (trip.tripCost > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.surfaceCardLight,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'R${trip.tripCost.toStringAsFixed(0)}',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),
                ],
              ),

              const SizedBox(height: 14),

              // Route row
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    _routeIcon(trip.route),
                    color: statusColor.withOpacity(0.7),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      trip.routeLabel,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.textPrimary,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Time row
              Row(
                children: [
                  _TimeBlock(
                    label: 'AVAILABLE FROM',
                    time: trip.formattedDeparture,
                    color: statusColor,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Column(
                      children: [
                        Text(
                          TimeUtils.formatDuration(trip.duration),
                          style: GoogleFonts.spaceMono(
                            fontSize: 10,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Row(
                          children: List.generate(
                            5,
                            (i) => Container(
                              width: 8,
                              height: 1.5,
                              margin: const EdgeInsets.symmetric(horizontal: 1),
                              color: i == 4
                                  ? statusColor
                                  : AppTheme.textSecondary.withOpacity(0.4),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _TimeBlock(
                    label: 'DEPARTS',
                    time: trip.formattedArrival,
                    color: AppTheme.textSecondary,
                  ),
                  const Spacer(),
                  if (!isDeparted)
                    Text(
                      TimeUtils.formatCountdown(trip.departureTime, now),
                      style: GoogleFonts.spaceMono(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: statusColor,
                      ),
                    ),
                ],
              ),

              // Note
              if (trip.note != null) ...[
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceCardLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 13,
                        color: AppTheme.textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          trip.note!,
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 11,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TimeBlock extends StatelessWidget {
  final String label;
  final String time;
  final Color color;

  const _TimeBlock({
    required this.label,
    required this.time,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.spaceMono(
            fontSize: 9,
            color: AppTheme.textSecondary,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          time,
          style: GoogleFonts.spaceMono(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}
