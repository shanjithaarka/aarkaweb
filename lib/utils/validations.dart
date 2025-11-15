// Validation methods
bool _isValidEmail(String email) {
  return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
}

bool _isValidPhone(String phone) {
  return RegExp(
    r'^[+]?[0-9]{10,15}$',
  ).hasMatch(phone.replaceAll(RegExp(r'[\s-()]'), ''));
}

bool _isValidName(String name) {
  return RegExp(r'^[a-zA-Z\s]+$').hasMatch(name) && name.trim().length >= 2;
}

String? validateUserForm(Map<String, String> formControllers) {
  String? name = formControllers['name'];
  String? email = formControllers['email'];
  String? phone = formControllers['phone'];
  String? siteLocation = formControllers['siteLocation'];
  String? message = formControllers['message'];

  if (name == null ||
      email == null ||
      phone == null ||
      siteLocation == null ||
      message == null) {
    return 'All fields are required';
  }

  if (name.isEmpty) {
    return 'Please enter your name';
  }
  if (!_isValidName(name)) {
    return 'Please enter a valid name (only letters and spaces, minimum 2 characters)';
  }
  if (email.isEmpty) {
    return 'Please enter your email address';
  }
  if (!_isValidEmail(email)) {
    return 'Please enter a valid email address';
  }
  if (phone.isEmpty) {
    return 'Please enter your phone number';
  }
  if (!_isValidPhone(phone)) {
    return 'Please enter a valid phone number (10-15 digits)';
  }
  if (siteLocation.isEmpty) {
    return 'Please enter the site location';
  }
  if (siteLocation.length < 5) {
    return 'Please enter a more detailed site location (minimum 5 characters)';
  }
  if (message.isEmpty) {
    return 'Please enter your message';
  }
  if (message.length < 10) {
    return 'Please enter a more detailed message (minimum 10 characters)';
  }

  return null; // No validation errors
}

String? validateVendorForm(
  Map<String, String> vendorFormControllers,
  String selectedServices,
) {
  String? name = vendorFormControllers['name'];
  String? email = vendorFormControllers['email'];
  String? phone = vendorFormControllers['phone'];
  String? company = vendorFormControllers['company'];
  String? message = vendorFormControllers['message'];

  if (name == null ||
      email == null ||
      phone == null ||
      company == null ||
      message == null) {
    return 'All fields are required';
  }

  if (name.isEmpty) {
    return 'Please enter your name';
  }
  if (!_isValidName(name)) {
    return 'Please enter a valid name (only letters and spaces, minimum 2 characters)';
  }
  if (email.isEmpty) {
    return 'Please enter your email address';
  }
  if (!_isValidEmail(email)) {
    return 'Please enter a valid email address';
  }
  if (phone.isEmpty) {
    return 'Please enter your phone number';
  }
  if (!_isValidPhone(phone)) {
    return 'Please enter a valid phone number (10-15 digits)';
  }
  if (company.isEmpty) {
    return 'Please enter your company name';
  }
  if (company.length < 2) {
    return 'Please enter a valid company name (minimum 2 characters)';
  }

  if (selectedServices.isEmpty) {
    return 'Please select the services you provide';
  }
  if (message.isEmpty) {
    return 'Please enter your message';
  }
  if (message.length < 10) {
    return 'Please enter a more detailed message (minimum 10 characters)';
  }

  return null; // No validation errors
}
