import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:vehiclemanagement/providersState/incomeExpenseprovider.dart';

import '../login/loginpage.dart';
import '../login/register_page.dart';
import '../login/splashScreen.dart';
import 'pages/incomebarchart.dart';
import 'pages/vehicle_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock the orientation to portrait mode
  // System.setPreferredOrientations([
  //   DeviceOrientation.portraitUp,
  //   DeviceOrientation.portraitDown,
  // ]);
  runApp(
      // Lock the orientation to portrait mode

      MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (context) => IncomeExpenseProvider(),
      )
    ],
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        routes: {
          "/": (context) => SplashScreen(),
          '/login': (context) => LoginPage(),
          '/vehicle': (context) => VehiclePage(),
          '/dashboard': (context) => IncomeChartScreen(),
          '/register': (context) => RegisterUserPage(),
        });
  }
}
