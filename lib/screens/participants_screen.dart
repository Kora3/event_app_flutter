import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/constants.dart';
import '../widgets/custom_widgets.dart';
import '../controller/registration_controller.dart';
import '../models/registration_model.dart';

class ParticipantsScreen extends StatefulWidget {
  final String eventId;
  final String eventTitle;
  const ParticipantsScreen({super.key, required this.eventId, required this.eventTitle});

  @override
  State<ParticipantsScreen> createState() => _ParticipantsScreenState();
}

class _ParticipantsScreenState extends State<ParticipantsScreen> {
  List<RegistrationModel> _participants = [];
  bool _isLoading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _loadParticipants();
  }

  Future<void> _loadParticipants() async {
    setState(() { _isLoading = true; _error = ''; });
    try {
      final participants = await context.read<RegistrationController>().getParticipants(widget.eventId);
      setState(() {
        _participants = participants;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString().replaceAll('Exception: ', '');
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText("Participants", fontSize: 18, color: whiteColor, fontWeight: FontWeight.bold),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: customText(widget.eventTitle, fontSize: 16, color: primaryColor, fontWeight: FontWeight.bold, textAlign: TextAlign.start),
          ),
          Expanded(
            child: _isLoading
                ? loader()
                : _error.isNotEmpty
                    ? Center(child: customText(_error, fontSize: 16, color: redColor))
                    : _participants.isEmpty
                        ? Center(child: customText("Aucun participant", fontSize: 16, color: secondaryColor))
                        : ListView.separated(
                            itemCount: _participants.length,
                            separatorBuilder: (context, index) => myDivider(),
                            itemBuilder: (context, index) {
                              final p = _participants[index];
                              return ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: primaryColor,
                                  child: customText(p.firstName[0].toUpperCase(), fontSize: 16, color: whiteColor, fontWeight: FontWeight.bold),
                                ),
                                title: customText("${p.firstName} ${p.lastName}", fontSize: 16, color: whiteColor, textAlign: TextAlign.start),
                                subtitle: customText(p.email, fontSize: 14, color: secondaryColor, textAlign: TextAlign.start),
                                trailing: IconButton(
                                  icon: const Icon(Icons.cancel, color: redColor),
                                  onPressed: () async {
                                    final success = await context.read<RegistrationController>().cancelRegistration(p.id);
                                    if (success) {
                                      _loadParticipants();
                                      showSnackBarMessage(context, "Inscription annulée");
                                    }
                                  },
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
