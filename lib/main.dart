import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const CustomButton({
    Key? key,
    required this.label,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          backgroundColor: Colors.amberAccent, // 🌟 Yellow theme
          foregroundColor: Colors.black, // Black text for contrast
          shadowColor: Colors.amber,
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: onPressed,
        child: Text(label),
      ),
    );
  }
}

class ListCycleApp extends StatefulWidget {
  const ListCycleApp({super.key});

  @override
  State<ListCycleApp> createState() => _ListCycleAppState();
}

class _ListCycleAppState extends State<ListCycleApp> {
  final List<String> items = [
    'Ariana Grande',
    'Taylor Swift',
    'Chris Brown',
    'Zendaya Coleman',
    'Billie Eilish',
  ];

  String selectedItem = 'No person selected';

  void showSelected(String item) {
    setState(() {
      selectedItem = 'You selected $item 👏';
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Research Activity',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 238, 222, 43), // Light yellow background
        appBar: AppBar(
          title: const Text(
            'Passing Function Example',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color.fromARGB(255, 236, 223, 174), // Yellow AppBar
          foregroundColor: Colors.black,
          centerTitle: true,
          elevation: 6,
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              selectedItem,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: items
                    .map(
                      (item) => CustomButton(
                        label: item,
                        onPressed: () => showSelected(item),
                      ),
                    )
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const ListCycleApp());
}