import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Text("Favorite cards"),
        ),
        body: Column(
          children: [
            FavoriteCard(), 

            SizedBox(height: 10), 

            FavoriteCard(), 

            SizedBox(height: 10), 

            FavoriteCard(), 
          ],
        ),
      ),
    ));

class FavoriteCard extends StatefulWidget {
  const FavoriteCard({super.key});

  @override
  State<StatefulWidget> createState() => _FavoriteCardState(); 
}

class _FavoriteCardState extends State<FavoriteCard> {

  bool _isFavorite = false; 

  void _changeFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build

    return Container(
      decoration:  BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey), 

        ), 
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Expanded(
            flex: 7, 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'title', 
                  style: TextStyle(
                    color: Colors.blue, fontWeight: FontWeight.w800
                  ), 
                ),

                SizedBox(height: 10),
                Text('description') 
              ],
            ),
           ),
           IconButton(onPressed: _changeFavorite, 
           icon: Icon(
            _isFavorite ? Icons.favorite : Icons.favorite_border, 
            color: _isFavorite ? Colors.red : Colors.grey, 
           ),) 
        ],
      ),
    ); 
    
  }


}