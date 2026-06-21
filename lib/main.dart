import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/expense_model.dart';
import 'screens/home_screen.dart';
import 'screens/add_expense_screen.dart';
import 'screens/login_screen.dart';
import 'Screens/add_income_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  // Register adapter for ExpenseModel
  Hive.registerAdapter(ExpenseModelAdapter());

  // Open boxes for user and expenses
  await Hive.openBox<ExpenseModel>("expenses");
  await Hive.openBox("userBox");

  runApp(const ExpenseApp());
}

class ExpenseApp extends StatelessWidget {
  const ExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    final userBox = Hive.box("userBox");
    final hasUser = userBox.containsKey("username");

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        useMaterial3: true,
      ),
      routes: {
        '/': (context) => hasUser ? HomeScreen() : LoginScreen(),
        '/add-expense': (context) => AddExpenseScreen(),
        '/add-income': (context) => AddIncomeScreen(),
      },
    );
  }
}
