
import 'package:flutter/material.dart';
import 'package:notes_application/theame/app_theame.dart';
 

class EmptyNotes extends StatelessWidget {
  final bool isSearching;

  const EmptyNotes({
    super.key,
    required this.isSearching,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: const Color(0xFFF0EAF9),
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Icon(
              Icons.note_alt_outlined,
              color: AppTheme.primaryColor,
              size: 55,
            ),
          ),

          const SizedBox(height: 18),

          Text(
            isSearching
                ? "لم يتم العثور على ملاحظة"
                : "لا توجد ملاحظات حتى الآن",
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            isSearching
                ? "جرّب البحث بكلمات أخرى"
                : "اضغط على زر ملاحظة جديدة للبدء",
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
