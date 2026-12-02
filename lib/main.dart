import 'package:material_ui/material_ui.dart';
import 'package:fit_flow/core/routing/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'FitFlow',
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
    );
  }
}
