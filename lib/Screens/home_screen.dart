import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/expense_model.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Box<ExpenseModel> expenseBox;
  late Box userBox;

  @override
  void initState() {
    super.initState();
    expenseBox = Hive.box<ExpenseModel>('expenses');
    userBox = Hive.box('userBox');
  }

  // Total Income
  double getTotalIncome() {
  double total = 0;

  for (var item in expenseBox.values) {
    print("${item.title} => ${item.type}");

    if (item.type == "income") {
      total += item.amount;
    }
  }

  print("TOTAL INCOME = $total");

  return total;
}

  // Total Expense
  double getTotalExpense() {
    double total = 0;

    for (var item in expenseBox.values) {
      if (item.type == "expense") {
        total += item.amount;
      }
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    final username = userBox.get(
      'username',
      defaultValue: 'User',
    );

    return Scaffold(
      appBar: AppBar(
        title: Text("Hello, $username 👋"),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: ValueListenableBuilder(
          valueListenable: expenseBox.listenable(),

          builder: (context, Box<ExpenseModel> box, _) {

            double totalIncome = getTotalIncome();
            double totalExpense = getTotalExpense();
            double savings = totalIncome - totalExpense;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Balance Card
                Card(
                  color: Colors.teal.shade100,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(20),

                    child: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [

    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        const Text(
          "Total Savings",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        Row(
          children: [

            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
              ),

              onPressed: () {

                Navigator.pushNamed(
                  context,
                  "/add-income",
                  arguments: "income",
                );
              },

              icon: const Icon(Icons.add, size: 18),

              label: const Text(
                "Income",
                style: TextStyle(fontSize: 12),
              ),
            ),

            const SizedBox(width: 8),

            // ElevatedButton.icon(
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.red,
            //     foregroundColor: Colors.white,
            //     padding: const EdgeInsets.symmetric(
            //       horizontal: 10,
            //       vertical: 8,
            //     ),
            //   ),

            //   onPressed: () {

            //     Navigator.pushNamed(
            //       context,
            //       "/add-expense",
            //       arguments: "expense",
            //     );
            //   },

            //   icon: const Icon(Icons.remove, size: 18),

            //   label: const Text(
            //     "Expense",
            //     style: TextStyle(fontSize: 12),
            //   ),
            // ),
          ],
        ),
      ],
    ),

    const SizedBox(height: 20),

    Text(
      "₹${savings.toStringAsFixed(2)}",
      style: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.bold,
        color: savings >= 0
            ? Colors.green
            : Colors.red,
      ),
    ),

    const SizedBox(height: 20),

    Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

      children: [

        Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            const Text(
              "Income",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "₹${totalIncome.toStringAsFixed(2)}",
              style: const TextStyle(
                color: Colors.green,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),

        Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            const Text(
              "Expense",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              "₹${totalExpense.toStringAsFixed(2)}",
              style: const TextStyle(
                color: Colors.red,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Transactions",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // Transaction List
                Expanded(
                  child: box.isEmpty
                      ? const Center(
                          child: Text(
                            "No transactions yet.",
                          ),
                        )

                      : ListView.builder(
                          itemCount: box.length,

                          itemBuilder: (context, index) {

                            final item = box.getAt(index);

                            return Card(
                              elevation: 3,

                              margin: const EdgeInsets.symmetric(
                                vertical: 6,
                              ),

                              child: ListTile(

                                leading: CircleAvatar(
                                  backgroundColor:
                                      item!.type == "income"
                                          ? Colors.green
                                          : Colors.red,

                                  child: Icon(
                                    item.type == "income"
                                        ? Icons.arrow_downward
                                        : Icons.arrow_upward,
                                    color: Colors.white,
                                  ),
                                ),

                                title: Text(
                                  item.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                subtitle: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [

                                    Text(
                                      item.date == null
                                          ? "No date"
                                          : "${item.date!.day}/${item.date!.month}/${item.date!.year}",
                                    ),

                                    Text(
                                      item.type.toUpperCase(),
                                      style: TextStyle(
                                        color:
                                            item.type == "income"
                                                ? Colors.green
                                                : Colors.red,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),

                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [

                                    Text(
                                      "₹${item.amount.toStringAsFixed(2)}",

                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color:
                                            item.type == "income"
                                                ? Colors.green
                                                : Colors.red,
                                        fontSize: 16,
                                      ),
                                    ),

                                    IconButton(
                                      icon: const Icon(
                                        Icons.delete,
                                        color: Colors.redAccent,
                                      ),

                                      onPressed: () {

                                        showDialog(
                                          context: context,

                                          builder: (context) =>
                                              AlertDialog(

                                            title: const Text(
                                              "Delete Transaction",
                                            ),

                                            content: const Text(
                                              "Are you sure you want to delete this transaction?",
                                            ),

                                            actions: [

                                              TextButton(
                                                onPressed: () {
                                                  Navigator.pop(
                                                    context,
                                                  );
                                                },

                                                child: const Text(
                                                  "Cancel",
                                                ),
                                              ),

                                              ElevatedButton(
                                                style:
                                                    ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      Colors.red,
                                                  foregroundColor:
                                                      Colors.white,
                                                ),

                                                onPressed: () {

                                                  box.deleteAt(index);

                                                  Navigator.pop(
                                                    context,
                                                  );
                                                },

                                                child: const Text(
                                                  "Delete",
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,

        onPressed: () {
          Navigator.pushNamed(
            context,
            "/add-expense",
          );
        },

        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}