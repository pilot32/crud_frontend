
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Api{
  static const baseUrl ="http://172.25.208.1/api/";

  static addPerson(Map pdata) async {
    print(pdata);
    var url = Uri.parse(baseUrl +"add_person");
    try{
      final res = await http.post(Uri.parse(baseUrl), body: pdata);
        if(res.statusCode==200){
          var data =jsonDecode(res.body.toString());
          print(data);
        }
        else{
            print("failed to upload data");
        }
    }
    catch(e){
        debugPrint(e.toString());
    }
  }
}