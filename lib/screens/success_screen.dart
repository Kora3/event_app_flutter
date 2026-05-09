import 'package:flutter/material.dart';
import '../constants/constants.dart';
import '../widgets/custom_widgets.dart';
import 'event_list_screen.dart';

class SuccessScreen extends StatelessWidget {
  final String token;
  const SuccessScreen({super.key, required this.token});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle_outline, size: 100, color: greenColor),
            const SizedBox(height: 24),
            customText("Inscription réussie !", fontSize: 24, color: whiteColor, fontWeight: FontWeight.bold),
            const SizedBox(height: 16),
            customText("Voici votre token de session (JWT) :", fontSize: 14, color: secondaryColor),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: secondColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: primaryColor.withOpacity(0.5)),
              ),
              child: customText(token, fontSize: 12, color: primaryColor, textAlign: TextAlign.center),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const EventListScreen()),
                    (route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: customText("Retour à l'accueil", fontSize: 16, color: whiteColor, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
