import 'package:flutter/material.dart';

class DatepickerProvider with ChangeNotifier {
  final TextEditingController dateController = TextEditingController();

  Future<void> showDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (pickedDate != null) {
      dateController.text =
          "${pickedDate.day}/${pickedDate.month}/${pickedDate.year}";
      notifyListeners();
    }
  }

  @override
  void dispose() {
    dateController.dispose();
    super.dispose();
  }
}
