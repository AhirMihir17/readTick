import 'dart:convert';

import 'package:http/http.dart'as http;

class ApiService  {

  ApiService._privateConstructor();
  static final ApiService instance=ApiService._privateConstructor();

  Future<dynamic>getRequest(String url)async{
    try{
      final responce=await http.get(Uri.parse(url),
      headers: {
        "Accept": "application/json",
        "Content-Type": "application/json",
      }
      );

      if(responce.statusCode==200){
        return jsonDecode(responce.body);
      }
      else{
      throw Exception("GET req Failed:${responce.statusCode}");
      }

    }catch(e){
      throw Exception("GET req Error:$e");
    }
  }

  Future<void>postRequest(String url,Map<String,dynamic>body)async{
    try{
      final responce=await http.post(Uri.parse(url),
      headers: {
        "Accept":"application/json",
        "Content-Type":"application/json",
      },
      body:jsonEncode(body),
      );

      if(responce.statusCode==200){
        return jsonDecode(responce.body);
      }else{
        throw Exception("POST req Failed:${responce.body}");
      }
    }catch(e){
      throw Exception("POST req Error:$e");
    }
  }

}