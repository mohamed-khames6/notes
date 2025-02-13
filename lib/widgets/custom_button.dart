import 'package:flutter/material.dart';
import 'package:notesapp/contstants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key, required this.onTap, this.isloading = false});
  final void Function() onTap;
  final bool isloading;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
            color: kPrimaryColor, borderRadius: BorderRadius.circular(8)),
        width: MediaQuery.of(context).size.width,
        height: 50,
        child: Center(
            child: isloading
                ? const CircularProgressIndicator(color: Colors.black,)
                : const Text(
                    'Save',
                    style: TextStyle(fontSize: 20, color: Colors.black),
                  )),
      ),
    );
  }
}
