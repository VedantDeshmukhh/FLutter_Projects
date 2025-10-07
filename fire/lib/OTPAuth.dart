import 'package:fire/otpScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class phoneotp extends StatefulWidget {
  const phoneotp({super.key});

  @override
  State<phoneotp> createState() => _phoneotpState();
}

TextEditingController PhoneController = TextEditingController();

class _phoneotpState extends State<phoneotp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("OTP Verification"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
            child:TextField(
              controller: PhoneController,
              keyboardType: TextInputType.number,
              decoration:InputDecoration(
                hintText: "Enter Phone Number",suffixIcon: Icon(Icons.phone,color: Colors.green,),
                prefixText: "+91 ",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () async {
              await FirebaseAuth.instance.verifyPhoneNumber(
                verificationCompleted: (PhoneAuthCredential credential) {},
                verificationFailed: (FirebaseAuthException ex) {},
                codeSent: (String verificationid, int? resendtoken) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => otpScreen(verificationid: verificationid,),));
                },
                codeAutoRetrievalTimeout: (String verificationid) {},
                phoneNumber: "+91${PhoneController.text.trim()}",
              );
            },
            child: Text("Verify Number"),
          ),
        ],
      ),
    );
  }
}
