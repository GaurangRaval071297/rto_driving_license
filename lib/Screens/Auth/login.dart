import 'package:flutter/material.dart';
import 'package:rto_driving_license/Screens/Auth/register.dart';
import 'package:rto_driving_license/Screens/Dashboard/home.dart';
import 'package:rto_driving_license/Widgets/Custom%20Button/custom_button.dart';
import 'package:rto_driving_license/Widgets/Custom%20Textfield/custom_textfield.dart';
import '../../Widgets/App Colors/AppColors.dart';
import '../Permission/permission.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController mobile = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  final List<String> states = [
    'Andaman and Nicobar Islands',
    'Andhra Pradesh',
    'Arunachal Pradesh',
    'Assam',
    'Bihar',
    'Chandigarh',
    'Chhattisgarh',
    'Dadra and Nagar Haveli',
    'Daman and Diu',
    'Delhi',
    'Goa',
    'Gujarat',
    'Haryana',
    'Himachal Pradesh',
    'Jammu and Kashmir',
    'Jharkhand',
    'Karnataka',
    'Kerala',
    'Madhya Pradesh',
    'Maharashtra',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Odisha',
    'Puducherry',
    'Punjab',
    'Rajasthan',
    'Sikkim',
    'Tamil Nadu',
    'Telangana',
    'Tripura',
    'Uttar Pradesh',
    'Uttarakhand',
    'West Bengal',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Form(
        key: _formkey,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(12, 12, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 25),
                Image.asset('assets/logo.png', height: 150, width: 150),
                const SizedBox(height: 20),

                CustomTextfield(
                  controller: mobile,
                  hintText: 'Select State',
                  keyboardType: TextInputType.none,
                  readOnly: true,
                  sufFixIcon: const Icon(Icons.arrow_drop_down),
                  onTap: () => openCard(context),
                ),

                const SizedBox(height: 20),
                CustomButton(
                  onPressed: () {
                    if (_formkey.currentState!.validate()) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Permission()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Something went wrong')),
                      );
                    }
                  },
                  child: const Text(
                    'Login',
                    style: TextStyle(color: Colors.white),
                  ),
                ),

                SizedBox(height: 20),
                CustomButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Register()),
                    );
                  },
                  child: Text("Don't have any account? Register"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void openCard(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return ListView.builder(
          itemCount: states.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(states[index]),
              onTap: () {
                setState(() {
                  mobile.text = states[index];
                });
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }
}
