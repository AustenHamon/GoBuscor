// TODO Implement this library.
import 'package:equatable/equatable.dart';
import '../../data/models/bus_trip.dart';

abstract class BusScheduleEvent extends Equatable {
  const BusScheduleEvent();

  @override
  List<Object?> get props => [];
}

class LoadSchedule extends BusScheduleEvent {
  const LoadSchedule();
}

class RefreshSchedule extends BusScheduleEvent {
  const RefreshSchedule();
}

class FilterByRoute extends BusScheduleEvent {
  final RouteType? route; // null = all routes
  const FilterByRoute(this.route);

  @override
  List<Object?> get props => [route];
}

class TickTime extends BusScheduleEvent {
  final DateTime now;
  const TickTime(this.now);

  @override
  List<Object?> get props => [now];
}