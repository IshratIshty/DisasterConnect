import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;


import 'views/home_screen.dart';
import 'views/alerts_screen.dart';
import 'views/emergency_contacts_screen.dart';
import 'views/offline_guide_screen.dart';
import 'views/shelter_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DisasterConnectApp());
}


class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('disaster_connect.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute("ALTER TABLE users ADD COLUMN role TEXT DEFAULT 'User'");
        }
      },
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        
        phone TEXT,
        region TEXT,
        password TEXT,
        role TEXT
      )
    ''');
  }

  Future<int> insertUser(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('users', row);
  }

  Future<Map<String, dynamic>?> checkUser(String phone, String password) async {
    final db = await instance.database;
    final result = await db.query(
      'users',
      where: 'phone = ? AND password = ?',
      whereArgs: [phone, password],
    );
    if (result.isNotEmpty) {
      return result.first;
    }
    return null;
  }
}

class DisasterConnectApp extends StatelessWidget {
  const DisasterConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DisasterConnect Bangladesh',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: const Color(0xFFF7F9FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFC0392B),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const LoginScreen(),
    );
  }
}


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundColor: Color(0xFFC0392B),
                child: Icon(Icons.security, size: 45, color: Colors.white),
              ),
              const SizedBox(height: 16),
              const Text(
                'DisasterConnect',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC0392B),
                ),
              ),
              const Text(
                'দুর্যোগ ব্যবস্থাপনা অ্যাপ',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 32),
              TextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'মোবাইল নম্বর',
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'পাসওয়ার্ড',
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC0392B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () async {
                    String phone = phoneController.text.trim();
                    String password = passwordController.text.trim();

                    if (phone.isNotEmpty && password.isNotEmpty) {
                      var user = await DatabaseHelper.instance.checkUser(phone, password);

                      if (user != null) {
                        String userRole = user['role'] ?? 'User';

                        if (context.mounted) {
                          if (userRole == 'Admin') {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
                            );
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(builder: (context) => const HomeScreen()),
                            );
                          }
                        }
                      } else {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('মোবাইল নম্বর বা পাসওয়ার্ড ভুল!')),
                          );
                        }
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('দয়া করে সব ফিল্ড পূরণ করুন')),
                      );
                    }
                  },
                  child: const Text('লগইন করুন', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('একাউন্ট নেই?'),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUpScreen()),
                      );
                    },
                    child: const Text(
                      'সাইন আপ করুন',
                      style: TextStyle(color: Color(0xFFC0392B), fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================= 2. SIGN UP SCREEN =================
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController nameController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();
  final TextEditingController regionController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String selectedRole = 'User';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('নতুন একাউন্ট তৈরি করুন'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC0392B),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              'তথ্য দিয়ে সাইন আপ সম্পন্ন করুন',
              style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: '১. পূর্ণ নাম (Full Name)',
                prefixIcon: const Icon(Icons.person),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: '৩. মোবাইল নম্বর (Phone Number)',
                prefixIcon: const Icon(Icons.phone),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: regionController,
              decoration: InputDecoration(
                labelText: '৪. জেলা / কাজের অঞ্চল (District/Region)',
                prefixIcon: const Icon(Icons.location_on),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: '৫. পাসওয়ার্ড (Password)',
                prefixIcon: const Icon(Icons.lock),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              value: selectedRole,
              decoration: InputDecoration(
                labelText: '৬. একাউন্টের ধরণ (Role)',
                prefixIcon: const Icon(Icons.admin_panel_settings),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              items: ['User', 'Admin'].map((String role) {
                return DropdownMenuItem(
                  value: role,
                  child: Text(role == 'User' ? 'সাধারণ ইউজার (User)' : 'অ্যাডমিন (Admin)'),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedRole = newValue!;
                });
              },
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC0392B),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () async {
                  if (nameController.text.isNotEmpty && phoneController.text.isNotEmpty) {
                    try {
                      await DatabaseHelper.instance.insertUser({
                        'name': nameController.text.trim(),

                        'phone': phoneController.text.trim(),
                        'region': regionController.text.trim(),
                        'password': passwordController.text.trim(),
                        'role': selectedRole,
                      });

                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('নিবন্ধন সফল হয়েছে! অনুগ্রহ করে এবার লগইন করুন।'),
                            backgroundColor: Colors.green,
                          ),
                        );

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => const LoginScreen()),
                              (route) => false,
                        );
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('ত্রুটি হয়েছে: $e')),
                        );
                      }
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('দয়া করে সব ফিল্ড পূরণ করুন')),
                    );
                  }
                },
                child: const Text('নিবন্ধন সম্পন্ন করুন', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DisasterConnect - Admin Board'),
        centerTitle: true,
        backgroundColor: const Color(0xFF2C3E50),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'লগ আউট',
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'স্বাগতম, অ্যাডমিন প্যানেল!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50)),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildAdminCard(context, 'Manage Reports', Icons.report_problem, Colors.orange, () {}),
                  _buildAdminCard(
                    context,
                    'Verify Missing Persons',
                    Icons.person_search,
                    Colors.blue,
                        () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MissingPersonScreen(userRole: 'Admin'),
                        ),
                      );
                    },
                  ),
                  _buildAdminCard(context, 'Broadcast Alerts', Icons.campaign, Colors.red, () {}),
                  _buildAdminCard(context, 'Manage Users', Icons.group, Colors.green, () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xFF2C3E50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class MissingPersonDatabase {
  static final MissingPersonDatabase instance = MissingPersonDatabase._init();
  static Database? _database;

  MissingPersonDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('missing_persons.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE missing_persons (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        lastSeen TEXT,
        contact TEXT,
        status TEXT
      )
    ''');
  }

  Future<int> insertPerson(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert('missing_persons', row);
  }

  Future<List<Map<String, dynamic>>> getPersons() async {
    final db = await instance.database;
    return await db.query('missing_persons', orderBy: 'id DESC');
  }

  Future<int> updateStatus(int id, String status) async {
    final db = await instance.database;
    return await db.update(
      'missing_persons',
      {'status': status},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}

class MissingPersonScreen extends StatefulWidget {
  final String userRole;

  const MissingPersonScreen({super.key, this.userRole = 'User'});

  @override
  State<MissingPersonScreen> createState() => _MissingPersonScreenState();
}

class _MissingPersonScreenState extends State<MissingPersonScreen> {
  List<Map<String, dynamic>> _missingPersons = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _refreshData() async {
    final data = await MissingPersonDatabase.instance.getPersons();
    setState(() {
      _missingPersons = data;
      _isLoading = false;
    });
  }

  void _showAddReportDialog() {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController locationController = TextEditingController();
    final TextEditingController contactController = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('নিখোঁজ ব্যক্তির তথ্য দিন'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'নাম ও বয়স'),
                ),
                TextField(
                  controller: locationController,
                  decoration: const InputDecoration(labelText: 'শেষ কোথায় দেখা গেছে'),
                ),
                TextField(
                  controller: contactController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'যোগাযোগের নম্বর'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('বাতিল'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFC0392B),
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                if (nameController.text.isNotEmpty &&
                    locationController.text.isNotEmpty) {
                  await MissingPersonDatabase.instance.insertPerson({
                    'name': nameController.text.trim(),
                    'lastSeen': locationController.text.trim(),
                    'contact': contactController.text.trim(),
                    'status': 'নিখোঁজ',
                  });

                  if (dialogContext.mounted) {
                    Navigator.pop(dialogContext);
                  }
                  _refreshData();
                }
              },
              child: const Text('পোস্ট করুন'),
            ),
          ],
        );
      },
    );
  }

  void _toggleStatus(int id, String currentStatus) async {
    if (widget.userRole != 'Admin') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('শুধুমাত্র অ্যাডমিন স্ট্যাটাস পরিবর্তন করতে পারবেন!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    String newStatus =
    currentStatus == 'নিখোঁজ' ? 'খুঁজে পাওয়া গেছে' : 'নিখোঁজ';

    await MissingPersonDatabase.instance.updateStatus(id, newStatus);
    _refreshData();
  }

  @override
  Widget build(BuildContext context) {
    bool isAdmin = widget.userRole == 'Admin';

    return Scaffold(
      appBar: AppBar(
        title: Text(isAdmin ? 'নিখোঁজ ব্যক্তি সন্ধান (অ্যাডমিন প্যানেল)' : 'নিখোঁজ ব্যক্তি সন্ধান'),
        centerTitle: true,
        backgroundColor: const Color(0xFFC0392B),
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _missingPersons.isEmpty
          ? const Center(
        child: Text('কোনো তথ্য পাওয়া যায়নি। রিপোর্ট করুন।'),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _missingPersons.length,
        itemBuilder: (context, index) {
          final person = _missingPersons[index];
          final int id = person['id'];

          String status = person['status'] ?? 'নিখোঁজ';
          bool isFound = status == 'খুঁজে পাওয়া গেছে';

          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: isFound ? Colors.green : Colors.purple,
                child: Icon(
                  isFound ? Icons.check : Icons.person_search,
                  color: Colors.white,
                ),
              ),
              title: Text(
                person['name'] ?? '',
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text('শেষ অবস্থান: ${person['lastSeen'] ?? ''}'),
                  const SizedBox(height: 2),
                  Text('যোগাযোগ: ${person['contact'] ?? ''}',
                      style: const TextStyle(color: Colors.grey)),
                  if (!isAdmin) ...[
                    const SizedBox(height: 4),
                    const Text(
                      '(স্ট্যাটাস পরিবর্তনের অনুমতি কেবল অ্যাডমিনের রয়েছে)',
                      style: TextStyle(fontSize: 10, color: Colors.redAccent),
                    ),
                  ]
                ],
              ),
              trailing: InkWell(
                onTap: () => _toggleStatus(id, status),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isFound
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: isFound
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddReportDialog,
        backgroundColor: const Color(0xFFC0392B),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('রিপোর্ট করুন'),
      ),
    );
  }
}