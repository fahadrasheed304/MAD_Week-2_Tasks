import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bidding App',
      home: Scaffold(
        appBar: AppBar(title: Text('Maximum Bid App')),
        body: Center(child: MaximumBid()),
      ),
    );
  }
}

class MaximumBid extends StatefulWidget {
  @override
  _MaximumBidState createState() => _MaximumBidState();
}

class _MaximumBidState extends State<MaximumBid> {
  double _maxBid = 0.0;

  void _increaseMyMaxBid() {
    setState(() {
      _maxBid += 50.0; // Logic to increase bid by 50
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        Text('My Maximum Bid: \$$_maxBid', style: TextStyle(fontSize: 24)),
        SizedBox(height: 20),
        // Note: FlatButton is deprecated in newer Flutter, use TextButton or ElevatedButton if this fails
        TextButton.icon(
          onPressed: () => _increaseMyMaxBid(),
          icon: Icon(Icons.add_circle, size: 30),
          label: Text('Increase Bid', style: TextStyle(fontSize: 20)),
        ),
      ],
    );
  }
}