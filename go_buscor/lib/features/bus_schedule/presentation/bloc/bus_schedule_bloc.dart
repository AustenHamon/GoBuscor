import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/bus_trip.dart' show BusTrip, TripStatus, RouteType;
import '../../data/repositories/bus_schedule_repository.dart'
    show BusScheduleRepository;
import 'bus_schedule_event.dart'
    show BusScheduleEvent, LoadSchedule, RefreshSchedule, FilterByRoute, TickTime;
import 'bus_schedule_state.dart'
    show BusScheduleState, BusScheduleInitial, BusScheduleLoading, BusScheduleLoaded, BusScheduleError;

class BusScheduleBloc extends Bloc<BusScheduleEvent, BusScheduleState> {
  final BusScheduleRepository _repository;
  Timer? _ticker;

  BusScheduleBloc({BusScheduleRepository? repository})
      : _repository = repository ?? BusScheduleRepository(),
        super(BusScheduleInitial()) {
    on<LoadSchedule>(_onLoad);
    on<RefreshSchedule>(_onRefresh);
    on<FilterByRoute>(_onFilter);
    on<TickTime>(_onTick);
  }

  void _onLoad(LoadSchedule event, Emitter<BusScheduleState> emit) {
    emit(BusScheduleLoading());
    try {
      final now = DateTime.now();
      final loaded = _buildLoaded(now, null);
      emit(loaded);
      _startTicker();
    } catch (e) {
      emit(BusScheduleError('Failed to load schedule: $e'));
    }
  }

  void _onRefresh(RefreshSchedule event, Emitter<BusScheduleState> emit) {
    final now = DateTime.now();
    RouteType? currentFilter;
    if (state is BusScheduleLoaded) {
      currentFilter = (state as BusScheduleLoaded).activeFilter;
    }
    emit(_buildLoaded(now, currentFilter));
  }

  void _onFilter(FilterByRoute event, Emitter<BusScheduleState> emit) {
    if (state is BusScheduleLoaded) {
      final current = state as BusScheduleLoaded;
      final now = DateTime.now();
      emit(_buildLoaded(now, event.route));
    }
  }

  void _onTick(TickTime event, Emitter<BusScheduleState> emit) {
    if (state is BusScheduleLoaded) {
      final current = state as BusScheduleLoaded;
      emit(_buildLoaded(event.now, current.activeFilter));
    }
  }

  BusScheduleLoaded _buildLoaded(DateTime now, RouteType? filter) {
    final allTrips = filter != null
        ? _repository.getTripsByRoute(filter, now)
        : _repository.getTripsForToday(now);

    final current = allTrips
        .where((t) => t.getStatus(now) == TripStatus.current)
        .toList();
    final upcoming = allTrips
        .where((t) => t.getStatus(now) == TripStatus.upcoming)
        .toList();
    final later = allTrips
        .where((t) => t.getStatus(now) == TripStatus.later)
        .toList();

    return BusScheduleLoaded(
      allTrips: allTrips,
      currentTrips: current,
      upcomingTrips: upcoming,
      laterTrips: later,
      activeFilter: filter,
      lastUpdated: now,
    );
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(minutes: 1), (_) {
      add(TickTime(DateTime.now()));
    });
  }

  @override
  Future<void> close() {
    _ticker?.cancel();
    return super.close();
  }
}