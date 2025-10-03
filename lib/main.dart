import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Importa tus providers
import 'providers/compras_provider.dart';
import 'providers/ganado_provider.dart';
import 'providers/ventas_provider.dart';
import 'providers/contabilidad_provider.dart';

// Importa tu pantalla principal
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // Registra adaptadores (cuando tus modelos estén listos)
  // Hive.registerAdapter(CompraAdapter());
  // etc.

  runApp(GanApp());
}

class GanApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ComprasProvider()),
        ChangeNotifierProvider(create: (_) => GanadoProvider()),
        ChangeNotifierProvider(create: (_) => VentasProvider()),
        ChangeNotifierProvider(create: (_) => ContabilidadProvider()),
      ],
      child: MaterialApp(
        title: 'GanApp',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.green,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: HomeScreen(),
      ),
    );
  }
}
