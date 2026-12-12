import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/pakistan_locations.dart';
import '../data/punjab_locations.dart';
import '../data/sindh_locations.dart';
import '../data/kp_locations.dart';
import '../data/balochistan_locations.dart';
import '../data/islamabad_locations.dart';
import '../data/gb_locations.dart';
import '../data/ajk_locations.dart';

class DonorRegistrationPage extends StatefulWidget {
  final bool urdu;

  const DonorRegistrationPage({super.key, required this.urdu});

  @override
  State<DonorRegistrationPage> createState() => _DonorRegistrationPageState();
}

class _DonorRegistrationPageState extends State<DonorRegistrationPage> {
  final formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final phone = TextEditingController();
  final age = TextEditingController();

  String? province;
  String? district;
  String? tehsil;
  String? bloodGroup;

  DateTime? lastDonation;

  bool available = true;
  bool consent = false;

  static const red = Color(0xFFB90012);

  final groups = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

  String tr(String en, String ur) => widget.urdu ? ur : en;

  String locationName(String value) {
    if (!widget.urdu) return value;

    const regions = {
      'Punjab': 'پنجاب',
      'Sindh': 'سندھ',
      'Khyber Pakhtunkhwa': 'خیبر پختونخوا',
      'Balochistan': 'بلوچستان',
      'Islamabad': 'اسلام آباد',
      'Gilgit-Baltistan': 'گلگت بلتستان',
      'Azad Jammu & Kashmir': 'آزاد جموں و کشمیر',
    };

    if (regions.containsKey(value)) {
      return regions[value]!;
    }

    switch (province) {
      case 'Punjab':
        return PunjabLocations.translate(value, true);
      case 'Sindh':
        return SindhLocations.translate(value, true);
      case 'Khyber Pakhtunkhwa':
        return KpLocations.translate(value, true);
      case 'Balochistan':
        return BalochistanLocations.translate(value, true);
      case 'Islamabad':
        return IslamabadLocations.translate(value, true);
      case 'Gilgit-Baltistan':
        return GbLocations.translate(value, true);
      case 'Azad Jammu & Kashmir':
        return AjkLocations.translate(value, true);
      default:
        return value;
    }
  }

