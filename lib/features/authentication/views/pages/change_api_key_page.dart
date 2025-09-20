import 'package:flutter/material.dart';
import 'package:news_app/core/utils/app_constants.dart';

class ChangeApiKeyPage extends StatefulWidget {
  const ChangeApiKeyPage({super.key});

  @override
  State<ChangeApiKeyPage> createState() => _ChangeApiKeyPageState();
}

class _ChangeApiKeyPageState extends State<ChangeApiKeyPage> {
  final TextEditingController _apiKeyController = TextEditingController();

  @override
  void dispose() {
    _apiKeyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.of(context).size;
    final themeData = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Change API Key",
          style: themeData.textTheme.titleLarge!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: deviceSize.width * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Enter your new API key",
              style: themeData.textTheme.titleLarge!.copyWith(),
            ),
            SizedBox(height: deviceSize.height * 0.02),
            TextField(
              controller: _apiKeyController,

              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade200,
                prefixIcon: Icon(Icons.key_outlined, color: Colors.grey),
                hintText: "API Key",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),

                  borderSide: BorderSide.none,
                ),
              ),
            ),
            SizedBox(height: deviceSize.height * 0.1),
            SizedBox(
              width: deviceSize.width * 0.3,
              height: deviceSize.height * 0.05,
              child: ElevatedButton(
                onPressed: () {
                  if (_apiKeyController.text.isNotEmpty) {
                    AppConstants.newApiKey = _apiKeyController.text;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("API Key saved successfully")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("API Key can't be empty")),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                child: Text(
                  "Save",
                  style: themeData.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
