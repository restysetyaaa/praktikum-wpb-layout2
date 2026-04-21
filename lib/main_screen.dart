import 'package:flutter/material.dart';
import 'detail_screen.dart';
import 'model/tourism_place.dart';


class MainScreen extends StatelessWidget {
  const MainScreen({Key? key}) : super (key:key);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        title: const Text('Wisata Bandung'),
      ),
       body: ListView.builder(
        itemCount: tourismPlaceList.length,
        itemBuilder: (context, index) {
          final TourismPlace place = tourismPlaceList[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return DetailScreen(place: place);
                  },
                ),
              );
            },
            child: listItem(place),
          );
        },
      ),
    );
  }
}

Widget listItem(TourismPlace place) {
  return Card(
        child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget> [
        Expanded(
          flex: 1,
          child: Image.asset(
            place.imageAsset,
            height: 120,
            fit: BoxFit.cover,
          ),
        ),
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.all(8.0), 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: <Widget> [
                  Text(
                    place.name,
                    style: const TextStyle(fontSize: 16.0),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(place.location),
                ],
            )
          ),
        ),
      ],
    ),
  );
}
