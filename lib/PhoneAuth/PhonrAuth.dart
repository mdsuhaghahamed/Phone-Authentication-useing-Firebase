import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_projact/OTP%20Screen/OTP_Auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class Phonrauth extends StatefulWidget {
  const Phonrauth({super.key});

  @override
  State<Phonrauth> createState() => _PhonrauthState();
}

class _PhonrauthState extends State<Phonrauth> {
  TextEditingController Phonecontrolar = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("PHONE AUTHTICATION")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: Phonecontrolar,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.phone),
                hintText: "Enter Your Number",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              //keyboardType:TextInputType.
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () async {
              // ========= phone authiction +++======= seting/////
              
              await FirebaseAuth.instance.verifyPhoneNumber(
                verificationCompleted: (PhoneAuthCredential credential) {},
                verificationFailed: (FirebaseAuthException ex) {},
                codeSent: (String verificationid, int? resendtoken) {
                  Navigator.push(context, MaterialPageRoute(builder:
                      (context)=> OtpAuth(verificationid: verificationid,)));
                },
                codeAutoRetrievalTimeout: (String verificationid) {},
                phoneNumber: Phonecontrolar.text.toString(),
              );
            },
            child: Text("Varify Phone number"),
          ),
        ],
      ),
    );
  }
}
