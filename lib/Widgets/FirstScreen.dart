import 'package:flutter/material.dart';
import 'package:lab10/Widgets/PreviewScreen.dart';

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {

  final TextEditingController _textController = TextEditingController(text: 'Demo');
  double _fontSize = 35.0;

  void _showResultDialog(String title) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Image.network(
            'https://emojiisland.com/cdn/shop/products/Robot_Emoji_Icon_abe1111a-1293-4668-bdf9-9ceb05cff58e_large.png?v=1571606090',
            height: 50,
          ),
          title: Text(title),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  void _navigateToPreview() async {
    if (_textController.text.isEmpty) {
      _showResultDialog('Error: Please enter text.');
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PreviewScreen(
          text: _textController.text,
          fontSize: _fontSize,
        ),
      ),
    );

    PreviewResult finalResult = (result is PreviewResult) ? result : PreviewResult.unknown;

    String dialogText;

    switch (finalResult) {
      case PreviewResult.ok:
        dialogText = 'Cool!';
        break;
      case PreviewResult.cancel:
        dialogText = 'Let\'s try something else.';
        break;
      case PreviewResult.unknown:
      default:
        dialogText = 'Don\'t know what to say.';
        break;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showResultDialog(dialogText);
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Text previewer'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,


          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text('Text:'),
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                hintText: 'Enter some text',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Text('Font size: ${_fontSize.toStringAsFixed(0)}'),
            Slider(
              value: _fontSize,
              min: 10,
              max: 100,
              divisions: 90,
              label: _fontSize.round().toString(),
              onChanged: (double value) {
                setState(() {
                  _fontSize = value;
                });
              },
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: _navigateToPreview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                ),
                child: const Text('Preview'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}