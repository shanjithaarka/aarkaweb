// import 'package:aarka_website/api_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class ContactPageController extends GetxController
//     with GetSingleTickerProviderStateMixin {
//   late TabController tabController;
//   RxInt selectedTabIndex = 0.obs;
//   Rx<bool> isSubmitting = false.obs;
//   Rx<bool> isVendorSubmitting = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     // ✅ Use 'this' as vsync, since this class mixes in TickerProvider
//     tabController = TabController(length: 2, vsync: this);
//     tabController.addListener(() {
//       selectedTabIndex.value = tabController.index;
//     });
//   }

//   Rx<String> selectedServices = ''.obs;
//   void setSelectedServices(String value) {
//     selectedServices.value = value;
//   }

//   // Validation methods
//   bool _isValidEmail(String email) {
//     return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
//   }

//   bool _isValidPhone(String phone) {
//     return RegExp(
//       r'^[+]?[0-9]{10,15}$',
//     ).hasMatch(phone.replaceAll(RegExp(r'[\s-()]'), ''));
//   }

//   bool _isValidName(String name) {
//     return RegExp(r'^[a-zA-Z\s]+$').hasMatch(name) && name.trim().length >= 2;
//   }

//   String? _validateUserForm() {
//     String name = formControllers['name']!.text.trim();
//     String email = formControllers['email']!.text.trim();
//     String phone = formControllers['phone']!.text.trim();
//     String siteLocation = formControllers['siteLocation']!.text.trim();
//     String message = formControllers['message']!.text.trim();

//     if (name.isEmpty) {
//       return 'Please enter your name';
//     }
//     if (!_isValidName(name)) {
//       return 'Please enter a valid name (only letters and spaces, minimum 2 characters)';
//     }
//     if (email.isEmpty) {
//       return 'Please enter your email address';
//     }
//     if (!_isValidEmail(email)) {
//       return 'Please enter a valid email address';
//     }
//     if (phone.isEmpty) {
//       return 'Please enter your phone number';
//     }
//     if (!_isValidPhone(phone)) {
//       return 'Please enter a valid phone number (10-15 digits)';
//     }
//     if (siteLocation.isEmpty) {
//       return 'Please enter the site location';
//     }
//     if (siteLocation.length < 5) {
//       return 'Please enter a more detailed site location (minimum 5 characters)';
//     }
//     if (message.isEmpty) {
//       return 'Please enter your message';
//     }
//     if (message.length < 10) {
//       return 'Please enter a more detailed message (minimum 10 characters)';
//     }

//     return null; // No validation errors
//   }

//   void _showErrorDialog(String title, String message) {
//     Get.defaultDialog(
//       title: title,
//       titleStyle: TextStyle(
//         color: Colors.red,
//         fontWeight: FontWeight.bold,
//         fontSize: 18,
//       ),
//       middleText: message,
//       middleTextStyle: TextStyle(color: Colors.black87, fontSize: 16),
//       backgroundColor: Colors.white,
//       radius: 10,
//       textConfirm: 'OK',
//       confirmTextColor: Colors.white,
//       buttonColor: Colors.red,
//       onConfirm: () => Get.back(),
//     );
//   }

//   void _showSuccessDialog(String title, String message) {
//     Get.defaultDialog(
//       title: title,
//       titleStyle: TextStyle(
//         color: Colors.green,
//         fontWeight: FontWeight.bold,
//         fontSize: 18,
//       ),
//       middleText: message,
//       middleTextStyle: TextStyle(color: Colors.black87, fontSize: 16),
//       backgroundColor: Colors.white,
//       radius: 10,
//       textConfirm: 'OK',
//       confirmTextColor: Colors.white,
//       buttonColor: Colors.green,
//       onConfirm: () => Get.back(),
//     );
//   }

//   Future<void> submitUserForm() async {
//     // Validate form before submission
//     String? validationError = _validateUserForm();
//     if (validationError != null) {
//       _showErrorDialog('Validation Error', validationError);
//       return;
//     }

//     isSubmitting.value = true;

//     try {
//       // Get form data
//       String name = formControllers['name']!.text.trim();
//       String email = formControllers['email']!.text.trim();
//       String phone = formControllers['phone']!.text.trim();
//       String siteLocation = formControllers['siteLocation']!.text.trim();
//       String message = formControllers['message']!.text.trim();

