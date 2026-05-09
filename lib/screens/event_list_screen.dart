import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/constants.dart';
import '../widgets/custom_widgets.dart';
import '../widgets/my_text_input_field.dart';
import '../controller/event_controller.dart';
import '../utils/date_handler.dart';
import 'event_detail_screen.dart';
import 'create_event_screen.dart';

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventController>().fetchEvents(isRefresh: true);
    });
    
    _scrollController.addListener(() {
      if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
        final controller = context.read<EventController>();
        if (controller.events.length < controller.totalCount && !controller.isLoading) {
          controller.fetchEvents(search: _searchController.text);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: customText("Événements", fontSize: 20, color: whiteColor, fontWeight: FontWeight.bold),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CreateEventScreen()),
              );
              if (result == true && mounted) {
                context.read<EventController>().fetchEvents(isRefresh: true);
              }
            },
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: MyTextInputField(
              controller: _searchController,
              hintText: "Rechercher un événement...",
              onChanged: (value) {
                context.read<EventController>().fetchEvents(search: value, isRefresh: true);
              },
            ),
          ),
          Expanded(
            child: Consumer<EventController>(
              builder: (context, controller, child) {
                if (controller.isLoading && controller.events.isEmpty) {
                  return loader();
                }
                
                if (controller.error.isNotEmpty && controller.events.isEmpty) {
                  return Center(child: customText(controller.error, fontSize: 16, color: redColor));
                }

                if (controller.events.isEmpty) {
                  return Center(child: customText("Aucun événement trouvé", fontSize: 16, color: secondaryColor));
                }

                return simpleRefreshIndicator(
                  onRefresh: () => controller.fetchEvents(search: _searchController.text, isRefresh: true),
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: controller.events.length + (controller.isLoading ? 1 : 0),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context, index) {
                      if (index == controller.events.length) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: loader(),
                        );
                      }
                      final event = controller.events[index];
                      return _buildEventCard(context, event);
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

  Widget _buildEventCard(BuildContext context, dynamic event) {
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
          if (result == true && context.mounted) {
            context.read<EventController>().fetchEvents(isRefresh: true);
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
                  const Icon(Icons.calendar_today, size: 16, color: primaryColor),
                  const SizedBox(width: 8),
                  customText(DateHandler().finalDate(event.date), fontSize: 14, color: secondaryColor),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 16, color: primaryColor),
                  const SizedBox(width: 8),
                  customText(event.location, fontSize: 14, color: secondaryColor),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  customText(
                    "${event.remainingPlaces} places restantes sur ${event.capacity}",
                    fontSize: 14,
                    color: event.isFull ? redColor : greenColor,
                    fontWeight: FontWeight.w500,
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 16, color: secondaryColor),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
