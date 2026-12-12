import 'screens/donor_registration.dart';
import 'data/ajk_locations.dart';
import 'data/gb_locations.dart';
import 'data/islamabad_locations.dart';
import 'data/balochistan_locations.dart';
import 'data/kp_locations.dart';
import 'data/sindh_locations.dart';
import 'data/punjab_locations.dart';
import 'data/pakistan_locations.dart';
import 'package:flutter/material.dart';

void main() => runApp(const BloodHelpApp());

class BloodHelpApp extends StatefulWidget {
  const BloodHelpApp({super.key});

  @override
  State<BloodHelpApp> createState() => _BloodHelpAppState();
}

class _BloodHelpAppState extends State<BloodHelpApp> {
  bool urdu = true;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Blood Help Pakistan',
    theme: ThemeData(
      useMaterial3: true,
      colorSchemeSeed: const Color(0xFFC81020),
      scaffoldBackgroundColor: const Color(0xFFF8F9FB),
    ),
    home: HomePage(urdu: urdu, onLanguage: () => setState(() => urdu = !urdu)),
  );
}

class HomePage extends StatefulWidget {
  final bool urdu;
  final VoidCallback onLanguage;

  const HomePage({super.key, required this.urdu, required this.onLanguage});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? province, district, tehsil, blood;
  int selectedTab = 0;

  final provinces = PakistanLocations.provinces;
  final districts = PakistanLocations.districts;
  final tehsils = PakistanLocations.tehsils;

  String translateLocation(String name) {
    if (widget.urdu) {
      if (name == 'Azad Jammu & Kashmir') {
        return AjkLocations.translate(name, true);
      }
      if (province == 'Azad Jammu & Kashmir') {
        final translated = AjkLocations.translate(name, true);
        if (translated != name) return translated;
      }
    }

    if (widget.urdu) {
      if (name == 'Gilgit-Baltistan') {
        return 'گلگت بلتستان';
      }
      if (province == 'Gilgit-Baltistan') {
        final translated = GbLocations.translate(name, true);
        if (translated != name) return translated;
      }
    }

    if (widget.urdu && name == 'Islamabad') {
      return IslamabadLocations.translate(name, true);
    }

    if (widget.urdu) {
      if (name == 'Balochistan') {
        return 'بلوچستان';
      }
      if (province == 'Balochistan') {
        final translated = BalochistanLocations.translate(name, true);
        if (translated != name) return translated;
      }
    }

    if (!widget.urdu) return name;

    const regions = <String, String>{
      'Punjab': 'پنجاب',
      'Sindh': 'سندھ',
      'Khyber Pakhtunkhwa': 'خیبر پختونخوا',
      'Balochistan': 'بلوچستان',
      'Islamabad': 'اسلام آباد',
      'Gilgit-Baltistan': 'گلگت بلتستان',
      'Azad Jammu & Kashmir': 'آزاد جموں و کشمیر',
    };

    if (regions.containsKey(name)) {
      return regions[name]!;
    }

    switch (province) {
      case 'Punjab':
        return PunjabLocations.translate(name, true);
      case 'Sindh':
        return SindhLocations.translate(name, true);
      case 'Khyber Pakhtunkhwa':
        return KpLocations.translate(name, true);
      default:
        return name;
    }
  }

  String tr(String en, String ur) => widget.urdu ? ur : en;

