 
import 'package:flutter/material.dart';
import '../theame/app_theame.dart';

class NoteTextField extends StatelessWidget {
  final String title;
  final String hintText;
  final TextEditingController controller;
  final int minLines;
  final int? maxLines;

  const NoteTextField({
    super.key,
    required this.title,
    required this.hintText,
    required this.controller,
    this.minLines = 1,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: controller,
            minLines: minLines,
            maxLines: maxLines,
            keyboardType: maxLines == 1
                ? TextInputType.text
                : TextInputType.multiline,
            textAlign: TextAlign.right,
            textAlignVertical: TextAlignVertical.top,
            decoration: InputDecoration(
              hintText: hintText,
              hintTextDirection: TextDirection.rtl,
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }
}
