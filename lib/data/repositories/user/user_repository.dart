import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:flutter/services.dart';
import 'package:rironi_mini_mart/features/authentication/models/user_model.dart';

class UserRepository extends GetxController{
  static UserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;


//   function to save user data to firestore
Future<void> saveUserRecord(UserModel user) async{
    try{
      await _db.collection("Users").doc(user.id).set(user.toJson());
    }on FirebaseException catch (e){
      throw FirebaseException(plugin: 'anguka nayo');
    }on FormatException catch (_){
      throw const FormatException();
    }on PlatformException catch (e){
      throw PlatformException(code: 'Anguka nayo');
    } catch (e){
      throw 'Something went wrong. Please try again';
    }
  }

//   function to fetch user details based on Id
//   function to update user data into firestore
}