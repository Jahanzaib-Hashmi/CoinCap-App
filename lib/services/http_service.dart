import 'package:dio/dio.dart';
import '../models/app_config.dart';
import 'package:get_it/get_it.dart';

class HTTPService {
  final Dio dio = Dio();

  AppConfig? _appConfig;
  String? _base_url;

  HTTPService() {
    _appConfig = GetIt.instance.get<AppConfig>();
    _base_url = _appConfig!.COIN_API_BASE_URL;
  }

  Future<Response?> get(String _path) async {
    try{

      // _path= coin/bitcoin
      // _base_url= https://api.coingecko.com/api/v3/

      String _url = "$_base_url$_path"; // https://api.coingecko.com/api/v3/coin/bitcoin
      Response _response = await dio.get(_url);
      return _response;

    } catch (e) {
      print('HTTPService: Unable to perform the get request!');
      print(e);
    }
  }

}