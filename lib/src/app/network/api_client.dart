// // import 'package:dio/dio.dart';
// //
// // class ApiClient {
// //   static final Dio dio = Dio(
// //     BaseOptions(
// //       baseUrl: "https://beechem.ishtech.live/api/",
// //       connectTimeout: const Duration(seconds: 15),
// //       receiveTimeout: const Duration(seconds: 15),
// //     ),
// //   );
// // }
// import 'package:dio/dio.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// class ApiClient {
//   static final Dio dio = Dio(
//       BaseOptions(
//         baseUrl: "https://beechem.ishtech.live/api/",
//         connectTimeout: const Duration(seconds: 15),
//         receiveTimeout: const Duration(seconds: 15),
//       ),
//     )
//     ..interceptors.add(
//       InterceptorsWrapper(
//         onRequest: (options, handler) async {
//           final prefs = await SharedPreferences.getInstance();
//           final token = prefs.getString("auth_token");
//
//           if (token != null) {
//             options.headers['Authorization'] = 'Bearer $token';
//           }
//
//           return handler.next(options);
//         },
//       ),
//     );
// }
import 'package:dio/dio.dart';

class ApiClient {
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: "https://beechem.ishtech.live/api/",
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {"Accept": "application/json"},
    ),
  );

  static Future<void> setAuthToken(String token) async {
    dio.options.headers["Authorization"] = "Bearer $token";
  }

  static void clearAuthToken() {
    dio.options.headers.remove("Authorization");
  }
}
