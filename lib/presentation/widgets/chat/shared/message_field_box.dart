import 'package:flutter/material.dart';

class MessageFieldBox extends StatelessWidget {
  final ValueChanged<String> onValue;
  const MessageFieldBox({super.key, required this.onValue});

  @override
  Widget build(BuildContext context) {
    final textController = TextEditingController();
    final FocusNode focus = FocusNode();

    final outlineBorder = OutlineInputBorder(
      borderSide: BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(20),
    );

    final inputDecoration = InputDecoration(
      hintText: 'End your message with "?"',
      enabledBorder: outlineBorder,
      focusedBorder: outlineBorder,
      filled: true,
      suffixIcon: IconButton(
        onPressed: () {
          final textValue = textController.value.text;
          textController.clear();
          focus.requestFocus();
          if (textValue.isNotEmpty) onValue(textValue);
        },
        icon: const Icon(Icons.send),
      ),
    );

    return TextFormField(
      textCapitalization: TextCapitalization.sentences,
      onTapOutside: (event) => focus.unfocus(),
      focusNode: focus,
      controller: textController,
      decoration: inputDecoration,
      onFieldSubmitted: (value) {
        if (value.isNotEmpty) onValue(value);
        textController.clear();
        focus.requestFocus();
      },
    );
  }
}
