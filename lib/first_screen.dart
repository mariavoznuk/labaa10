import 'package:flutter/material.dart';
import 'second_screen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  final textController = TextEditingController();
  double textSize = 20;

  Future<void> _openDialog(String message) async {
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Row(
          children: const [
            Icon(Icons.favorite, color: Colors.pink),
            SizedBox(width: 10),
            Text("Message"),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void _navigate() async {
    final enteredText = textController.text.trim();

    if (enteredText.isEmpty) {
      _openDialog("Please enter text!");
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SecondScreen(
          text: enteredText,
          size: textSize,
        ),
      ),
    );

    if (result == "ok") {
      _openDialog("Cool!");
    } else if (result == "cancel") {
      _openDialog("Let’s try something else");
    } else {
      _openDialog("Don't know what to say");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: const Text("Text Preview"),
        centerTitle: true,
        elevation: 3,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          color: Colors.white,
          elevation: 4,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: textController,
                  decoration: const InputDecoration(
                    labelText: "Enter text",
                    prefixIcon: Icon(Icons.text_fields, color: Colors.pink),
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                // TEXT SIZE SLIDER
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Select text size:",
                      style:
                      TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    Slider(
                      value: textSize,
                      min: 10,
                      max: 100,
                      divisions: 90,
                      activeColor: Colors.pink,
                      onChanged: (value) {
                        setState(() {
                          textSize = value;
                        });
                      },
                    ),
                    Text(
                      "Current size: ${textSize.toInt()}",
                      style: const TextStyle(
                          fontSize: 14, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: _navigate,
                  child: const Text(
                    "Preview",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