//       final payload = {
//         'name': name,
//         'email': email,
//         'phone': phone,
//         'message': "Site Location: $siteLocation, Message: $message",
//       };

//       final api = Get.find<ApiController>();
//       final resStatus = await api.submitAnyForm(payload);
//       if (!resStatus) {
//         _showErrorDialog(
//           'Submission Error',
//           'Failed to submit the form. Please try again.',
//         );
//       } else {
//         _showSuccessDialog(
//           'Success',
//           'Your form has been submitted successfully! We will contact you soon.',
//         );
//       }
//     } catch (e) {
//       _showErrorDialog(
//         'Submission Error',
//         'Failed to submit the form. Please try again.',
//       );
//     } finally {
//       clearUserForm();
//       isSubmitting.value = false;
//     }
//   }

//   void clearUserForm() {
//     formControllers.forEach((key, controller) {
//       controller.clear();
//     });
//   }

//   String? _validateVendorForm() {
//     String name = vendorFormControllers['name']!.text.trim();
//     String email = vendorFormControllers['email']!.text.trim();
//     String phone = vendorFormControllers['phone']!.text.trim();
//     String company = vendorFormControllers['company']!.text.trim();
//     String message = vendorFormControllers['message']!.text.trim();

//     if (name.isEmpty) {
//       return 'Please enter your name';
//     }
//     if (!_isValidName(name)) {
//       return 'Please enter a valid name (only letters and spaces, minimum 2 characters)';
//     }
//     if (email.isEmpty) {
//       return 'Please enter your email address';
//     }
//     if (!_isValidEmail(email)) {
//       return 'Please enter a valid email address';
//     }
//     if (phone.isEmpty) {
//       return 'Please enter your phone number';
//     }
//     if (!_isValidPhone(phone)) {
//       return 'Please enter a valid phone number (10-15 digits)';
//     }
//     if (company.isEmpty) {
//       return 'Please enter your company name';
//     }
//     if (company.length < 2) {
//       return 'Please enter a valid company name (minimum 2 characters)';
//     }

//     if (selectedServices.value.isEmpty) {
//       return 'Please select the services you provide';
//     }
//     if (message.isEmpty) {
//       return 'Please enter your message';
//     }
//     if (message.length < 10) {
//       return 'Please enter a more detailed message (minimum 10 characters)';
//     }

//     return null; // No validation errors
//   }

//   Future<void> submitVendorForm() async {
//     // Validate form before submission
//     String? validationError = _validateVendorForm();
//     if (validationError != null) {
//       _showErrorDialog('Validation Error', validationError);
//       return;
//     }

//     isVendorSubmitting.value = true;

//     try {
//       // Get form data
//       String name = vendorFormControllers['name']!.text.trim();
//       String email = vendorFormControllers['email']!.text.trim();
//       String phone = vendorFormControllers['phone']!.text.trim();
//       String company = vendorFormControllers['company']!.text.trim();
//       String message = vendorFormControllers['message']!.text.trim();
//       String selectedServicesValue = selectedServices.value;

//       final payload = {
//         'name': name,
//         'email': email,
//         'phone': phone,
//         'message':
//             "Company: $company, Materials Supplied: $selectedServicesValue, Message: $message",
//       };

//       final api = Get.find<ApiController>();
//       final resStatus = await api.submitAnyForm(payload);
//       if (!resStatus) {
//         _showErrorDialog(
//           'Submission Error',
//           'Failed to submit the vendor form. Please try again.',
//         );
//       } else {
//         _showSuccessDialog(
//           'Success',
//           'Your vendor registration has been submitted successfully! We will review your application and contact you soon.',
//         );
//       }
//     } catch (e) {
//       _showErrorDialog(
//         'Submission Error',
//         'Failed to submit the vendor form. Please try again.',
//       );
//     } finally {
//       clearVendorForm();
//       isVendorSubmitting.value = false;
//     }
//   }

//   void clearVendorForm() {
//     vendorFormControllers.forEach((key, controller) {
//       controller.clear();
//     });
//     selectedServices.value = '';
//   }

//   @override
//   void onClose() {
//     tabController.dispose();
//     super.onClose();
//   }
// }
