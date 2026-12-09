import 'package:flutter/material.dart';

class TicketCard extends StatelessWidget {
  const TicketCard({super.key,required this.device,required this.id,required this.issue,required this.statusLabel});

  final String device;
  final String id;
  final String issue;
  final String statusLabel;

@override
  Widget build(BuildContext context) {
    return  Card(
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
               Text(device,style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              ),
               Text('ID: $id',style: TextStyle(
                fontSize: 12,
              ),
              ),
               Text(issue,style: TextStyle(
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
            child:  Text(statusLabel),
          ),
        ],
      ),
      ),
    );
  }



}