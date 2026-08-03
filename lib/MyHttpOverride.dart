import 'dart:io';

import 'package:flutter/cupertino.dart';


class Myhttpoverride extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
        ..badCertificateCallback =
        (X509Certificate cert, String host, int port) => true;
  }
}
