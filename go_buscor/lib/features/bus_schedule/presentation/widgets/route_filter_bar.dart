import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../data/models/bus_trip.dart' show RouteType;
import '../../../../core/theme/app_theme.dart';

class RouteFilterBar extends StatelessWidget {
  final RouteType? activeFilter;
  final ValueChanged<RouteType?> onFilterChanged;

  const RouteFilterBar({
    super.key,
    required this.activeFilter,
    required this.onFilterChanged,
  });

  static const _filters = [
    (null, 'All Routes', Icons.grid_view_rounded),
    (RouteType.nelspruitToMatsulu, 'NEL → MAT', Icons.arrow_forward_rounded),
    (RouteType.matsuluToNelspruit, 'MAT → NEL', Icons.arrow_back_rounded),
    (RouteType.matsuluToMalelane, 'MAT → MAL', Icons.south_east_rounded),
    (RouteType.malelaneToMatsulu, 'MAL → MAT', Icons.north_west_rounded),
    (RouteType.nelspruitToMalelane, 'NEL → MAL', Icons.arrow_forward_rounded),
    (RouteType.matsuluToBarberton, 'MAT → BAR', Icons.forest_rounded),
    (RouteType.umpToMatsulu, 'UMP → MAT', Icons.forest_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final (route, label, icon) = _filters[i];
          final isActive = activeFilter == route;
          return GestureDetector(
            onTap: () => onFilterChanged(route),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: isActive
                    ? AppTheme.primary
                    : AppTheme.surfaceCard,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isActive
                      ? AppTheme.primary
                      : AppTheme.surfaceCardLight,
                  width: 1.5,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    size: 13,
                    color: isActive ? Colors.black : AppTheme.textSecondary,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    label,
                    style: GoogleFonts.spaceMono(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: isActive ? Colors.black : AppTheme.textSecondary,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}