
import 'package:flutter/material.dart';


void showSimpleDialog(
  BuildContext context, {
  String? title,
  String? message,
  double width = 300,
  double height = 150,
  Color Color=Colors.white
}) {
  showDialog(
    context: context,
    //barrierColor: Color,
    barrierDismissible: true, 
    builder: (context) => Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          color: Color,
          borderRadius: BorderRadius.circular(15)
        ),
        width: width,
        height: height,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (title != null) ...[
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
              ],
              Text(
                message!,
                style: const TextStyle(fontSize: 20,),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

