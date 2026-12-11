class AjkLocations {
  static const data = <String, Map<String, String>>{
    "Muzaffarabad|مظفرآباد": {
      "Muzaffarabad": "مظفرآباد",
      "Patika (Naseerabad)": "پٹہکہ (نصیرآباد)",
    },
    "Jhelum Valley|جہلم ویلی": {
      "Hattian Bala": "ہٹیاں بالا",
      "Chikar": "چکار",
      "Leepa": "لیپہ",
    },
    "Neelum|نیلم": {"Athmuqam": "آٹھ مقام", "Sharda": "شاردا"},
    "Bagh|باغ": {"Bagh": "باغ", "Harigehl": "ہری گہل", "Dhirkot": "دھیرکوٹ"},
    "Haveli|حویلی": {
      "Haveli": "حویلی",
      "Khurshidabad": "خورشید آباد",
      "Mumtazabad": "ممتاز آباد",
    },
    "Sudhnoti|سدھنوتی": {
      "Pallandri": "پلندری",
      "Mong": "منگ",
      "Trarkhal": "تراڑ کھل",
      "Baloch": "بلوچ",
    },
    "Poonch|پونچھ": {
      "Rawalakot": "راولاکوٹ",
      "Thorar": "تھوراڑ",
      "Hajira": "ہجیرہ",
      "Abbaspur": "عباس پور",
    },
    "Mirpur|میرپور": {"Mirpur": "میرپور", "Dadyal": "ڈڈیال"},
    "Bhimber|بھمبر": {
      "Bhimber": "بھمبر",
      "Samahni": "سماہنی",
      "Barnala": "برنالہ",
    },
    "Kotli|کوٹلی": {
      "Kotli": "کوٹلی",
      "Sehnsa": "سہنسہ",
      "Fatehpur": "فتح پور",
      "Charhoi": "چڑہوئی",
      "Duliah Jattan": "دولیا جٹاں",
      "Khuiratta": "کھوئی رٹہ",
    },
  };

  static final List<String> districts =
      data.keys.map((k) => k.split('|').first).toList()..sort();

  static final Map<String, List<String>> tehsils = {
    for (final e in data.entries)
      e.key.split('|').first: e.value.keys.toList()..sort(),
  };

  static final Map<String, String> urduNames = {
    'Azad Jammu & Kashmir': 'آزاد جموں و کشمیر',
    for (final e in data.entries) e.key.split('|').first: e.key.split('|').last,
    for (final e in data.entries) ...e.value,
  };

  static String translate(String name, bool urdu) =>
      urdu ? (urduNames[name] ?? name) : name;
}