  void notice(String en, String ur) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(tr(en, ur))));
  }

  void openFeature(String en, String ur) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(
            title: Text(tr(en, ur)),
            backgroundColor: const Color(0xFFC81020),
            foregroundColor: Colors.white,
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.construction_rounded,
                    size: 65,
                    color: Color(0xFFC81020),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    tr(en, ur),
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    tr(
                      'This feature will be connected in the next development phase.',
                      'یہ فیچر اگلے مرحلے میں مکمل کیا جائے گا۔',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget actionCard(
    IconData icon,
    String en,
    String ur,
    Color color,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 19, horizontal: 8),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            children: [
              Icon(icon, color: Colors.white, size: 36),
              const SizedBox(height: 8),
              Text(
                tr(en, ur),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget smallCard(IconData icon, String en, String ur, Color color) {
    return Expanded(
      child: InkWell(
        onTap: () => openFeature(en, ur),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: 112,
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE7E7EB)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(height: 9),
              Text(
                tr(en, ur),
                textAlign: TextAlign.center,
                maxLines: 2,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget dropdown(
    String label,
    String? value,
    List<String> items,
    ValueChanged<String?> change,
  ) {
    return DropdownButtonFormField<String>(
      key: ValueKey('$label-$value'),
      initialValue: items.contains(value) ? value : null,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
      ),
      items: items.map((e) {
        return DropdownMenuItem(
          value: e,
          child: Text(
            translateLocation(e),
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13),
          ),
        );
      }).toList(),
      onChanged: change,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFB90012),
        foregroundColor: Colors.white,
        title: const Text(
          'Blood Help Pakistan',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: widget.onLanguage,
            child: Text(
              widget.urdu ? 'English' : 'اردو',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            onPressed: () => openFeature('Notifications', 'اطلاعات'),
            icon: const Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(15),
          children: [
            Container(
              padding: const EdgeInsets.all(23),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFCB0D20), Color(0xFF850011)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.volunteer_activism,
                    color: Colors.white,
                    size: 58,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    tr(
                      'Donate Blood, Save Lives',
                      'خون کا عطیہ، زندگی کا تحفہ',
                    ),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tr(
                      'A free blood donation network for all Pakistan',
                      'پورے پاکستان کے لیے مفت بلڈ ڈونیشن نیٹ ورک',
                    ),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                actionCard(
                  Icons.bloodtype,
                  'Donate Blood',
                  'خون عطیہ کریں',
                  const Color(0xFFC81020),
                  () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => DonorRegistrationPage(urdu: widget.urdu),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                actionCard(
                  Icons.medical_services,
                  'Request Blood',
                  'خون کی درخواست',
                  const Color(0xFF087A42),
                  () => openFeature('Request Blood', 'خون کی درخواست'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                smallCard(
                  Icons.search,
                  'Find Donor',
                  'ڈونر تلاش کریں',
                  Colors.purple,
                ),
                const SizedBox(width: 8),
                smallCard(
                  Icons.people,
                  'Nearby Donors',
                  'قریبی ڈونرز',
                  Colors.blue,
                ),
                const SizedBox(width: 8),
                smallCard(
                  Icons.local_hospital,
                  'Hospitals',
                  'ہسپتال',
                  Colors.deepOrange,
                ),
                const SizedBox(width: 8),
                smallCard(
                  Icons.assignment,
                  'My Requests',
                  'میری درخواستیں',
                  Colors.pink,
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    tr('Find Donor Quickly', 'فوری ڈونر تلاش کریں'),
                    style: const TextStyle(
                      color: Color(0xFFB90012),
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  dropdown(
                    tr('Province / Region', 'صوبہ / علاقہ'),
                    province,
                    provinces,
                    (v) => setState(() {
                      province = v;
                      district = null;
                      tehsil = null;
                    }),
                  ),
                  const SizedBox(height: 10),
                  dropdown(
                    tr('District', 'ضلع'),
                    district,
                    districts[province] ?? [],
                    (v) => setState(() {
                      district = v;
                      tehsil = null;
                    }),
                  ),
                  const SizedBox(height: 10),
                  dropdown(
                    tr('Tehsil', 'تحصیل'),
                    tehsil,
                    province == 'Balochistan'
                        ? (BalochistanLocations.tehsils[district] ?? [])
                        : (province == 'Gilgit-Baltistan'
                              ? (GbLocations.tehsils[district] ?? [])
                              : (tehsils[district] ?? [])),
                    (v) => setState(() => tehsil = v),
                  ),
                  const SizedBox(height: 10),
                  dropdown(
                    tr('Blood Group', 'بلڈ گروپ'),
                    blood,
                    ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'],
                    (v) => setState(() => blood = v),
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFC81020),
                      padding: const EdgeInsets.all(14),
                    ),
                    onPressed: () {
                      if (province == null ||
                          district == null ||
                          blood == null) {
                        notice(
                          'Please select province, district and blood group.',
                          'صوبہ، ضلع اور بلڈ گروپ منتخب کریں۔',
                        );
                      } else {
                        notice(
                          'Live donor search will be enabled after database setup.',
                          'ڈیٹابیس بننے کے بعد اصل ڈونرز کی تلاش فعال ہوگی۔',
                        );
                      }
                    },
                    icon: const Icon(Icons.search),
                    label: Text(tr('Search Donors', 'ڈونرز تلاش کریں')),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tr(
                      'Select your location and blood group.',
                      'اپنا علاقہ اور بلڈ گروپ منتخب کریں۔',
                    ),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.emergency,
                  color: Colors.red,
                  size: 32,
                ),
                title: Text(
                  tr('Emergency Blood Requests', 'خون کی فوری درخواستیں'),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () =>
                    openFeature('Emergency Requests', 'فوری درخواستیں'),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                tr(
                  '100% Free • Safe • Community Driven',
                  'مکمل مفت • محفوظ • خدمتِ انسانیت',
                ),
                style: const TextStyle(
                  color: Color(0xFF087A42),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (index) {
          if (index == 0) {
            setState(() => selectedTab = 0);
          } else {
            openFeature(
              ['Home', 'Donors', 'New Request', 'History', 'Profile'][index],
              ['ہوم', 'ڈونرز', 'نئی درخواست', 'ریکارڈ', 'پروفائل'][index],
            );
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: tr('Home', 'ہوم'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.people_outline),
            label: tr('Donors', 'ڈونرز'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.add_circle_outline),
            label: tr('Request', 'درخواست'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.history),
            label: tr('History', 'ریکارڈ'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            label: tr('Profile', 'پروفائل'),
          ),
        ],
      ),
    );
  }
}
