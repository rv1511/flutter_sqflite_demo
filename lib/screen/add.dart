import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sqflite_demo/services/db_helper.dart';
import 'package:sqflite_demo/widget/custome_button_widget.dart';
import 'package:sqflite_demo/widget/custome_textfield_widget.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final mobileNo = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();
  
  final GlobalKey _containerKey = GlobalKey();
  Color containerColor = Colors.yellow;
  final ValueNotifier<Color> _colorNotifier =
      ValueNotifier<Color>(Colors.yellow);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Add Data",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            CustomeTextField(
              labelText: "First Name",
              hintText: "Type Here...",
              controller: firstName,
            ),
            const Gap(10),
            CustomeTextField(
              labelText: "Last Name",
              hintText: "Type Here...",
              controller: lastName,
            ),
            const Gap(10),
            CustomeTextField(
              labelText: "Email",
              hintText: "Type Here...",
              controller: email,
            ),
            const Gap(10),
            CustomeTextField(
              labelText: "Mobile No.",
              hintText: "Type Here...",
              controller: mobileNo,
              keyboard: TextInputType.phone,
            ),
            const Gap(10),
            CustomeTextField(
              labelText: "Password",
              hintText: "Type Here...",
              controller: password,
            ),
            const Gap(10),
            CustomeTextField(
              labelText: "Confirm Password",
              hintText: "Type Here...",
              controller: confirmPassword,
            ),
            const Gap(50),
            CustomeInkWellButton(
              btnHeight: MediaQuery.of(context).size.height * 0.06,
              btnWidth: MediaQuery.of(context).size.width * 0.7,
              title: "Save",
              onTap: () async {
                await DatabaseHelper.instance.insertRecord({
                  DatabaseHelper.firstName: firstName.text,
                  DatabaseHelper.lastName: lastName.text,
                  DatabaseHelper.email: email.text,
                  DatabaseHelper.mobileNo: mobileNo.text,
                  DatabaseHelper.password: password.text,
                });
                Navigator.pop(context);
              },
            ),
            const Gap(50),
            ValueListenableBuilder<Color>(
                valueListenable: _colorNotifier,
                builder: (Context, color, _) {
                  return InkWell(
                    onTap: (){
                      _colorNotifier.value = _colorNotifier.value ==Colors.yellow?Colors.red:Colors.yellow;
                    },
                    child: Container(
                       height: 50,
                                  width: 50,
                                  color:color
                                  
                    
                    ),
                  
                  );
                }),
            Container(
              key: _containerKey,
              height: 200,
              width: 200,
              decoration: BoxDecoration(color: containerColor),
              child: const InkWell(
                  //    onTap: () {
                  //   // Get the size using RenderBox
                  //   final RenderBox box =
                  //       _containerKey.currentContext?.findRenderObject() as RenderBox;

                  //   final Size size = box.size;
                  //   //  containerColor = containerColor ==Colors.yellow? Colors.red:Colors.yellow;
                  // // setState(() {

                  // // });
                  //     // containerColor = Colors.red;
                  //   log("Container height: ${size.height}, width: ${size.width}");
                  //              },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
