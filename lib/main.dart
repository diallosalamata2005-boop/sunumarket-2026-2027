import 'package:material_ui/material_ui.dart';
import 'screens/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'SunuMarket',
      debugShowCheckedModeBanner: false,
      home: SplashScreen(), // l'appli démarre sur le splash
    );
  }
}

// L'écran d'accueil (ton ancien Hello Flutter)
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(title: const Text('SunuMarket')),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Bienvenue !'),
            Text('Ma première app Flutter'),
          ],
        ),
      ),
    );
  }
}