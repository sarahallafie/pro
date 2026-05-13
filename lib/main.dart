import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_project1/providers/app_state_provider.dart';
import 'package:my_project1/providers/auth_provider.dart';
import 'package:my_project1/screen/app_starter.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      statusBarBrightness: Brightness.light,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (ctx)=>AppStateProvider()),
          ChangeNotifierProvider(create: (ctx)=>AuthProvider()),
      ],
      child: MaterialApp(
        title: 'Hommie Shop',
        debugShowCheckedModeBanner: false,
       theme: ThemeData.light(),
        home: const AppStarter(),
      ),
    );
  }
}
