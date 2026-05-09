import 'package:flutter/material.dart';
import '../constants/constants.dart';
import '../controller/event_controller.dart';
import '../models/event_model.dart';
import '../utils/date_handler.dart';
import '../widgets/custom_widgets.dart';
import '../widgets/my_text_input_field.dart';

class EventDetailScreen extends StatefulWidget {
  final EventModel event;
  const EventDetailScreen({super.key, required this.event});

  @override
  State<EventDetailScreen> createState() => _EventDetailScreenState();
}

class _EventDetailScreenState extends State<EventDetailScreen> {
  final EventController _eventController = EventController();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _isSubmitting = false;

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isSubmitting = true;
      });
      
      final userData = {
        "firstName": _firstNameController.text.trim(),
        "lastName": _lastNameController.text.trim(),
        "email": _emailController.text.trim(),
      };

      final success = await _eventController.registerToEvent(context, widget.event.id, userData);
      
      setState(() {
        _isSubmitting = false;
      });

      if (success) {
        if (mounted) {
          showSnackBarMessage(context, "Inscription réussie !");
          Navigator.pop(context, true); // Return true to refresh list
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText("Détails de l'événement", fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customText(widget.event.title, fontSize: 24, color: whiteColor, fontWeight: FontWeight.bold, textAlign: TextAlign.start),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.calendar_today, "Date", DateHandler().finalDate(widget.event.date)),
            _buildInfoRow(Icons.location_on, "Lieu", widget.event.location),
            _buildInfoRow(Icons.people, "Capacité", "${widget.event.registrationsCount} / ${widget.event.capacity} places occupées"),
            const SizedBox(height: 24),
            customText("Description", fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
            const SizedBox(height: 8),
            customText(widget.event.description, fontSize: 16, color: secondaryColor, textAlign: TextAlign.start),
            const SizedBox(height: 32),
            if (widget.event.isFull)
              _buildFullMessage()
            else
              _buildRegistrationForm(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 20),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customText(label, fontSize: 12, color: secondaryColor),
              customText(value, fontSize: 15, color: whiteColor, fontWeight: FontWeight.w500),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFullMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: redColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: redColor),
      ),
      child: customText(
        "Cet événement est malheureusement complet.",
        fontSize: 16,
        color: redColor,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildRegistrationForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          customText("Inscription", fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
          const SizedBox(height: 16),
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
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _handleRegister,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: whiteColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: _isSubmitting ? authLoader() : customText("S'inscrire", fontSize: 16, color: whiteColor, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
