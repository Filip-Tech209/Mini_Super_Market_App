class TValidator {
  // empty validation



  static String? validateEmptyText(String? fieldName, String? value){
    if (value == null || value.isEmpty){
      return '$fieldName is required.';
    }
    return null;
  }
  static String? validateEmail(String? value){
    if(value ==null || value.isEmpty){
      return 'Email is Required.';
    }

    // Regular expression for email validation
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if(!emailRegExp.hasMatch(value)){
      return "Invalid Email address";
    }
    return null;
  }


  static String? validatePassword(String? value){
    if(value ==null || value.isEmpty){
      return 'Pasiwadi inahitajika!';
    }

    // check for minimumpassword leght 
    if(value.length<8){
      return "password must be atleast 8 characters long.";
    }

    // check for uppercase letters 
    if(!value.contains(RegExp(r'[A-Z]'))){
      return "password must contain atleast one uppercase letter.";
    }

    // check for numbers
    if(!value.contains(RegExp(r'[0-9]'))){
      return "password must contain atleast one number.";
    }

     // check for special characters
    if(!value.contains(RegExp(r'[!@#$%^&*(),.?":{|<>]'))){
      return "password must contain atleast one special character.";
    }
    return null;
  }

  // PHONE NUMBER VALIDATION
  
  static String? validatePhoneNumber(String? value){
    if(value ==null || value.isEmpty){
      return 'Nambari ya Simu inahitajika.';
    }

    // regex for phone number validation 10 digit number
    final phoneRegExp = RegExp(r'^\d{10}$');

    if (!phoneRegExp.hasMatch(value)){
      return "Invalid format";
    }
    return null;
  }
}