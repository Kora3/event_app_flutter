import 'package:flutter/material.dart';
import '../constants/constants.dart';
import '../controller/event_controller.dart';
import '../models/event_model.dart';
import '../utils/date_handler.dart';
import '../widgets/custom_widgets.dart';
import '../widgets/my_text_input_field.dart';
import 'event_detail_screen.dart';

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  final EventController _eventController = EventController();
  final TextEditingController _searchController = TextEditingController();
  List<EventModel> _events = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    setState(() {
      _isLoading = true;
    });
    final events = await _eventController.getEvents(search: _searchController.text);
    setState(() {
      _events = events;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText("Événements", fontSize: 20, color: whiteColor, fontWeight: FontWeight.bold),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: MyTextInputField(
              controller: _searchController,
              hintText: "Rechercher un événement...",
              onChanged: (value) {
                _loadEvents();
              },
            ),
          ),
          Expanded(
            child: _isLoading
                ? loader()
                : simpleRefreshIndicator(
                    onRefresh: _loadEvents,
                    child: _events.isEmpty
                        ? Center(child: customText("Aucun événement trouvé", fontSize: 16, color: secondaryColor))
                        : ListView.builder(
                            itemCount: _events.length,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemBuilder: (context, index) {
                              final event = _events[index];
                              return _buildEventCard(event);
                            },
                          ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEventCard(EventModel event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: secondColor,
      child: InkWell(
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EventDetailScreen(event: event),
            ),
          );
          if (result == true) {
            _loadEvents();
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: customText(
                      event.title,
                      fontSize: 18,
                      color: whiteColor,
                      fontWeight: FontWeight.bold,
                      textAlign: TextAlign.start,
                    ),
                  ),
                  if (event.isFull)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: redColor,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: customText("COMPLET", fontSize: 10, color: whiteColor, fontWeight: FontWeight.bold),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: primaryColor),
                  const SizedBox(width: 8),
                  customText(DateHandler().finalDate(event.date), fontSize: 14, color: secondaryColor),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: primaryColor),
                  const SizedBox(width: 8),
                  customText(event.location, fontSize: 14, color: secondaryColor),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  customText(
                    "${event.remainingPlaces} places restantes",
                    fontSize: 14,
                    color: event.isFull ? redColor : greenColor,
                    fontWeight: FontWeight.w500,
                  ),
                  Icon(Icons.arrow_forward_ios, size: 16, color: secondaryColor),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
