import 'package:domain_aim/domain_aim.dart';

void main() {
  final appraiser = Appraiser.personalBusinessCard();
  const tld = 'com';
  // ignore: avoid_print -- console example output
  print('Suitability for ${appraiser.suitability}, '
      'TLD `$tld`: ${appraiser.appraiseTld(tld)}');

  final yesFilter = appraiser.filter([Grade.YES, Grade.Yes, Grade.yes]);
  // ignore: avoid_print -- console example output
  print('Suitability for ${appraiser.suitability}: $yesFilter');
  // ignore: avoid_print -- console example output
  print(yesFilter);
}
