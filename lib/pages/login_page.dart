import 'package:chat_app/constants/colors.dart';
import 'package:chat_app/pages/chat_page.dart';
import 'package:chat_app/pages/register_page.dart';
import 'package:chat_app/providers/progressprovider.dart';
import 'package:chat_app/widgets/CustomButton.dart';
import 'package:chat_app/widgets/textfeild.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  String? email;
  String? password;
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: Provider.of<ChatProvider>(context).isProgress,
      child: Scaffold(
        backgroundColor: SecColor,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10.0),
          child: Form(
            key: formkey,
            child: ListView(
              children: [
                SizedBox(height: 60),
                SizedBox(
                  height: 70,
                  child: Image.asset("assets/images/chat.png"),
                ),
                Center(
                  child: Text(
                    "Scolar Chat",
                    style: TextStyle(
                      fontSize: 26,
                      color: pcolor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Login",
                      style: TextStyle(fontSize: 24, color: pcolor),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                TextFieldCustom(
                  text: "Email",
                  onChange: (data) {
                    email = data;
                  },
                ),
                SizedBox(height: 10),
                TextFieldCustom(
                  op: true,
                  text: "password",
                  onChange: (data) {
                    password = data;
                  },
                ),
                SizedBox(height: 10),
                Custombutton(
                  text: 'Login',
                  ontap: () async {
                    if (formkey.currentState!.validate()) {
                      var provider = Provider.of<ChatProvider>(
                        context,
                        listen: false,
                      );
                      provider.setProgress(true);
      
                      try {
                        var auth = FirebaseAuth.instance;
                        await auth.signInWithEmailAndPassword(
                          email: email!,
                          password: password!,
                        );
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text("Success")));
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>ChatPage(email: email,)));
                      } catch (ex) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(ex.toString())));
                      }
      
                      provider.setProgress(false);
                    }
                  },
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "don't have account? ",
                      style: TextStyle(color: pcolor, fontSize: 10),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => RegisterPage()),
                      ),
                      child: Text(
                        "Register",
                        style: TextStyle(color: pressColor, fontSize: 10),
                      ),
                    ),
                  ],
                ),
                Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
