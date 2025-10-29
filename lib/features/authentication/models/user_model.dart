// model class representing data
import 'dart:core';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:rironi_mini_mart/utils/fromatters/formatter.dart';

class UserModel {
//   keep those values final which you dont want to update
  final String id;
  String firstName;
  String lastName;
  final String userName;
  final String email;
  String phoneNumber;
  String profilePicture;


  //   Contructor for userModel
  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.userName,
    required this.email,
    required this.phoneNumber,
    required this.profilePicture,

  });

  //   Helper function to get the full name
  String get fullName => '$firstName $lastName';

  //   Helper function to format phone number
  String get formattedtoPhoneNo => TFormatter.formatPhoneNumber(phoneNumber);

  //   static function to split full name
  static List<String> nameParts(fullName) => fullName.split(" ");

  // static function to sgenerate a usernaem from the full name
  static String generateUsername(fullName) {
    List<String> nameParts = fullName.split(" ");
    String firstName = nameParts[0].toLowerCase();
    String lastName = nameParts.length > 1 ? nameParts[1].toLowerCase() : "";

    String camelCaseUsername = "$firstName$lastName";
    String usernameWithPrefix = "cwt_$camelCaseUsername";
    return usernameWithPrefix;
  }

//     static function to create an empty user modek
  static UserModel empty() =>
      UserModel(
          id: '',
          firstName: '',
          lastName: '',
          email: '',
          phoneNumber: '',
          profilePicture: '',
          userName: ''
      );


//     convert model to JSON structure for storing data in firebase
  Map<String, dynamic> toJson() {
    return {
      'FirstName': firstName,
      'LastName': lastName,
      'Username': userName,
      'Email': email,
      'PhoneNumber': phoneNumber,
      'ProfilePicture': profilePicture,
    };
  }

//       Factory Method to create a USerMOdel from a Firebase document snapshot
  factory UserModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document){
    if (document.data() != null) {
      final data = document.data()!;
      return UserModel(
          id: document.id,
          firstName: data['firstName'],
          lastName: data['lastName'],
          userName: data['userName'],
          email: data['email'],
          phoneNumber: data['phoneNumber'],
          profilePicture: data['profilePicture']
      );
    }else {
      return UserModel.empty(); // Return an empty user model if no data
  }
  }
}