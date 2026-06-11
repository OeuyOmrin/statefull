import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Custom buttons"),
        ),
        body: Column(
          children: [
            SelectableButton(),

            SizedBox(height: 10), 

            SelectableButton(),
            
            SizedBox(height: 10), 

            SelectableButton(),
          ],

        ), 
         
      ),
    ));

class SelectableButton extends StatefulWidget {
  const SelectableButton({super.key});

  @override
  State<SelectableButton> createState() => _SelectableButtonState();
}

class _SelectableButtonState extends State<SelectableButton> {

  bool _isSelected = false; 

  String get _text => _isSelected ? "Selected" : "Not Selected"; 
  Color get _textColor => _isSelected ? Colors.white : Colors.black; 
  Color get _backgroundColor => _isSelected ? Colors.blue[500]! : Colors.blue[100]!; 

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Center(
      child: SizedBox(
                width: 400,
                height: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _backgroundColor,
                  ),
                    onPressed: () => {

                      setState(() {
                        _isSelected = !_isSelected;
                      })
                    },
                    child: Text(
                      _text, 
                      style: TextStyle(color: _textColor),
                    ),
                    ),
              ),
    ); 
  }


}