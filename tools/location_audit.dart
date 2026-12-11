// ignore_for_file: avoid_print

import 'package:blood_help_pakistan/data/pakistan_locations.dart';
import 'package:blood_help_pakistan/data/punjab_locations.dart';
import 'package:blood_help_pakistan/data/sindh_locations.dart';
import 'package:blood_help_pakistan/data/kp_locations.dart';
import 'package:blood_help_pakistan/data/balochistan_locations.dart';
import 'package:blood_help_pakistan/data/islamabad_locations.dart';
import 'package:blood_help_pakistan/data/gb_locations.dart';
import 'package:blood_help_pakistan/data/ajk_locations.dart';

void main() {
  final regions = [
    'Punjab',
    'Sindh',
    'Khyber Pakhtunkhwa',
    'Balochistan',
    'Islamabad',
    'Gilgit-Baltistan',
    'Azad Jammu & Kashmir',
  ];

  final districtMaps = <String, List<String>>{
    'Punjab': PunjabLocations.districts,
    'Sindh': SindhLocations.districts,
    'Khyber Pakhtunkhwa': KpLocations.districts,
    'Balochistan': BalochistanLocations.districts,
    'Islamabad': IslamabadLocations.districts,
    'Gilgit-Baltistan': GbLocations.districts,
    'Azad Jammu & Kashmir': AjkLocations.districts,
  };

  final tehsilMaps = <String, Map<String, List<String>>>{
    'Punjab': PunjabLocations.tehsils,
    'Sindh': SindhLocations.tehsils,
    'Khyber Pakhtunkhwa': KpLocations.tehsils,
    'Balochistan': BalochistanLocations.tehsils,
    'Islamabad': IslamabadLocations.tehsils,
    'Gilgit-Baltistan': GbLocations.tehsils,
    'Azad Jammu & Kashmir': AjkLocations.tehsils,
  };

  final translators = <String, String Function(String, bool)>{
    'Punjab': PunjabLocations.translate,
    'Sindh': SindhLocations.translate,
    'Khyber Pakhtunkhwa': KpLocations.translate,
    'Balochistan': BalochistanLocations.translate,
    'Islamabad': IslamabadLocations.translate,
    'Gilgit-Baltistan': GbLocations.translate,
    'Azad Jammu & Kashmir': AjkLocations.translate,
  };

  final problems = <String>[];
  final owners = <String, String>{};
  final urduPattern = RegExp(r'[\u0600-\u06FF]');

  int totalDistricts = 0;
  int totalTehsils = 0;
  int totalUrdu = 0;

  String normalize(String name) =>
      name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  void checkNames(List<String> names, String path) {
    final seen = <String>{};

    for (final name in names) {
      final key = normalize(name);

      if (key.isEmpty) {
        problems.add('Empty name: $path');
      }

      if (!seen.add(key)) {
        problems.add('Duplicate: $path / $name');
      }
    }
  }

  void checkUrdu(String region, String name) {
    final translate = translators[region]!;
    final urdu = translate(name, true);
    final english = translate(name, false);

    if (urdu.trim().isEmpty || !urduPattern.hasMatch(urdu)) {
      problems.add('Missing Urdu: $region / $name');
    } else {
      totalUrdu++;
    }

    if (english != name) {
      problems.add('English mismatch: $region / $name');
    }
  }

  bool sameNames(List<String> a, List<String> b) {
    return a.length == b.length &&
        a.toSet().containsAll(b) &&
        b.toSet().containsAll(a);
  }

  print('');
  print('========================================');
  print(' BLOOD HELP PAKISTAN - LOCATION AUDIT');
  print('========================================');

  checkNames(PakistanLocations.provinces, 'Regions');

  if (!sameNames(regions, PakistanLocations.provinces)) {
    problems.add('Central region list mismatch');
  }

  for (final region in regions) {
    final districts = districtMaps[region]!;
    final tehsils = tehsilMaps[region]!;

    int regionTehsils = 0;
    final before = problems.length;

    checkNames(districts, region);
    checkUrdu(region, region);

    if (districts.isEmpty) {
      problems.add('No districts: $region');
    }

    final centralDistricts = PakistanLocations.districts[region] ?? [];

    if (!sameNames(districts, centralDistricts)) {
      problems.add('Central district mismatch: $region');
    }

    for (final district in districts) {
      final key = normalize(district);

      if (owners.containsKey(key) && owners[key] != region) {
        problems.add(
          'District collision: $district '
          '(${owners[key]} / $region)',
        );
      }

      owners[key] = region;

      checkUrdu(region, district);

      final units = tehsils[district] ?? [];

      if (units.isEmpty) {
        problems.add('No tehsils: $region / $district');
      }

      checkNames(units, '$region / $district');

      for (final unit in units) {
        checkUrdu(region, unit);
      }

      final centralUnits = PakistanLocations.tehsils[district] ?? [];

      if (!sameNames(units, centralUnits)) {
        problems.add('Central tehsil mismatch: $region / $district');
      }

      regionTehsils += units.length;
    }

    for (final key in tehsils.keys) {
      if (!districts.contains(key)) {
        problems.add('Orphan district: $region / $key');
      }
    }

    totalDistricts += districts.length;
    totalTehsils += regionTehsils;

    print('');
    print('Region: $region');
    print('Districts: ${districts.length}');
    print('Tehsils: $regionTehsils');
    print('Status: ${problems.length == before ? "PASS" : "CHECK REQUIRED"}');
  }

  for (final key in PakistanLocations.districts.keys) {
    if (!regions.contains(key)) {
      problems.add('Unexpected region: $key');
    }
  }

  for (final key in PakistanLocations.tehsils.keys) {
    if (!owners.containsKey(normalize(key))) {
      problems.add('Central orphan district: $key');
    }
  }

  print('');
  print('========================================');
  print(' NATIONAL DATABASE SUMMARY');
  print('========================================');
  print('Regions: ${regions.length}');
  print('Total Districts: $totalDistricts');
  print('Total Tehsils: $totalTehsils');
  print('Urdu checks passed: $totalUrdu');
  print('Problems found: ${problems.length}');
  print('========================================');

  if (problems.isEmpty) {
    print('DATABASE STRUCTURE: PASSED');
  } else {
    print('DATABASE STRUCTURE: CHECK REQUIRED');

    for (final problem in problems) {
      print('WARNING: $problem');
    }
  }

  print('========================================');
}
