import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/expense_model.dart';

class AddIncomeScreen extends StatefulWidget {
  const AddIncomeScreen({super.key});

  @override
  State<AddIncomeScreen> createState() => _AddIncomeScreenState();
}

class _AddIncomeScreenState extends State<AddIncomeScreen> {

  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  DateTime? _selectedDate;

  final _formKey = GlobalKey<FormState>();

  // Open Date Picker
  void openDatePicker() async {

    final pickedDate = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {

      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  // Save Income
  Future<void> saveIncome() async {

    if ((_formKey.currentState?.validate() ?? false)
        && _selectedDate != null) {

      final title = _titleController.text.trim();

      final amount = double.parse(
        _amountController.text.trim(),
      );

      final income = ExpenseModel(
        title: title,
        amount: amount,
        date: _selectedDate,
        type: "income",
      );

      final expenseBox =
          Hive.box<ExpenseModel>("expenses");

      await expenseBox.add(income);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Income Added Successfully"),
        ),
      );

      Navigator.pop(context);

    } else if (_selectedDate == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please Select Date"),
        ),
      );
    }
  }

  // Reset Form
  void resetForm() {

    _titleController.clear();
    _amountController.clear();

    setState(() {
      _selectedDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Add Income"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: ListView(
            children: [

              const SizedBox(height: 20),

              // Income Title
              TextFormField(
                controller: _titleController,

                decoration: const InputDecoration(
                  labelText: "Income Title",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Please enter title";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Amount
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Amount",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.currency_rupee),
                ),

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Please enter amount";
                  }

                  if (double.tryParse(value) == null) {
                    return "Enter valid amount";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // Date Picker
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  Text(
                    _selectedDate == null
                        ? "No Date Chosen"
                        : "${_selectedDate!.day}/"
                          "${_selectedDate!.month}/"
                          "${_selectedDate!.year}",

                    style: const TextStyle(
                      fontSize: 16,
                    ),
                  ),

                  TextButton(
                    onPressed: openDatePicker,

                    child: const Text(
                      "Select Date",
                      style: TextStyle(
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Buttons
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  ElevatedButton(
                    onPressed: saveIncome,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(140, 50),
                    ),

                    child: const Text("Add Income"),
                  ),

                  const SizedBox(width: 15),

                  ElevatedButton(
                    onPressed: resetForm,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(100, 50),
                    ),

                    child: const Text("Reset"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}