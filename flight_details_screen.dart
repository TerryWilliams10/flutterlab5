import 'package:flutter/material.dart';

class FlightDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final flight =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;

    return Scaffold(
      appBar: AppBar(title: Text('Flight Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Flight No: ${flight['flightNo']}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text('Route: ${flight['route']}', style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text(
              'Departure Time: ${flight['time']}',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/confirmation',
                    arguments: flight,
                  );
                },
                child: Text('Book This Flight'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
