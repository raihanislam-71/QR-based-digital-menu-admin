
import 'package:digital_manu_admin_panal/services/login_services/auth_services.dart';
import 'package:digital_manu_admin_panal/views/navigationBar.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Admin Panal',
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)
      ),
      home : Navigationbar(),

      // routes: {
      //   "/" : (context) => CheckUser(),
      //   "/home": (context) => Navigationbar(),
      //   "/login" : (context) => LoginPage(),
      //   "/signup" : (context) => SignupPage(),
      // },

      // home: ScanCodeScreen(),
      // home: DownloadApp(),
    );
  }
}


class CheckUser extends StatefulWidget {
  const CheckUser({super.key});

  @override
  State<CheckUser> createState() => _CheckUserState();
}

class _CheckUserState extends State<CheckUser> {
  @override

   @override
  void initState() {
    AuthServices().isLoggerdIn().then(
        (value){
          if(value){
            Navigator.pushReplacementNamed(context, "/home");
          }else{
            Navigator.pushReplacementNamed(context, "/login");
          }
        }
    );
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold();
  }
}