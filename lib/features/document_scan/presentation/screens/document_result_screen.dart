import 'package:codeway_image_processing/navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x/get_core/src/get_main.dart';
import 'package:get_x/get_navigation/src/extension_navigation.dart';
import 'package:get_x/get_navigation/src/snackbar/snackbar.dart';

import 'package:open_file/open_file.dart';
import 'package:printing/printing.dart';

class DocumentResultScreen extends StatelessWidget {
  final String recognizedText;
  final String documentTitle;
  final String filePath;
  final Uint8List pdfFile;

  const DocumentResultScreen({
    super.key,
    required this.recognizedText,
    required this.documentTitle,
    required this.filePath,
    required this.pdfFile,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("PDF Created")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            SizedBox(
              height: 480,
              child: PdfPreview(
                build: (_) => pdfFile,
                pdfFileName: documentTitle,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(
                documentTitle,
                maxLines: 1,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  "Recognized text",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                IconButton(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: recognizedText));

                    Get.snackbar(
                      "Success",
                      "Copied to clipboard",
                      snackPosition: SnackPosition.bottom,
                    );
                  },
                  icon: Icon(Icons.copy),
                ),
                IconButton(
                  onPressed: () {
                    final navigator = Navigator.of(context);
                    pushSearchInTextScreen(navigator, recognizedText);
                  },
                  icon: Icon(Icons.search),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(recognizedText),
            const SizedBox(height: 16),
            Container(
              padding: EdgeInsets.only(bottom: 12),
              width: double.infinity,
              height: 64,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  elevation: 0,
                  backgroundColor: Colors.deepPurple,
                ),
                onPressed: () async => OpenFile.open(filePath),
                child: Text("Open PDF", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
