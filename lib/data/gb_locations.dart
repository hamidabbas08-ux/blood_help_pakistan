class GbLocations {
  static const data = <String, Map<String, String>>{
    "Astore|استور": {"Astore": "استور", "Shounter": "شونٹر"},
    "Diamer|دیامر": {
      "Chilas": "چلاس",
      "Babusar": "بابوسر",
      "Darel": "داریل",
      "Tangir": "تانگیر",
      "Goharabad": "گوہر آباد",
    },
    "Ghanche|گانچھے": {
      "Khaplu": "خپلو",
      "Daghoni": "داغونی",
      "Mashabrum": "مشہ بروم",
      "Chorbat": "چھوربٹ",
      "Keris": "کریس",
      "Haldi (Ghowari)": "ہلدی (غواری)",
    },
    "Ghizer|غذر": {
      "Punial": "پونیال",
      "Ishkoman": "اشکومن",
      "Gupis": "گوپس",
      "Yasin": "یاسین",
      "Phander": "پھنڈر",
    },
    "Gilgit|گلگت": {"Gilgit": "گلگت", "Danyor": "دنیور", "Jaglot": "جگلوٹ"},
    "Hunza|ہنزہ": {"Aliabad": "علی آباد", "Gojal": "گوجال", "Shinaki": "شناکی"},
    "Kharmang|کھرمنگ": {"Kharmang": "کھرمنگ"},
    "Nagar|نگر": {
      "Nagar-I": "نگر اول",
      "Sikandarabad Nagar-II": "سکندر آباد نگر دوم",
      "Chalt": "چھلت",
    },
    "Shigar|شگر": {"Shigar": "شگر", "Gulabpur": "گلاب پور"},
    "Skardu|سکردو": {
      "Skardu": "سکردو",
      "Gamba": "گمبہ",
      "Gultari": "گلتری",
      "Roundu": "روندو",
    },
  };

  static final List<String> districts =
      data.keys.map((key) => key.split('|').first).toList()..sort();

  static final Map<String, List<String>> tehsils = {
    for (final entry in data.entries)
      entry.key.split('|').first: entry.value.keys.toList()..sort(),
  };

  static final Map<String, String> urduNames = {
    'Gilgit-Baltistan': 'گلگت بلتستان',
    for (final entry in data.entries)
      entry.key.split('|').first: entry.key.split('|').last,
    for (final entry in data.entries) ...entry.value,
  };

  static String translate(String name, bool urdu) {
    return urdu ? (urduNames[name] ?? name) : name;
  }
}
