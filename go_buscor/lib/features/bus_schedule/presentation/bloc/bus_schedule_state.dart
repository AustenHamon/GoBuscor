// TODO Implement this library.
import 'package:equatable/equatable.dart';
import '../../data/models/bus_trip.dart';

abstract class BusScheduleState extends Equatable {
  const BusScheduleState();

  @override
  List<Object?> get props => [];
}

class BusScheduleInitial extends BusScheduleState {}

class BusScheduleLoading extends BusScheduleState {}

class BusScheduleLoaded extends BusScheduleState {
  final List<BusTrip> allTrips;
  final List<BusTrip> currentTrips;
  final List<BusTrip> upcomingTrips;
  final List<BusTrip> laterTrips;
  final RouteType? activeFilter;
  final DateTime lastUpdated;

  const BusScheduleLoaded({
    required this.allTrips,
    required this.currentTrips,
    required this.upcomingTrips,
    required this.laterTrips,
    this.activeFilter,
    required this.lastUpdated,
  });

  List<BusTrip> get filteredTrips {
    if (activeFilter == null) return allTrips;
    return allTrips.where((t) => t.route == activeFilter).toList();
  }

  @override
  List<Object?> get props => [
        allTrips,
        currentTrips,
        upcomingTrips,
        laterTrips,
        activeFilter,
        lastUpdated,
      ];

  BusScheduleLoaded copyWith({
    List<BusTrip>? allTrips,
    List<BusTrip>? currentTrips,
    List<BusTrip>? upcomingTrips,
    List<BusTrip>? laterTrips,
    RouteType? Function()? activeFilter,
    DateTime? lastUpdated,
  }) {
    return BusScheduleLoaded(
      allTrips: allTrips ?? this.allTrips,
      currentTrips: currentTrips ?? this.currentTrips,
      upcomingTrips: upcomingTrips ?? this.upcomingTrips,
      laterTrips: laterTrips ?? this.laterTrips,
      activeFilter:
          activeFilter != null ? activeFilter() : this.activeFilter,
      lastUpdated: lastUpdated ?? this.lastUpdated,
    );
  }
}

class BusScheduleError extends BusScheduleState {
  final String message;
  const BusScheduleError(this.message);

  @override
  List<Object?> get props => [message];
}