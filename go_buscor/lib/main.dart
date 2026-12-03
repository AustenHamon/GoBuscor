import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'features/bus_schedule/data/repositories/bus_schedule_repository.dart'
    show BusScheduleRepository;
import 'features/bus_schedule/presentation/bloc/bus_schedule_bloc.dart'
    show BusScheduleBloc;
import 'features/bus_schedule/presentation/bloc/bus_schedule_event.dart'
    show LoadSchedule;
import 'features/bus_schedule/presentation/pages/bus_schedule_page.dart'
    show BusSchedulePage;

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const GoBuscorApp());
}

class GoBuscorApp extends StatelessWidget {
  const GoBuscorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BusScheduleBloc(
        repository: BusScheduleRepository(),
      )..add(const LoadSchedule()),
      child: MaterialApp(
        title: 'Go Buscor',
        darkTheme: AppTheme.dark,
        themeMode: ThemeMode.system,
        theme: AppTheme.lightTheme,

        debugShowCheckedModeBanner: false,
        home: BusSchedulePage(),
      ),
    );
  }
}