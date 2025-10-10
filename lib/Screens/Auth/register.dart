import 'package:flutter/material.dart';
import 'package:rto_driving_license/Widgets/Custom%20Button/custom_button.dart';

import '../../Widgets/Custom Textfield/custom_textfield.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  TextEditingController name = TextEditingController();
  TextEditingController dob = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController mobile = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController state = TextEditingController();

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
    'West Bengal'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: CustomAppbar(title: 'Login', centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 25),
              Image.asset('assets/logo.png', height: 150, width: 150),
              SizedBox(height: 10),
              CustomTextfield(
                controller: name,
                hintText: 'Enter Name',
                errormsg: 'Please Enter Name',
                keyboardType: TextInputType.name,
                preFixIcon: Icon(Icons.person),
              ),
              SizedBox(height: 10),
              CustomTextfield(
                controller: dob,
                hintText: 'Enter Date of Birth',
                errormsg: 'Please Enter Date of Birth',
                keyboardType: TextInputType.name,
                preFixIcon: Icon(Icons.date_range),
              ),
              SizedBox(height: 10),
              CustomTextfield(
                controller: email,
                hintText: 'Enter Email',
                errormsg: 'Please Enter Email',
                keyboardType: TextInputType.name,
                preFixIcon: Icon(Icons.email),
              ),
              SizedBox(height: 10),
              CustomTextfield(
                controller: mobile,
                hintText: 'Enter Mobile Number',
                errormsg: 'Please Enter Mobile Number',
                keyboardType: TextInputType.name,
                preFixIcon: Icon(Icons.call),
              ),
              SizedBox(height: 10),
              CustomTextfield(
                controller: city,
                hintText: 'Enter City',
                errormsg: 'Please Enter City',
                keyboardType: TextInputType.name,
                preFixIcon: Icon(Icons.location_city),
              ),
              SizedBox(height: 10),
              CustomTextfield(
                controller: mobile,
                hintText: 'Select State',
                errormsg: 'Please Select State',
                keyboardType: TextInputType.none,
                readOnly: true,
                sufFixIcon: const Icon(Icons.arrow_drop_down),
                onTap: () => openCard(context),
              ),
              SizedBox(height: 10),
              CustomButton(onPressed: () {
                Navigator.pop(context);
              }, child: Text('Register'))
            ],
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
