import 'package:flutter/material.dart';
import 'package:flutter_application_1/Providers/RegestraionProvider.dart';
import 'package:flutter_application_1/Screens/LogIn.dart';
import 'package:flutter_application_1/Widgets/Textformm.dart';
import 'package:provider/provider.dart';

class Signup extends StatelessWidget {
  Signup({super.key});
  final namecont = TextEditingController();
  final emailcont = TextEditingController();
  final passcont = TextEditingController();
  final contactcont = TextEditingController();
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
              controllerr: namecont,
              iconz: Icons.add_ic_call,
              obsecure: false,
              Label: "name",
              A: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter name";
                }
                return null;
              },
            ),
            SizedBox(height: 5),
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
              controllerr: contactcont,
              iconz: Icons.add_ic_call,
              obsecure: false,
              Label: "phone",
              A: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter nom";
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
                  await a.Signup(
                    name: namecont.text,
                    email: emailcont.text,
                    password: passcont.text,
                    contact: contactcont.text,
                  );

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(a.regestraionmodel?.message ?? "")));
                  if (a.regestraionmodel!.status) {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Login()));
                  }
                }
              },
              child: Text("SignUp"),
            ),
          ],
        ),
      ),
    );
  }
}
