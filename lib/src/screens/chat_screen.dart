
import 'package:flutter/material.dart';

/// A StatefulWidget that provides a chat interface with an assistant.
///
/// This screen allows users to send messages and receive simulated responses.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

/// The State class for [ChatScreen].
///
/// Manages the text input, the list of messages, and simulates assistant responses.
class _ChatScreenState extends State<ChatScreen> {
  /// Controller for the message input field.
  final TextEditingController _controller = TextEditingController();

  /// List of messages in the chat, where each message is a map with 'text' and 'isMe' (sender) properties.
  final List<Map<String, dynamic>> _messages = [
    {'text': 'Hola, ¿en qué puedo ayudarte hoy?', 'isMe': false},
    {'text': 'Necesito información sobre un producto.', 'isMe': true},
  ];

  /// Sends the current message from the input field.
  ///
  /// Adds the user's message to the chat, clears the input, and then simulates
  /// a delayed response from the assistant.
  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _messages.add({'text': _controller.text, 'isMe': true});
        _controller.clear();
        // Simular respuesta del asistente después de 1 segundo.
        Future.delayed(Duration(seconds: 1), () {
          setState(() {
            _messages.add({'text': 'Claro, ¿qué producto te interesa?', 'isMe': false});
          });
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat con Asistente'),
      ),
      body: Column(
        children: [
          /// Expanded widget to allow the message list to take available vertical space.
          Expanded(
            /// Displays the list of chat messages.
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return Align(
                  /// Aligns messages to the right for the user and left for the assistant.
                  alignment: message['isMe'] ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 4.0),
                    padding: EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: message['isMe'] ? Colors.amber[100] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Text(message['text']),
                  ),
                );
              },
            ),
          ),
          /// Input area for typing and sending messages.
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                /// Text input field for messages.
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Escribe tu mensaje...', 
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                SizedBox(width: 8),
                /// Send message button.
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
