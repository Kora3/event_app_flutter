import 'package:event_app_flutter/utils/date_handler.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/constants.dart';
import '../widgets/custom_widgets.dart';
import '../widgets/my_text_input_field.dart';
import '../controller/event_controller.dart';
import '../models/event_model.dart';

class CreateEventScreen extends StatefulWidget {
  final EventModel? eventToEdit;
  const CreateEventScreen({super.key, this.eventToEdit});

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _capacityController = TextEditingController();
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    if (widget.eventToEdit != null) {
      _titleController.text = widget.eventToEdit!.title;
      _descriptionController.text = widget.eventToEdit!.description;
      _locationController.text = widget.eventToEdit!.location;
      _capacityController.text = widget.eventToEdit!.capacity.toString();
      _selectedDate = widget.eventToEdit!.date;
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      if (_selectedDate == null) {
        showSnackBarMessage(context, "Veuillez sélectionner une date");
        return;
      }

      final eventData = {
        "title": _titleController.text.trim(),
        "description": _descriptionController.text.trim(),
        "location": _locationController.text.trim(),
        "capacity": int.parse(_capacityController.text.trim()),
        "date": _selectedDate!.toIso8601String(),
      };

      final controller = context.read<EventController>();
      bool success;
      if (widget.eventToEdit != null) {
        success = await controller.updateEvent(widget.eventToEdit!.id, eventData);
      } else {
        success = await controller.createEvent(eventData);
      }

      if (success && mounted) {
        showSnackBarMessage(context, widget.eventToEdit != null ? "Événement modifié !" : "Événement créé !");
        Navigator.pop(context, true);
      } else if (mounted) {
        showSnackBarMessage(context, controller.error);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText(widget.eventToEdit != null ? "Modifier l'événement" : "Créer un événement", fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              MyTextInputField(
                controller: _titleController,
                hintText: "Titre",
                validator: (value) => value == null || value.isEmpty ? "Champ requis" : null,
              ),
              const SizedBox(height: 16),
              MyTextInputField(
                controller: _descriptionController,
                hintText: "Description",
                maxLines: 3,
                validator: (value) => value == null || value.isEmpty ? "Champ requis" : null,
              ),
              const SizedBox(height: 16),
              MyTextInputField(
                controller: _locationController,
                hintText: "Lieu",
                validator: (value) => value == null || value.isEmpty ? "Champ requis" : null,
              ),
              const SizedBox(height: 16),
              MyTextInputField(
                controller: _capacityController,
                hintText: "Capacité",
                textInputType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty ? "Champ requis" : null,
              ),
              const SizedBox(height: 16),
              ListTile(
                title: customText(_selectedDate == null ? "Sélectionner une date" : DateHandler().finalDate(_selectedDate!),
                  fontSize: 16, color: whiteColor, textAlign: TextAlign.start),
                trailing: const Icon(Icons.calendar_today, color: primaryColor),
                tileColor: secondColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: _selectedDate ?? DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2100),
                  );
                  if (date != null) {
                    setState(() { _selectedDate = date; });
                  }
                },
              ),
              const SizedBox(height: 32),
              Consumer<EventController>(
                builder: (context, controller, child) {
                  return SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: controller.isLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
                      child: controller.isLoading ? authLoader() : customText(widget.eventToEdit != null ? "Enregistrer" : "Créer", fontSize: 16, color: whiteColor, fontWeight: FontWeight.bold),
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
