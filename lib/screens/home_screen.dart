import 'package:flutter/material.dart';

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
              Card(
                color: Colors.white,
                margin: EdgeInsets.zero,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: Padding(padding: EdgeInsets.all(16), child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 4,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Color(0xFF00695C),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    SizedBox(
                      width:12,
                    ),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Lenovo Ideapad',style: TextStyle(
                         fontSize: 16,
                         fontWeight: FontWeight.bold,
                        ),
                        ),
                        const Text('ID: QD-001',style: TextStyle(
                          fontSize: 12,
                        ),
                        ),
                        const Text('Fan makes a loud noise',style: TextStyle(
                          fontSize: 14,
                        ),
                        ),
                      ],
                    ),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD9F0EC),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text('Received'),
                    ),
                  ],
                ),
                ),

              ),
            ],
        ),
        ),
      ),
    );
  }
}
