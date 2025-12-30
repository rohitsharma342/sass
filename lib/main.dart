import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app/app.dart';
import 'providers/auth_provider.dart';
import 'providers/founders_provider.dart';
import 'providers/startups_provider.dart';
import 'providers/posts_provider.dart';
import 'providers/events_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => FoundersProvider()),
        ChangeNotifierProvider(create: (_) => StartupsProvider()),
        ChangeNotifierProvider(create: (_) => PostsProvider()),
        ChangeNotifierProvider(create: (_) => EventsProvider()),
      ],
      child: const SassApp(),
    ),
  );
}
