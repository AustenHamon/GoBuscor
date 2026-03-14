lib/
├── main.dart
├── core/
│   ├── theme/app_theme.dart          # Colors, fonts, ThemeData
│   └── utils/time_utils.dart         # Countdown & time formatting
└── features/
    └── bus_schedule/
        ├── data/
        │   ├── models/bus_trip.dart              # BusTrip model + TripStatus enum
        │   ├── data_sources/bus_schedule_data_source.dart  # All hardcoded schedules
        │   └── repositories/bus_schedule_repository.dart  # Filtering logic
        └── presentation/
            ├── bloc/
            │   ├── bus_schedule_bloc.dart         # Business logic + auto-refresh timer
            │   ├── bus_schedule_event.dart        # Events: Load, Refresh, Filter, Tick
            │   └── bus_schedule_state.dart        # States: Initial, Loading, Loaded, Error
            ├── pages/
            │   └── bus_schedule_page.dart         # Main screen
            └── widgets/
                ├── bus_trip_card.dart             # Individual trip card
                ├── live_clock_header.dart         # Ticking clock widget
                ├── route_filter_bar.dart          # Horizontal route filter chips
                ├── section_header.dart            # Section label (ON ROUTE / NEXT HOUR etc.)
                └── empty_schedule_widget.dart     # Shown when no buses available