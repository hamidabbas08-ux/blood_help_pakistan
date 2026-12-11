class IslamabadLocations {
  static const List<String> districts = ['Islamabad'];

  static const Map<String, List<String>> tehsils = {
    'Islamabad': ['Islamabad'],
  };

  static const Map<String, String> urduNames = {'Islamabad': 'اسلام آباد'};

  static String translate(String name, bool urdu) {
    return urdu ? (urduNames[name] ?? name) : name;
  }
}