  InputDecoration decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: red),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  Widget field(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool numeric = false,
    int? maxLength,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: numeric ? TextInputType.number : TextInputType.name,
        maxLength: maxLength,
        inputFormatters: numeric
            ? [FilteringTextInputFormatter.digitsOnly]
            : null,
        decoration: decoration(label, icon),
        validator:
            validator ??
            (value) {
              if (value == null || value.trim().isEmpty) {
                return tr('Required field', 'یہ معلومات ضروری ہیں');
              }
              return null;
            },
      ),
    );
  }

  Widget dropdown(
    String label,
    String? value,
    List<String> items,
    IconData icon,
    ValueChanged<String?> change,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DropdownButtonFormField<String>(
        key: ValueKey('$label-$value'),
        initialValue: items.contains(value) ? value : null,
        isExpanded: true,
        decoration: decoration(label, icon),
        items: items.map((item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(locationName(item), overflow: TextOverflow.ellipsis),
          );
        }).toList(),
        onChanged: items.isEmpty ? null : change,
        validator: (value) =>
            value == null ? tr('Please select', 'براہ کرم منتخب کریں') : null,
      ),
    );
  }

  Future<void> selectDate() async {
    final now = DateTime.now();

    final selected = await showDatePicker(
      context: context,
      initialDate: lastDonation ?? now,
      firstDate: DateTime(1980),
      lastDate: now,
    );

    if (!mounted) return;

    if (selected != null) {
      setState(() => lastDonation = selected);
    }
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;

    if (!consent) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            tr('Please provide consent.', 'براہ کرم اپنی رضامندی دیں۔'),
          ),
        ),
      );
      return;
    }

    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 56),
        title: Text(tr('Form validated', 'فارم کی جانچ مکمل')),
        content: Text(
          tr(
            'Your form is ready. Online registration is not connected yet. No data has been saved.',
            'آپ کا فارم تیار ہے۔ آن لائن رجسٹریشن ابھی منسلک نہیں۔ معلومات محفوظ نہیں ہوئیں۔',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(tr('OK', 'ٹھیک ہے')),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    age.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: widget.urdu ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7F9),
        appBar: AppBar(
          backgroundColor: red,
          foregroundColor: Colors.white,
          title: Text(tr('Donor Registration', 'ڈونر رجسٹریشن')),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.bloodtype,
                          color: Colors.white,
                          size: 55,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          tr('Become a Blood Donor', 'خون عطیہ کرنے والے بنیں'),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          tr(
                            'Donate blood, save lives.',
                            'خون عطیہ کریں، زندگیاں بچائیں۔',
                          ),
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),

                  field(
                    name,
                    tr('Full Name', 'مکمل نام'),
                    Icons.person_outline,
                  ),

                  field(
                    phone,
                    tr('Mobile Number', 'موبائل نمبر'),
                    Icons.phone_android,
                    numeric: true,
                    maxLength: 11,
                    validator: (value) {
                      if (!RegExp(r'^03[0-9]{9}$').hasMatch(value ?? '')) {
                        return tr(
                          'Enter a valid 03XXXXXXXXX number',
                          'درست موبائل نمبر درج کریں',
                        );
                      }
                      return null;
                    },
                  ),

                  field(
                    age,
                    tr('Age', 'عمر'),
                    Icons.cake_outlined,
                    numeric: true,
                    maxLength: 2,
                    validator: (value) {
                      final years = int.tryParse(value ?? '');
                      if (years == null || years < 18 || years > 65) {
                        return tr(
                          'Age must be between 18 and 65',
                          'عمر 18 سے 65 سال کے درمیان ہونی چاہیے',
                        );
                      }
                      return null;
                    },
                  ),

                  dropdown(
                    tr('Blood Group', 'بلڈ گروپ'),
                    bloodGroup,
                    groups,
                    Icons.bloodtype_outlined,
                    (value) => setState(() => bloodGroup = value),
                  ),

                  dropdown(
                    tr('Province / Region', 'صوبہ / علاقہ'),
                    province,
                    PakistanLocations.provinces,
                    Icons.map_outlined,
                    (value) => setState(() {
                      province = value;
                      district = null;
                      tehsil = null;
                    }),
                  ),

                  dropdown(
                    tr('District', 'ضلع'),
                    district,
                    PakistanLocations.districts[province] ?? [],
                    Icons.location_city,
                    (value) => setState(() {
                      district = value;
                      tehsil = null;
                    }),
                  ),

                  dropdown(
                    tr('Tehsil', 'تحصیل'),
                    tehsil,
                    PakistanLocations.tehsils[district] ?? [],
                    Icons.location_on_outlined,
                    (value) => setState(() => tehsil = value),
                  ),

                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.calendar_month, color: red),
                      title: Text(
                        tr('Last Blood Donation', 'آخری مرتبہ خون کا عطیہ'),
                      ),
                      subtitle: Text(
                        lastDonation == null
                            ? tr(
                                'Optional - select date',
                                'اختیاری - تاریخ منتخب کریں',
                              )
                            : lastDonation!.toIso8601String().split('T').first,
                      ),
                      onTap: selectDate,
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  ),

                  Card(
                    child: SwitchListTile(
                      activeThumbColor: Colors.green,
                      title: Text(
                        tr(
                          'Available for donation',
                          'خون عطیہ کرنے کے لیے دستیاب',
                        ),
                      ),
                      value: available,
                      onChanged: (value) => setState(() => available = value),
                    ),
                  ),

                  CheckboxListTile(
                    controlAffinity: ListTileControlAffinity.leading,
                    activeColor: red,
                    value: consent,
                    title: Text(
                      tr(
                        'I voluntarily consent to donor registration. My phone number must not be published without separate permission.',
                        'میں اپنی مرضی سے ڈونر رجسٹریشن کی رضامندی دیتا ہوں۔ میری الگ اجازت کے بغیر میرا موبائل نمبر عوامی نہ کیا جائے۔',
                      ),
                    ),
                    onChanged: (value) =>
                        setState(() => consent = value ?? false),
                  ),

                  Text(
                    tr(
                      'Donation eligibility must be confirmed by medical staff.',
                      'خون عطیہ کرنے کی اہلیت کا فیصلہ طبی عملہ کرے گا۔',
                    ),
                  ),

                  const SizedBox(height: 18),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: red,
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: submit,
                    icon: const Icon(Icons.person_add),
                    label: Text(
                      tr('Validate Registration', 'رجسٹریشن فارم کی جانچ کریں'),
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
