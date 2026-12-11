import 'ajk_locations.dart';
import 'gb_locations.dart';
import 'islamabad_locations.dart';
import 'balochistan_locations.dart';
import 'kp_locations.dart';
import 'sindh_locations.dart';
import 'punjab_locations.dart';

class PakistanLocations {
  static final provinces = [
    'Punjab',
    'Sindh',
    'Khyber Pakhtunkhwa',
    'Balochistan',
    'Islamabad',
    'Gilgit-Baltistan',
    'Azad Jammu & Kashmir',
  ];

  static final districts = <String, List<String>>{
    'Punjab': PunjabLocations.districts,
    'Sindh': SindhLocations.districts,
    'Khyber Pakhtunkhwa': KpLocations.districts,
    'Balochistan': BalochistanLocations.districts,
    'Islamabad': IslamabadLocations.districts,
    'Gilgit-Baltistan': GbLocations.districts,
    'Azad Jammu & Kashmir': AjkLocations.districts,
  };

  static final tehsils = <String, List<String>>{
    ...GbLocations.tehsils,
    ...BalochistanLocations.tehsils,
    ...AjkLocations.tehsils,
    ...IslamabadLocations.tehsils,
    ...KpLocations.tehsils,
    ...SindhLocations.tehsils,
    ...PunjabLocations.tehsils,
  };
}
