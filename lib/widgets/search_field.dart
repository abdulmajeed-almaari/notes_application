
import 'package:flutter/material.dart';
import 'package:notes_application/theame/app_theame.dart';


class SearchField extends StatelessWidget {
  final Function(String) onChanged;

  const SearchField({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: TextField(
        textAlign: TextAlign.right,

        onChanged: onChanged,

        decoration: const InputDecoration(
          hintText: "ابحث عن ملاحظة...",

          prefixIcon: Icon(
            Icons.search,
            color: AppTheme.primaryColor,
          ),

          border: InputBorder.none,

          contentPadding: EdgeInsets.symmetric(
            vertical: 16,
          ),
        ),
      ),
    );
  }
}
