import 'package:flutter/material.dart';
import 'package:get_x/get.dart';

var filteredText = "".obs;

class SearchInTextScreen extends StatelessWidget {
  final String recognizedText;

  const SearchInTextScreen({super.key, required this.recognizedText});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final filteredTextValue = filteredText.value;

      return Scaffold(
        appBar: AppBar(title: Text("Search in text")),
        body: ListView(
          padding: EdgeInsets.all(12),
          children: [
            TextField(
              onChanged: (value) {
                final words = recognizedText.split(" ");

                final result = words.where((word) {
                  final wordInLowerCase = word.toLowerCase();
                  return wordInLowerCase.contains(value.toLowerCase());
                }).toList();

                filteredText.value = result.join();
              },
            ),
            const SizedBox(height: 48),
            filteredText.isNotEmpty
                ? Text(filteredTextValue)
                : Text("Start typing..."),
          ],
        ),
      );
    });
  }
}
