// TODO Implement this library.
import '../models/bus_trip.dart';

class BusScheduleDataSource {
  static const _weekdays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
  ];

  static const _allDays = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static const _weekends = [
    'Saturday',
    'Sunday',
  ];

  List<BusTrip> getAllTrips(DateTime referenceDate) {
    // Use reference date to build DateTime objects for today's schedule
    DateTime t(int hour, int minute) => DateTime(
      referenceDate.year,
      referenceDate.month,
      referenceDate.day,
      hour,
      minute,
    );

    return [
      // ── Nelspruit → Matsulu (Mon-Fri, R27) ──────────────────────────
      BusTrip(
        id: 'nm_1',
        route: RouteType.nelspruitToMatsulu,
        origin: 'Nelspruit',
        destination: 'Matsulu',
        departureTime: t(10, 15),
        arrivalTime: t(10, 35),
        tripCost: 29,
        note: 'Arrives Matsebula Terminal ~10:00, departs 10:15',
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'nm_2',
        route: RouteType.nelspruitToMatsulu,
        origin: 'Nelspruit',
        destination: 'Matsulu',
        departureTime: t(11, 40),
        arrivalTime: t(12, 00),
        tripCost: 29,
        note: 'Exchange at Chillax',
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'nm_3',
        route: RouteType.nelspruitToMatsulu,
        origin: 'Nelspruit',
        destination: 'Matsulu',
        departureTime: t(12, 40),
        arrivalTime: t(13, 15),
        tripCost: 29,
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'nm_4',
        route: RouteType.nelspruitToMatsulu,
        origin: 'Nelspruit',
        destination: 'Matsulu',
        departureTime: t(14, 40),
        arrivalTime: t(15, 00),
        tripCost: 29,
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'nm_5',
        route: RouteType.nelspruitToMatsulu,
        origin: 'Nelspruit',
        destination: 'Matsulu',
        departureTime: t(16, 05),
        arrivalTime: t(16, 38),
        tripCost: 29,
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'nm_6',
        route: RouteType.nelspruitToMatsulu,
        origin: 'Nelspruit',
        destination: 'Matsulu',
        departureTime: t(16, 59),
        arrivalTime: t(17, 15),
        tripCost: 29,
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'nm_7',
        route: RouteType.nelspruitToMatsulu,
        origin: 'Nelspruit',
        destination: 'Matsulu',
        departureTime: t(19, 40),
        arrivalTime: t(20, 00),
        tripCost: 29,
        daysOfWeek: _weekdays,
      ),

      // ── Matsulu → Nelspruit (Mon-Fri, R27) ──────────────────────────
      BusTrip(
        id: 'mn_1',
        route: RouteType.matsuluToNelspruit,
        origin: 'Matsulu',
        destination: 'Riverside',
        departureTime: t(5, 40),
        arrivalTime: t(6, 10),
        tripCost: 29,
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'mn_2',
        route: RouteType.matsuluToNelspruit,
        origin: 'Matsulu',
        destination: 'Nelspruit',
        departureTime: t(6, 40),
        arrivalTime: t(7, 15),
        tripCost: 29,
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'mn_3',
        route: RouteType.matsuluToNelspruit,
        origin: 'Matsulu',
        destination: 'Nelspruit',
        departureTime: t(7, 40),
        arrivalTime: t(8, 00),
        tripCost: 29,
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'mn_4',
        route: RouteType.matsuluToNelspruit,
        origin: 'Matsulu',
        destination: 'Nelspruit',
        departureTime: t(10, 20),
        arrivalTime: t(11, 45),
        tripCost: 29,
        note: 'Ride Malelane – exchange at Chillax',
        daysOfWeek: _weekdays,
      ),
      BusTrip(
        id: 'mn_5',
        route: RouteType.matsuluToNelspruit,
        origin: 'Matsulu',
        destination: 'Nelspruit',
        departureTime: t(13, 45),
        arrivalTime: t(14, 00),
        tripCost: 29,
        note: 'Ride Malelane – exchange at Chillax',
        daysOfWeek: _weekdays,
      ),

      // ── Matsulu → Malelane ──────────────────────────────────────────
      BusTrip(
        id: 'mmal_1',
        route: RouteType.matsuluToMalelane,
        origin: 'Matsulu',
        destination: 'Malelane',
        departureTime: t(5, 40),
        arrivalTime: t(6, 00),
        tripCost: 0,
        daysOfWeek: _allDays,
      ),
      BusTrip(
        id: 'mmal_2',
        route: RouteType.matsuluToMalelane,
        origin: 'Matsulu',
        destination: 'Malelane',
        departureTime: t(6, 40),
        arrivalTime: t(7, 00),
        tripCost: 0,
        daysOfWeek: _allDays,
      ),

      // ── Matsulu → Barberton ─────────────────────────────────────────
      BusTrip(
        id: 'mb_1',
        route: RouteType.matsuluToBarberton,
        origin: 'Matsulu',
        destination: 'Barberton',
        departureTime: t(6, 00),
        arrivalTime: t(6, 30),
        tripCost: 0,
        daysOfWeek: _allDays,
      ),

      // ── Malelane → Matsulu ──────────────────────────────────────────
      BusTrip(
        id: 'malm_1',
        route: RouteType.malelaneToMatsulu,
        origin: 'Malelane',
        destination: 'Matsulu',
        departureTime: t(13, 40),
        arrivalTime: t(14, 00),
        tripCost: 0,
        daysOfWeek: _allDays,
      ),

      // ── Ump → Matsulu ───────────────────────────────────────────────
      BusTrip(
        id: 'umpm_1',
        route: RouteType.umpToMatsulu,
        origin: 'Ump',
        destination: 'Matsulu',
        departureTime: t(6, 00),
        arrivalTime: t(6, 30),
        tripCost: 0,
        daysOfWeek: _allDays,
      ),

      // ── Nelspruit → Malelane ────────────────────────────────────────
      BusTrip(
        id: 'nmal_1',
        route: RouteType.nelspruitToMalelane,
        origin: 'Nelspruit',
        destination: 'Malelane',
        departureTime: t(13, 30),
        arrivalTime: t(13, 45),
        tripCost: 0,
        daysOfWeek: _allDays,
      ),
    ];
  }
}
