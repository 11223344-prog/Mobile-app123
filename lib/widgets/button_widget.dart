import 'package:material_ui/material_ui.dart';

class ButtonWidget extends StatelessWidget {
  final VoidCallback onPressed;

  const ButtonWidget({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(0xFF7C3AED),
        foregroundColor: Colors.white,
        minimumSize: Size(double.infinity, 55),
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      onPressed: onPressed,
      child: Text(
        "Reset",
        style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
      ),
    );
  }
}
