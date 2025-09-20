// lib/main.dart
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'ui/home_screen.dart';
import 'bloc/siswa_bloc.dart';
import 'services/supabase_services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://fhuqkqvgfuuayxxezsno.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZodXFrcXZnZnV1YXl4eGV6c25vIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTgwNjk1MzYsImV4cCI6MjA3MzY0NTUzNn0.XpfmheRvP0hp1LYVZ2NzCDeMHnPSBp6OHD3vY_sGRU8',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => SiswaBloc())],
      child: MaterialApp(
        title: 'Student Registration',

        home: const HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
