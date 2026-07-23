import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyContactsScreen extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {'name': 'জাতীয় জরুরি সেবা', 'number': '999'},
    {'name': 'দুর্যোগ ব্যবস্থাপনা অধিদপ্তর', 'number': '1090'},
    {'name': 'ফায়ার সার্ভিস কন্ট্রোল রুম', 'number': '02223355555'},
    {'name': 'অ্যাম্বুলেন্স সার্ভিস', 'number': '19999'},
    {'name': 'রেড ক্রিসেন্ট বাংলাদেশ', 'number': '02223359407'},
    {'name': 'পুলিশ হেডকোয়ার্টার্স', 'number': '02223381954'},
  ];

  EmergencyContactsScreen({Key? key}) : super(key: key);

  Future<void> _makePhoneCall(String phoneNumber, BuildContext context) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('কল করা সম্ভব হচ্ছে না: $phoneNumber')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('ত্রুটি ঘটেছে: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('জরুরি হটলাইন নম্বর'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC0392B),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFC0392B),
                child: Icon(Icons.phone, color: Colors.white),
              ),
              title: Text(
                contact['name']!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Color(0xFF2C3E50),
                ),
              ),
              subtitle: Text(
                contact['number']!,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              trailing: ElevatedButton.icon(
                onPressed: () => _makePhoneCall(contact['number']!, context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                icon: const Icon(Icons.call, size: 16),
                label: const Text('কল করুন'),
              ),
            ),
          );
        },
      ),
    );
  }
}