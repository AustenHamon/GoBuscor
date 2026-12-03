import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../bloc/bus_schedule_bloc.dart' show BusScheduleBloc;
import '../bloc/bus_schedule_event.dart' show RefreshSchedule, FilterByRoute;
import '../bloc/bus_schedule_state.dart'
    show
        BusScheduleState,
        BusScheduleInitial,
        BusScheduleLoading,
        BusScheduleLoaded,
        BusScheduleError;
import '../../data/models/bus_trip.dart' show BusTrip, TripStatus, RouteType;
import '../widgets/bus_trip_card.dart';
import '../widgets/live_clock_header.dart';
import '../widgets/route_filter_bar.dart';
import '../widgets/section_header.dart';
import '../widgets/empty_schedule_widget.dart';
import '../../../../core/theme/app_theme.dart';

class BusSchedulePage extends StatelessWidget {
  const BusSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BusScheduleBloc, BusScheduleState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppTheme.surface,
          appBar: AppBar(
            title: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Icon(Icons.directions_bus_rounded,
                      size: 17, color: Colors.black),
                ),
                const SizedBox(width: 10),
                const Text('GO BUSCOR',),
              ],
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.refresh_rounded),
                tooltip: 'Refresh',
                onPressed: () =>
                    context.read<BusScheduleBloc>().add(const RefreshSchedule()),
              ),
            ],
          ),
          body: _buildBody(context, state),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, BusScheduleState state) {
    if (state is BusScheduleLoading || state is BusScheduleInitial) {
      return const Center(
        child: CircularProgressIndicator(color: AppTheme.primary),
      );
    }

    if (state is BusScheduleError) {
      return Center(
        child: Text(
          state.message,
          style: const TextStyle(color: Colors.redAccent),
        ),
      );
    }

    if (state is BusScheduleLoaded) {
      return _ScheduleContent(state: state);
    }

    return const SizedBox();
  }
}

class _ScheduleContent extends StatelessWidget {
  final BusScheduleLoaded state;
  const _ScheduleContent({required this.state});

  @override
  Widget build(BuildContext context) {
    final now = state.lastUpdated;
    final isWeekend = now.weekday >= 6;

    final currentTrips = state.activeFilter == null
        ? state.currentTrips
        : state.currentTrips
            .where((t) => t.route == state.activeFilter)
            .toList();

    final upcomingTrips = state.activeFilter == null
        ? state.upcomingTrips
        : state.upcomingTrips
            .where((t) => t.route == state.activeFilter)
            .toList();

    final laterTrips = state.activeFilter == null
        ? state.laterTrips
        : state.laterTrips
            .where((t) => t.route == state.activeFilter)
            .toList();

    final departedTrips = state.allTrips
        .where((t) =>
            t.getStatus(now) == TripStatus.departed &&
            (state.activeFilter == null || t.route == state.activeFilter))
        .toList();

    final hasAnything = currentTrips.isNotEmpty ||
        upcomingTrips.isNotEmpty ||
        laterTrips.isNotEmpty;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Live clock
        SliverToBoxAdapter(
          child: LiveClockHeader(lastUpdated: now),
        ),

        // Route filter bar
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: RouteFilterBar(
              activeFilter: state.activeFilter,
              onFilterChanged: (route) => context
                  .read<BusScheduleBloc>()
                  .add(FilterByRoute(route)),
            ),
          ),
        ),

        // Weekend notice / empty
        if (!hasAnything)
          SliverFillRemaining(
            child: EmptyScheduleWidget(isWeekend: isWeekend),
          ),

        // Currently on route
        if (currentTrips.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'ON ROUTE NOW',
              count: currentTrips.length,
              color: AppTheme.statusCurrent,
              icon: Icons.radio_button_checked_rounded,
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => BusTripCard(trip: currentTrips[i], now: now),
              childCount: currentTrips.length,
            ),
          ),
        ],

        // Upcoming in next hour
        if (upcomingTrips.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'NEXT HOUR',
              count: upcomingTrips.length,
              color: AppTheme.statusUpcoming,
              icon: Icons.schedule_rounded,
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => BusTripCard(trip: upcomingTrips[i], now: now),
              childCount: upcomingTrips.length,
            ),
          ),
        ],

        // Later today
        if (laterTrips.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'LATER TODAY',
              count: laterTrips.length,
              color: AppTheme.statusLater,
              icon: Icons.more_time_rounded,
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => BusTripCard(trip: laterTrips[i], now: now),
              childCount: laterTrips.length,
            ),
          ),
        ],

        // Departed section (collapsed by default)
        if (departedTrips.isNotEmpty)
          SliverToBoxAdapter(
            child: _DepartedSection(trips: departedTrips, now: now),
          ),

        const SliverToBoxAdapter(child: SizedBox(height: 40)),
      ],
    );
  }
}

class _DepartedSection extends StatefulWidget {
  final List<BusTrip> trips;
  final DateTime now;
  const _DepartedSection({required this.trips, required this.now});

  @override
  State<_DepartedSection> createState() => _DepartedSectionState();
}

class _DepartedSectionState extends State<_DepartedSection> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Row(
              children: [
                Icon(Icons.history_rounded,
                    size: 16, color: AppTheme.statusDeparted),
                const SizedBox(width: 8),
                Text(
                  'DEPARTED',
                  style: GoogleFonts.spaceMono(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.statusDeparted,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppTheme.statusDeparted.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '${widget.trips.length}',
                    style: GoogleFonts.spaceMono(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.statusDeparted,
                    ),
                  ),
                ),
                const Spacer(),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: AppTheme.statusDeparted,
                ),
              ],
            ),
          ),
        ),
        if (_expanded)
          ...widget.trips.map((t) => BusTripCard(trip: t, now: widget.now)),
      ],
    );
  }
}