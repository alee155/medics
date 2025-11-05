import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TermsCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;

  const TermsCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: value,
      onChanged: onChanged,
      activeColor: const Color(0xFF199A8E),
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      checkboxShape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(4.r),
      ),
      side: WidgetStateBorderSide.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const BorderSide(color: Color(0xFF199A8E), width: 2);
        }
        return const BorderSide(color: Color(0xFFD3D6DA), width: 2);
      }),
      title: RichText(
        text: TextSpan(
          style: TextStyle(fontSize: 14.sp, color: Color(0xFF3B4453)),
          children: [
            const TextSpan(text: "I agree to the medidoc "),
            TextSpan(
              text: "Terms of Service",
              style: const TextStyle(
                color: Color(0xFF199A8E),
                fontWeight: FontWeight.w600,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  debugPrint("Terms of Service clicked");
                },
            ),
            TextSpan(text: " and "),
            TextSpan(
              text: "Privacy Policy",
              style: const TextStyle(
                color: Color(0xFF199A8E),
                fontWeight: FontWeight.w600,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  debugPrint("Privacy Policy clicked");
                },
            ),
          ],
        ),
      ),
    );
  }
}
