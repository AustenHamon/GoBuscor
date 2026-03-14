import '../data_sources/bus_schedule_data_source.dart'
    show BusScheduleDataSource;
import '../models/bus_trip.dart' show BusTrip, TripStatus, RouteType;

class BusScheduleRepository {
  final BusScheduleDataSource _dataSource;

  BusScheduleRepository({BusScheduleDataSource? dataSource})
      : _dataSource = dataSource ?? BusScheduleDataSource();

  List<BusTrip> getTripsForToday(DateTime now) {
    final all = _dataSource.getAllTrips(now);
    return all.where((t) => t.isAvailableToday(now)).toList()
      ..sort((a, b) => a.departureTime.compareTo(b.departureTime));
  }

  List<BusTrip> getCurrentAndUpcoming(DateTime now) {
    return getTripsForToday(now).where((t) {
      final status = t.getStatus(now);
      return status == TripStatus.current || status == TripStatus.upcoming;
    }).toList();
  }

  List<BusTrip> getUpcomingInNextHour(DateTime now) {
    return getTripsForToday(now).where((t) {
      final diff = t.departureTime.difference(now).inMinutes;
      return diff >= 0 && diff <= 60;
    }).toList();
  }

  List<BusTrip> getTripsByRoute(RouteType route, DateTime now) {
    return getTripsForToday(now)
        .where((t) => t.route == route)
        .toList();
  }

  Map<RouteType, List<BusTrip>> getGroupedByRoute(DateTime now) {
    final trips = getTripsForToday(now);
    final Map<RouteType, List<BusTrip>> grouped = {};
    for (final trip in trips) {
      grouped.putIfAbsent(trip.route, () => []).add(trip);
    }
    return grouped;
  }
}