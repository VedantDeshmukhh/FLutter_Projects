import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fire/uihelper.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController PasswordController = TextEditingController();
  File? pickedImage;

  signUp(String email, String password) async {
    if (email == "" || password == "" || pickedImage == null) {
      return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Enter required fields"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Ok"),
              ),
            ],
          );
        },
      );
    } else {
      try {
        // 🔐 Sign up the user
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email, password: password);

        // ☁️ Upload data to Firebase
        await uploadData();

        // ✅ Feedback
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Sign Up Successful")),
        );
      } on FirebaseAuthException catch (ex) {
        log("Firebase Auth Error: ${ex.code}");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${ex.message}")),
        );
      }
    }
  }

  uploadData() async {
    try {
      UploadTask uploadTask = FirebaseStorage.instance
          .ref("Profile Pics")
          .child(emailController.text.trim())
          .putFile(pickedImage!);

      TaskSnapshot taskSnapshot = await uploadTask;
      String url = await taskSnapshot.ref.getDownloadURL();

      await FirebaseFirestore.instance
          .collection("Users")
          .doc(emailController.text.trim())
          .set({
        "Email": emailController.text.trim(),
        "Image": url,
      });

      log("User data uploaded to Firestore.");
    } catch (e) {
      log("Upload Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to upload data")),
      );
    }
  }

  Future<void> pickImage(ImageSource imagesource) async {
    try {
      final photo = await ImagePicker().pickImage(source: imagesource);
      if (photo == null) return;

      final tempImage = File(photo.path);
      setState(() {
        pickedImage = tempImage;
      });

      Navigator.of(context).pop(); // Close the dialog
    } catch (ex) {
      log("Image Pick Error: $ex");
    }
  }

  showAlertBox() {
    return AlertDialog(
      title: Text("Pick Image From"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            onTap: () {
              pickImage(ImageSource.camera);
            },
            leading: Icon(Icons.camera_alt_outlined),
            title: Text("Camera"),
          ),
          ListTile(
            onTap: () {
              pickImage(ImageSource.gallery);
            },
            leading: Icon(Icons.photo),
            title: Text("Gallery"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SignUp Page"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => showAlertBox(),
              );
            },
            child: CircleAvatar(
              radius: 70,
              backgroundImage:
              pickedImage != null ? FileImage(pickedImage!) : null,
              child: pickedImage == null
                  ? Icon(Icons.person, size: 80)
                  : null,
            ),
          ),
          UiHelper.CustomTextField(
            emailController,
            "Email",
            Icons.email_outlined,
            false,
          ),
          UiHelper.CustomTextField(
            PasswordController,
            "Password",
            Icons.remove_red_eye_outlined,
            true,
          ),
          SizedBox(height: 20),
          UiHelper.CustomButton(() {
            signUp(
              emailController.text.toString(),
              PasswordController.text.toString(),
            );
          }, "Sign Up"),
        ],
      ),
    );
  }
}
