import 'package:flutter/material.dart';
import 'package:flutter_application_1/Providers/RegestraionProvider.dart';
import 'package:flutter_application_1/Screens/Homepage.dart';
import 'package:flutter_application_1/Widgets/Textformm.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  Login({super.key});
  final emailcont = TextEditingController();
  final passcont = TextEditingController();
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var a = Provider.of<Regestraionprovider>(context, listen: false);
    return Scaffold(
      body: Form(
        key: formkey,
        child: Column(
          children: [
            CustomText(
              Label: "password",
              iconz: Icons.password,
              controllerr: passcont,
              obsecure: true,
              A: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter pass";
                }
                if (value.length < 6) {
                  return "password must be 6";
                }
                return null;
              },
            ),

            CustomText(
              Label: "Email",
              iconz: Icons.email,
              controllerr: emailcont,
              obsecure: false,
              A: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter email";
                }
                if (!value.contains("@gmail.com")) {
                  return "valid email";
                }
                return null;
              },
            ),
            ElevatedButton(
              onPressed: () async {
                if (formkey.currentState!.validate()) {
                  await a.Login(email: emailcont.text, password: passcont.text);

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(a.regestraionmodel?.message ?? "")));
                  if (a.regestraionmodel!.status) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Homepage()));
                  }
                }
              },
              child: Text("LogIn"),
            ),
          ],
        ),
      ),
    );
  }
}
