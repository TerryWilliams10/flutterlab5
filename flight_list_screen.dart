import 'package:flutter/material.dart';

class FlightListScreen extends StatelessWidget {
  final List<Map<String, String>> flights = [
    {'flightNo': 'AI202', 'route': 'Delhi → Mumbai', 'time': '10:00 AM'},
    {'flightNo': 'SG145', 'route': 'Chennai → Bangalore', 'time': '1:30 PM'},
    {'flightNo': '6E512', 'route': 'Kolkata → Pune', 'time': '5:45 PM'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Available Flights')),
      body: ListView.builder(
        itemCount: flights.length,
        itemBuilder: (context, index) {
          final flight = flights[index];
          return Card(
            child: ListTile(
              title: Text(flight['route']!),
              subtitle: Text('${flight['flightNo']}  |  ${flight['time']}'),
              trailing: Icon(Icons.arrow_forward),
              onTap: () {
                Navigator.pushNamed(context, '/details', arguments: flight);
              },
            ),
          );
        },
      ),
    );
  }
}
