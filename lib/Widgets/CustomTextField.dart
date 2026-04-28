import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? label;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int maxLines;
  final IconData? icon;
  final GestureTapCallback? onTap;
  final Widget? leading;
  final bool required;
  final bool isError;
  const CustomTextField({
    super.key,
    required this.controller,
    this.hintText = "",
    this.label,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.icon,
    this.maxLines = 1,
    this.onTap,
    this.leading,
    this.required= false,
    this.isError=false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        if (label != null) ...[
          Container(
            margin: const EdgeInsets.only(top: 5),
            child: Row(
              children: [
                if (leading != null) ...[
                  SizedBox(width: 22, height: 22, child: leading!),
                  const SizedBox(width: 8),
                ],
                Padding(
                  padding: const EdgeInsets.only(left:5),
                  child: Text(
                    label!,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                if (required) ...[
                  const SizedBox(width: 2),
                  const Text(
                    "*",
                    style: TextStyle(
                      color: Colors.red,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 6),
        ],
        // 👇 INPUT FIELD
        Container(
          margin: EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: isError
                  ? Colors.red
                  : const Color.fromRGBO(209, 213, 220, 1),
            ),

          ),
          padding: const EdgeInsets.only(top:5,bottom: 5),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            obscureText: obscureText,
            maxLines: maxLines,
            onTap: onTap,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hintText,
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              hintStyle: const TextStyle(
                color: Color.fromRGBO(10, 10, 10, 0.5),
                fontSize: 18,
              ),
              contentPadding: const EdgeInsets.only(top:10,bottom:10),
            ),
          ),
        ),
      ],
    );
  }
}