// TODO Implement this library.
import 'package:equatable/equatable.dart';

enum TripStatus { departed, current, upcoming, later }

enum RouteType {
  nelspruitToMatsulu,
  matsuluToNelspruit,
  matsuluToMalelane,
  matsuluToBarberton,
  malelaneToMatsulu,
  nelspruitToMalelane,
  umpToMatsulu,
}

class BusTrip extends Equatable {
  final String id;
  final RouteType route;
  final String origin;
  final String destination;
  final DateTime departureTime;
  final DateTime arrivalTime;
  final double tripCost;
  final String? note;
  final List<String> daysOfWeek; // e.g. ['Monday','Tuesday',...]

  const BusTrip({
    required this.id,
    required this.route,
    required this.origin,
    required this.destination,
    required this.departureTime,
    required this.arrivalTime,
    required this.tripCost,
    this.note,
    required this.daysOfWeek,
  });

  TripStatus getStatus(DateTime now) {
    final depDiff = departureTime.difference(now).inMinutes;
    if (departureTime.isBefore(now) && arrivalTime.isAfter(now)) {
      return TripStatus.current;
    } else if (departureTime.isBefore(now)) {
      return TripStatus.departed;
    } else if (depDiff <= 60) {
      return TripStatus.upcoming;
    } else {
      return TripStatus.later;
    }
  }

  bool isAvailableToday(DateTime now) {
    const dayNames = [
      '',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final today = dayNames[now.weekday];
    return daysOfWeek.contains(today);
  }

  String get routeLabel => '$origin → $destination';

  String get formattedDeparture =>
      '${departureTime.hour.toString().padLeft(2, '0')}:${departureTime.minute.toString().padLeft(2, '0')}';

  String get formattedArrival =>
      '${arrivalTime.hour.toString().padLeft(2, '0')}:${arrivalTime.minute.toString().padLeft(2, '0')}';

  Duration get duration => arrivalTime.difference(departureTime);

  @override
  List<Object?> get props => [id];
}
