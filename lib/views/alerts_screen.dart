import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> alerts = const [
    {
      'title': 'সতর্কবার্তা: প্রবল ঘূর্ণিঝড় ঝুঁকি',
      'region': 'উপকূলীয় অঞ্চল (বরিশাল, পটুয়াখালী, ভোলা)',
      'signal': 'মহাবিপদ সংকেত ৭',
      'time': 'আজ, সকাল ১০:০০ টা',
      'severity': 'high',
    },
    {
      'title': 'বন্যা পূর্বাভাস অ্যালার্ট',
      'region': 'সিলেট ও সুনামগঞ্জ অববাহিকা',
      'signal': 'প্লাবনের আশঙ্কা',
      'time': 'আজ, দুপুর ১২:৩০ টা',
      'severity': 'medium',
    },
    {
      'title': 'কালবৈশাখী ও বজ্রবৃষ্টি সতর্কতা',
      'region': 'রংপুর ও ময়মনসিংহ বিভাগ',
      'signal': 'সতর্কতা সংকেত ২',
      'time': 'গতকাল, বিকেল ০৪:০০ টা',
      'severity': 'low',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('দুর্যোগ ও বিপদ সংকেত অ্যালার্ট'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC0392B),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: alerts.length,
        itemBuilder: (context, index) {
          final alert = alerts[index];
          final severity = alert['severity'];


          Color cardColor;
          Color badgeColor;
          if (severity == 'high') {
            cardColor = Colors.red.shade50;
            badgeColor = Colors.red;
          } else if (severity == 'medium') {
            cardColor = Colors.orange.shade50;
            badgeColor = Colors.orange.shade800;
          } else {
            cardColor = Colors.amber.shade50;
            badgeColor = Colors.amber.shade800;
          }

          return Card(
            elevation: 3,
            color: cardColor,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: badgeColor.withOpacity(0.4), width: 1),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          alert['title'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: badgeColor,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: badgeColor,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          alert['signal'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        alert['region'],
                        style: const TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Icon(Icons.access_time, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        alert['time'],
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}