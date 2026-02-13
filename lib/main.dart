import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_demo/hive/hive_model.dart';
import 'package:supabase_demo/hive/homescreen.dart';
import 'package:supabase_demo/isar/expense.dart';
import 'package:supabase_demo/isar/expense_home.dart';

late Isar isar;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // await Hive.initFlutter();

  // Hive.registerAdapter(ImageModelAdapter());

  // await Hive.openBox<ImageModel>("imagesBox");

  //Isar Initialization

  final dir = await getApplicationDocumentsDirectory();

  isar = await Isar.open([ExpenseSchema], directory: dir.path);

  // await Supabase.initialize(url:'https://ehcxjhxdzpsbhbrimqtb.supabase.co' ,
  // anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVoY3hqaHhkenBzYmhicmltcXRiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzAyNjI1MzMsImV4cCI6MjA4NTgzODUzM30.emFePHc11xedLal0GUi-QgjcgfqPUBkDoHdlsneDoJE');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // home: ImageCaptureScreen(),
      home: ExpenseHomeScreen(),
    );
    // return MultiProvider(
    //   providers: [
    //     ChangeNotifierProvider(create: (_) => DashboardViewmodel()),
    //   ],
    //   child: MaterialApp(
    //     debugShowCheckedModeBanner: false,
    //     home: ImageCaptureScreen(),
    //   ),
    // );
  }
}
