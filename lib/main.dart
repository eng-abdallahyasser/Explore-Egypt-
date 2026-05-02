import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/bindings/initial_binding.dart';
import 'core/routes/app_pages.dart';
import 'core/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  await Supabase.initialize(
    url: 'https://womgqbkwuazgnirnmtux.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndvbWdxYmt3dWF6Z25pcm5tdHV4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzczODM2MDksImV4cCI6MjA5Mjk1OTYwOX0.UyBJDAKB7C3misEI4eaPI3ciO6NwQnApemkzKBi3wDo',
  );

  
  runApp(const ExploreEgyptApp());
}

class ExploreEgyptApp extends StatelessWidget {
  const ExploreEgyptApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Explore Egypt',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      initialBinding: InitialBinding(),
      initialRoute: AppRoutes.INITIAL,
      getPages: AppPages.routes,
    );
  }
}
