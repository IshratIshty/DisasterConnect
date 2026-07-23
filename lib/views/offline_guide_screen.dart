import 'package:flutter/material.dart';

class OfflineGuideScreen extends StatelessWidget {
  const OfflineGuideScreen({Key? key}) : super(key: key);

  final List<Map<String, String>> guides = const [
    {
      'title': 'বন্যার প্রস্তুতি ও করণীয়',
      'category': 'দুর্যোগপূর্ব প্রস্তুতি',
      'details': '১. গুরুত্বপূর্ণ কাগজপত্র ও ওষুধ পলিথিনে মুড়ে নিরাপদ স্থানে রাখুন।\n২. শুকনো খাবার ও খাওয়ার পানি সংরক্ষণ করুন।\n৩. উঁচু স্থানে বা শেল্টারে যাওয়ার প্রস্তুতি নিন।',
    },
    {
      'title': 'ঘূর্ণিঝড় মহাবিপদ সংকেতে করণীয়',
      'category': 'ঝড়কালীন সুরক্ষা',
      'details': '১. পাকা বা নিরাপদ আশ্রয়কেন্দ্রে চলে যান।\n২. ঘরের জানালার কাচ থেকে দূরে থাকুন।\n৩. গবাদিপশু উন্মুক্ত রাখুন যাতে তারা নিজেরা বাঁচতে পারে।',
    },
    {
      'title': 'প্রাথমিক চিকিৎসা (First Aid)',
      'category': 'জরুরি চিকিৎসা',
      'details': '১. কেটে গেলে পরিষ্কার পানি ও অ্যান্টিসেপটিক দিয়ে ধুয়ে ব্যান্ডেজ করুন।\n২. পানিতে ডুবে গেলে রোগীকে উপুড় করে পেটে চাপ দিয়ে পানি বের করার পর কৃত্রিম শ্বাস দিন।\n৩. সাপে কাটলে ওঝার পেছনে সময় না নষ্ট করে দ্রুত হাসপাতালে নিন।',
    },
    {
      'title': 'বিশুদ্ধ পানির সংকট মোকাবিলা',
      'category': 'বেঁচে থাকার টিপস',
      'details': '১. পানি ফুটিয়ে পান করুন (সম্ভব না হলে ফিটকিরি বা ক্লোরিন ট্যাবলেট ব্যবহার করুন)।\n২. নলকূপের আশেপাশের পানি পরিষ্কার রাখুন।',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('অফলাইন ইমার্জেন্সি গাইড'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC0392B),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: guides.length,
        itemBuilder: (context, index) {
          final guide = guides[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ExpansionTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.green,
                child: Icon(Icons.menu_book, color: Colors.white),
              ),
              title: Text(
                guide['title']!,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Text(
                guide['category']!,
                style: TextStyle(color: Colors.green.shade700, fontSize: 13),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    guide['details']!,
                    style: const TextStyle(fontSize: 14, height: 1.5, color: Colors.black87),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}