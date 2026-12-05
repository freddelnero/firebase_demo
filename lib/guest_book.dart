import 'dart:async';

import 'package:flutter/material.dart';

import 'src/widgets.dart';

import 'guest_book_message.dart';

class GuestBook extends StatefulWidget {
  const GuestBook({
    super.key,
    required this.addMessage,
    required this.messages,
  });

  final FutureOr<void> Function(String message, {required Color color})
  addMessage;
  // it is a list of GuestBookMessage objects that will be displayed in the guest book
  // it is passed as a parameter to the GuestBook widget when it is created
  // color is treated as a new parameter that is passed to the addMessage function when a new message is added to the guest book

  final List<GuestBookMessage> messages; // new

  @override
  State<GuestBook> createState() => _GuestBookState();
}

class _GuestBookState extends State<GuestBook> {
  final _formKey = GlobalKey<FormState>(debugLabel: '_GuestBookState');
  final _controller = TextEditingController();
  Color _selectedColor = Colors.black;
  //save the selected color in a variable and uses black as the default color for the messages

  @override
  Widget build(BuildContext context) {
    // Modify from here...
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text('Select a color for your message:'),
            const SizedBox(width: 8),
            DropdownButton<Color>(
              // the dropdown menu that allows the user to select a color for their message
              value: _selectedColor,
              items: const [
                DropdownMenuItem(value: Colors.black, child: Text('Black')),
                DropdownMenuItem(value: Colors.blue, child: Text('Blue')),
                DropdownMenuItem(value: Colors.red, child: Text('Red')),
                DropdownMenuItem(value: Colors.green, child: Text('Green')),
                // only added a few colors for the extension
              ],
              onChanged: (color) {
                if (color == null) return;
                setState(() {
                  //when the color is selected, the state of the widget is updated and the selected color is saved in
                  // the _selectedColor variable
                  _selectedColor = color;
                });
              },
            ),
          ],
        ),
        // ...to here.
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Form(
            key: _formKey,
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Leave a message',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter your message to continue';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 8),
                StyledButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      await widget.addMessage(
                        _controller.text,
                        color: _selectedColor,
                      );
                      _controller.clear();
                      // send the message and color to the addMessage function and it should
                      // clear the text field after the message is sent
                    }
                  },
                  child: Row(
                    children: [
                      Icon(Icons.send),
                      SizedBox(width: 4),
                      Text('SEND'),
                    ],
                  ),
                ),
              ],
            ), // Row
          ), // Form
        ), // Padding
        // Modify from here...
        const SizedBox(height: 8),
        for (var message in widget.messages)
          Text(
            '${message.name}: ${message.message}',
            // it display the name and message of the user who sent the message
            style: TextStyle(color: message.color),
          ),
        const SizedBox(height: 8),
      ],
      // ...to here.
    ); // Column
  }
}
