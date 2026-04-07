import 'package:flavor_demo/flavors/flavor_config.dart';
import 'package:flavor_demo/main_prod.dart';

void main(){
  mainCommon(flavor: Flavor.dev, baseUrl: 'https://api.com', name: 'Production');
}