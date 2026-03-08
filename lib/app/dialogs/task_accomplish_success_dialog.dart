import 'package:flutter/material.dart';

class TaskAccomplishSuccessDialog extends StatelessWidget {
  final VoidCallback onGoHomePressed;
  const TaskAccomplishSuccessDialog({super.key, required this.onGoHomePressed});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      // barrierDismissible is a property of showDialog, not AlertDialog
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0))),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.verified,
            size: 60,
            color: Colors.green,
          ),
          const SizedBox(
            height: 4,
          ),
          Text(
            "Task Accomplished Successfully!",
            style: theme.textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
      actions: <Widget>[
        Center(
          child: ElevatedButton(
            onPressed: onGoHomePressed,
            child: const Text(
              "Go Home",
            ),
          ),
        )
      ],
    );
  }
}
