
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../person_model.dart';
//-----------------------------POST API------------------------------------------
//--------------------------add person is the function of POST API------------------------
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
  //--------------------------------------------------------------------------GET API-------------------------------------------------------------------------------
  var url =Uri.parse(baseUrl+"get_person");
  static getPerson() async {
    List<Person> person = [];
    try{
        final res = await http.get(Uri.parse("uri"));
        if(res.statusCode==200){
          var data = jsonDecode(res.body);
          print(data);
          data['person']?.forEach((value)=>{
               person.add(
                 Person(
                   name:value['pname'],
                   phone:value['phone'],
                   age:value['page'],
                   sex:value['psex'],
                 )
               )
          });
          return person;
        }
        else{
          return [];
        }
    }catch(e){
      debugPrint(e.toString());
    }
  }
}
