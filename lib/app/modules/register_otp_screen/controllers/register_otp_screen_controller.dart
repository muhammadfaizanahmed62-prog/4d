// import 'dart:async';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:fourd_app/app/modules/register_screen/controllers/register_screen_controller.dart';
// import 'package:get/get.dart';

// class RegisterOtpScreenController extends GetxController {
//   final TextEditingController otpController = TextEditingController();

//   final RegisterScreenController regController =
//       Get.find<RegisterScreenController>();

//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;

//   RxInt seconds = 45.obs;
//   RxBool canResend = false.obs;
//   RxBool loading = false.obs;

//   Timer? timer;

//   @override
//   void onInit() {
//     super.onInit();
//     startTimer();
//   }

//   /// TIMER
//   void startTimer() {
//     seconds.value = 45;
//     canResend.value = false;

//     timer?.cancel();

//     timer = Timer.periodic(const Duration(seconds: 1), (t) {
//       if (seconds.value == 0) {
//         canResend.value = true;
//         t.cancel();
//       } else {
//         seconds.value--;
//       }
//     });
//   }

//   /// RESEND OTP
//   Future<void> resendCode() async {
//     if (!canResend.value) return;

//     startTimer();

//     await regController.sendOtp();
//   }

//   /// VERIFY OTP
//   Future<void> verifyOtp() async {
//     String otp = otpController.text.trim();

//     if (otp.length < 6) {
//       Get.snackbar("Error", "Enter valid OTP");

//       return;
//     }

//     try {
//       loading.value = true;

//       PhoneAuthCredential credential = PhoneAuthProvider.credential(
//         verificationId: regController.verificationId.value,

//         smsCode: otp,
//       );

//       UserCredential userCredential = await _auth.signInWithCredential(
//         credential,
//       );

//       User? user = userCredential.user;

//       /// FIRESTORE SAVE
//       if (user != null) {
//         await _firestore.collection("users").doc(user.uid).set({
//           "uid": user.uid,

//           "phone": user.phoneNumber,

//           "country": regController.countryName.value,

//           "countryCode": regController.countryCode.value,

//           "createdAt": FieldValue.serverTimestamp(),
//         }, SetOptions(merge: true));
//       }

//       loading.value = false;

//       Get.snackbar("Success", "Phone Verified");

//       regController.nextStep();
//     } catch (e) {
//       loading.value = false;

//       Get.snackbar("Error", "Invalid OTP");
//     }
//   }

//   @override
//   void onClose() {
//     timer?.cancel();

//     otpController.dispose();

//     super.onClose();
//   }
// }
