import 'package:flutter/material.dart';
import '../resources/manager_colors.dart';
import '../resources/manager_height.dart';
import '../resources/manager_strings.dart';

Widget customDialog({
  required onPressed,
  required Color color,
  required IconData icon,
  required String message,
}) {
  return Center(
    child: SizedBox(
      height: ManagerHeight.h300,
      child: Dialog(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: ManagerHeight.h50),

            SizedBox(height: ManagerHeight.h20),
            CircleAvatar(
              backgroundColor: color,
              radius: 30,
              child: Icon(
                icon,
                color: ManagerColors.primaryTextColor,
              ),
            ),
            SizedBox(height: ManagerHeight.h20),
            Text(message),
            SizedBox(height: ManagerHeight.h20),
            MaterialButton(
              color: color,
              onPressed: onPressed,
              child: Text(
                ManagerStrings.done,
                style: TextStyle(color: ManagerColors.primaryTextColor),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
