import 'package:flutter/material.dart';
import 'package:queuedesk/widgets/ticket_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F7),
      appBar: AppBar(title: const Text('QueueDesk')),
      body: SafeArea(
        child: Padding(padding: const EdgeInsets.all(24), child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Repair tickets',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 16,
              ),
             const TicketCard(device: 'IPhone 13', id: 'QD-001', issue: 'Fan makes a loud noise', statusLabel: 'Received'),
            ],
        ),
        ),
      ),
    );
  }
}
