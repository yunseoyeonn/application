import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MoneyItem {
  final int id;
  final String type;
  final String title;
  final int amount;

  MoneyItem({
    required this.id,
    required this.type,
    required this.title,
    required this.amount,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '나의 가계부',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const MoneyBookPage(),
    );
  }
}

class MoneyBookPage extends StatefulWidget {
  const MoneyBookPage({super.key});

  @override
  State<MoneyBookPage> createState() => _MoneyBookPageState();
}

class _MoneyBookPageState extends State<MoneyBookPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  List<MoneyItem> list = [];

  void addIncome() {
    if (titleController.text.isEmpty || amountController.text.isEmpty) {
      showMessage("내용과 금액을 입력하세요.");
      return;
    }

    setState(() {
      list.add(
        MoneyItem(
          id: DateTime.now().millisecondsSinceEpoch,
          type: "수입",
          title: titleController.text,
          amount: int.parse(amountController.text),
        ),
      );
    });

    clearInputs();
  }

  void addExpense() {
    if (titleController.text.isEmpty || amountController.text.isEmpty) {
      showMessage("내용과 금액을 입력하세요.");
      return;
    }

    setState(() {
      list.add(
        MoneyItem(
          id: DateTime.now().millisecondsSinceEpoch,
          type: "지출",
          title: titleController.text,
          amount: int.parse(amountController.text),
        ),
      );
    });

    clearInputs();
  }

  void deleteItem(int id) {
    setState(() {
      list.removeWhere((item) => item.id == id);
    });
  }

  void clearInputs() {
    titleController.clear();
    amountController.clear();
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(text)));
  }

  int get totalIncome => list
      .where((item) => item.type == "수입")
      .fold(0, (sum, item) => sum + item.amount);

  int get totalExpense => list
      .where((item) => item.type == "지출")
      .fold(0, (sum, item) => sum + item.amount);

  int get balance => totalIncome - totalExpense;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("나의 가계부"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "내용 입력",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "금액 입력",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: addIncome,
                    child: const Text("수입 추가"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: addExpense,
                    child: const Text("지출 추가"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "총 수입 : ${totalIncome.toString()}원",
                      style: const TextStyle(fontSize: 18),
                    ),
                    Text(
                      "총 지출 : ${totalExpense.toString()}원",
                      style: const TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "현재 잔액 : ${balance.toString()}원",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (context, index) {
                  final item = list[index];

                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor:
                            item.type == "수입"
                                ? Colors.green
                                : Colors.red,
                        child: Text(
                          item.type,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      title: Text(item.title),
                      subtitle: Text("${item.amount}원"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => deleteItem(item.id),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}