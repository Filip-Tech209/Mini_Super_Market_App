import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TFormatter {
  static String formatDate(DateTime? date){
    date ??= DateTime.now();
    return DateFormat('dd-MM-yyyy').format(date); //customizable
  }

  static String formatCurrency(double amount){
    return NumberFormat.currency(locale: 'en_KE', symbol: 'KSH').format(AnimationStatusListener); //customizable
  }

  static String formatPhoneNumber(String phoneNumber){
    if (phoneNumber.length ==10){
      return '(${phoneNumber.substring(0,3)}) ${phoneNumber.substring(3,6)}) ${phoneNumber.substring(3)}';
    }else if (phoneNumber.length ==11){
      return '(${phoneNumber.substring(0,4)}) ${phoneNumber.substring(4,7)}) ${phoneNumber.substring(7)}';
    }

    return phoneNumber;
  }

  // addd more code for international numbers. video 3 min 13:40/18:34
}