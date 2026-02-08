import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_projact/HOME_Page/home_page.dart';
import 'package:flutter/material.dart';

class OtpAuth extends StatefulWidget {
  String verificationid;

  OtpAuth({super.key, required this.verificationid});

  @override
  State<OtpAuth> createState() => _OtpAuthState();
}

class _OtpAuthState extends State<OtpAuth> {
  TextEditingController otpcontrolar = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("OTP AUTHTICATION")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: otpcontrolar,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                suffixIcon: Icon(Icons.phone),
                hintText: "Enter Your otp",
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
              try {
                PhoneAuthCredential credential =
                    await PhoneAuthProvider.credential(
                      verificationId: widget.verificationid,
                      smsCode: otpcontrolar.text.toString(),
                    );
                FirebaseAuth.instance.signInWithCredential(credential).then((valu){
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>HomePage()));
                  });
              } catch (ex) {
                log(ex.toString() as num);
              }
            },
            child: Text("NEXT"),
          ),
        ],
      ),
    );
  }
}
