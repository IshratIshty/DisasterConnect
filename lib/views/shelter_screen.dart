import 'package:flutter/material.dart';

class ShelterScreen extends StatelessWidget {
  const ShelterScreen({Key? key}) : super(key: key);


  final List<Map<String, dynamic>> shelters = const [
    {
      'name': 'সরকারি পাইলট উচ্চ বিদ্যালয় সাইক্লোন সেন্টার',
      'location': 'সদর রোড, পটুয়াখালী',
      'capacity': 'ধারণক্ষমতা: ১,৫০০ জন',
      'distance': '২.৫ কিমি দূরে',
      'facilities': 'খাবার পানি, মেডিকেল টিম ও স্যানিটেশন উপলব্ধ',
      'status': 'খোলা আছে',
    },
    {
      'name': 'উপজেলা মডেল মসজিদ ও ইমার্জেন্সি শেল্টার',
      'location': 'কালাইকোট, খুলনা',
      'capacity': 'ধারণক্ষমতা: ৮০০ জন',
      'distance': '৪.০ কিমি দূরে',
      'facilities': 'নিরাপদ ছাদ ও প্রাথমিক চিকিৎসার ব্যবস্থা',
      'status': 'খোলা আছে',
    },
    {
      'name': 'আশ্রয়ণ প্রকল্প কমিউনিটি হল',
      'location': 'চর কুকরি মুকরি, ভোলা',
      'capacity': 'ধারণক্ষমতা: ২,০০০ জন',
      'distance': '৬.১ কিমি দূরে',
      'facilities': 'শুকনো খাবার ও পর্যাপ্ত পানির ব্যবস্থা',
      'status': 'সতর্কতা: আংশিক পূর্ণ',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('নিকটস্থ সাইক্লোন ও ফ্লাড শেল্টার'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC0392B),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [

          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.blue.shade50,
            child: Row(
              children: const [
                Icon(Icons.my_location, color: Colors.blue),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'আপনার আশেপাশের নিরাপদ আশ্রয়কেন্দ্রগুলো নিচে দেখানো হলো।',
                    style: TextStyle(fontSize: 13, color: Colors.blueAccent),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: shelters.length,
              itemBuilder: (context, index) {
                final shelter = shelters[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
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
                                shelter['name'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Color(0xFF2C3E50),
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: shelter['status'].contains('খোলা')
                                    ? Colors.green.shade100
                                    : Colors.orange.shade100,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                shelter['status'],
                                style: TextStyle(
                                  color: shelter['status'].contains('খোলা')
                                      ? Colors.green.shade800
                                      : Colors.orange.shade800,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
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
                              shelter['location'],
                              style: const TextStyle(fontSize: 14, color: Colors.black87),
                            ),
                            const Spacer(),
                            Text(
                              shelter['distance'],
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                        const Divider(height: 16),
                        Row(
                          children: [
                            const Icon(Icons.people, size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              shelter['capacity'],
                              style: const TextStyle(fontSize: 13, color: Colors.black54),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.medical_services, size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                shelter['facilities'],
                                style: const TextStyle(fontSize: 13, color: Colors.black54),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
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