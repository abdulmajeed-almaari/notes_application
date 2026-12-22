import 'package:flutter/material.dart';
import 'package:notes_application/theame/app_theame.dart';

class NoteDetailsScreen extends StatefulWidget {
  final Map note;

  const NoteDetailsScreen({
    super.key,
    required this.note,
  });

  @override
  State<NoteDetailsScreen> createState() =>
      _NoteDetailsScreenState();
}

class _NoteDetailsScreenState
    extends State<NoteDetailsScreen> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.note["title"].toString(),
    );

    contentController = TextEditingController(
      text: widget.note["conect"].toString(),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  // حفظ التعديلات
  void saveChanges() {
    String title = titleController.text.trim();
    String content = contentController.text.trim();

    if (title.isEmpty || content.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("يرجى كتابة العنوان والمحتوى"),
          backgroundColor: AppTheme.primaryColor,
        ),
      );
      return;
    }

    Navigator.pop(context, {
      "title": title,
      "conect": content,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,

      appBar: AppBar(
        title: const Text("تفاصيل الملاحظة"),
        actions: [
          IconButton(
            onPressed: saveChanges,
            icon: const Icon(
              Icons.check_circle_outline,
              size: 28,
            ),
            tooltip: "حفظ التعديلات",
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),

            const Text(
              "عدّل أفكارك ✨",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "يمكنك تعديل عنوان الملاحظة ومحتواها.",
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.hintColor,
              ),
            ),

            const SizedBox(height: 25),

            // عنوان الملاحظة
            _buildTextField(
              title: "عنوان الملاحظة",
              hint: "عنوان الملاحظة",
              controller: titleController,
            ),

            const SizedBox(height: 18),

            // محتوى الملاحظة
            _buildTextField(
              title: "المحتوى",
              hint: "اكتب محتوى الملاحظة هنا...",
              controller: contentController,
              minLines: 12,
              maxLines: null,
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  // تصميم حقل الكتابة
  Widget _buildTextField({
    required String title,
    required String hint,
    required TextEditingController controller,
    int minLines = 1,
    int? maxLines = 1,
  }) {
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
              hintText: hint,
              hintTextDirection: TextDirection.rtl,
              border: InputBorder.none,
            ),
          ),
        ],
      ),
    );
  }
}

