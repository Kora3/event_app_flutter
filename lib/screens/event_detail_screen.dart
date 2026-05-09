import 'package:event_app_flutter/utils/get_storage.dart';
import 'package:flutter/material.dart';
import '../constants/constants.dart';
import '../widgets/custom_widgets.dart';
import '../utils/date_handler.dart';
import '../models/event_model.dart';
import 'registration_screen.dart';
import 'participants_screen.dart';
import 'create_event_screen.dart';
import '../controller/event_controller.dart';
import 'package:provider/provider.dart';

class EventDetailScreen extends StatelessWidget {
  final EventModel event;
  const EventDetailScreen({super.key, required this.event});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText("Détail de l'événement", fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CreateEventScreen(eventToEdit: event),
                ),
              );
              if (result == true) {
                Navigator.pop(context, true);
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: redColor),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Supprimer"),
                  content: const Text("Voulez-vous vraiment supprimer cet événement ?"),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text("Non")),
                    TextButton(
                      onPressed: () async {
                        if (DataStorage().getToken().isEmpty) {
                          Navigator.pop(context);
                          showSnackBarMessage(context, "Vous devez être connecté pour supprimer un événement.");
                        } else {
                          final success = await context.read<EventController>().deleteEvent(event.id);
                          if (success && context.mounted) {
                            Navigator.pop(context);
                            Navigator.pop(context, true);
                          }
                        }
                      },
                      child: const Text("Oui", style: TextStyle(color: redColor)),
                    ),
                  ],
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.people_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ParticipantsScreen(eventId: event.id, eventTitle: event.title),
                ),
              );
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customText(event.title, fontSize: 24, color: whiteColor, fontWeight: FontWeight.bold, textAlign: TextAlign.start),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.calendar_today, "Date", DateHandler().finalDate(event.date)),
            _buildInfoRow(Icons.location_on, "Lieu", event.location),
            _buildInfoRow(Icons.people, "Capacité", "${event.registrationsCount} / ${event.capacity} places occupées"),
            const SizedBox(height: 24),
            customText("Description", fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
            const SizedBox(height: 8),
            customText(event.description, fontSize: 16, color: secondaryColor, textAlign: TextAlign.start),
            const SizedBox(height: 40),
            if (event.isFull)
              _buildFullMessage()
            else
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegistrationScreen(event: event),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: whiteColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: customText("S'inscrire", fontSize: 16, color: whiteColor, fontWeight: FontWeight.bold),
                ),
              ),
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
}
