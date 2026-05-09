import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/constants.dart';
import '../widgets/custom_widgets.dart';
import '../widgets/my_text_input_field.dart';
import '../models/event_model.dart';
import '../controller/registration_controller.dart';
import 'success_screen.dart';

class RegistrationScreen extends StatefulWidget {
  final EventModel event;
  const RegistrationScreen({super.key, required this.event});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      final controller = context.read<RegistrationController>();
      final success = await controller.register(
        widget.event.id,
        _firstNameController.text.trim(),
        _lastNameController.text.trim(),
        _emailController.text.trim(),
      );

      if (success && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => SuccessScreen(token: controller.lastToken ?? ''),
          ),
        );
      } else if (mounted) {
        showSnackBarMessage(context, controller.error);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText("Inscription", fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customText("S'inscrire à :", fontSize: 14, color: secondaryColor),
              customText(widget.event.title, fontSize: 20, color: whiteColor, fontWeight: FontWeight.bold, textAlign: TextAlign.start),
              const SizedBox(height: 24),
              MyTextInputField(
                controller: _firstNameController,
                hintText: "Prénom",
                validator: (value) => value == null || value.isEmpty ? "Veuillez entrer votre prénom" : null,
              ),
              const SizedBox(height: 16),
              MyTextInputField(
                controller: _lastNameController,
                hintText: "Nom",
                validator: (value) => value == null || value.isEmpty ? "Veuillez entrer votre nom" : null,
              ),
              const SizedBox(height: 16),
              MyTextInputField(
                controller: _emailController,
                hintText: "Email",
                textInputType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) return "Veuillez entrer votre email";
                  if (!emailRegex.hasMatch(value)) return "Veuillez entrer un email valide";
                  return null;
                },
              ),
              const SizedBox(height: 32),
              Consumer<RegistrationController>(
                builder: (context, controller, child) {
                  return SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: controller.isSubmitting ? null : _handleRegister,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        foregroundColor: whiteColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: controller.isSubmitting 
                          ? authLoader() 
                          : customText("Confirmer l'inscription", fontSize: 16, color: whiteColor, fontWeight: FontWeight.bold),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
