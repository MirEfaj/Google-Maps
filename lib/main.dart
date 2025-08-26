import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late GoogleMapController _map_controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(23.7688475, 90.4224783),
          zoom: 16,
        ),
        onMapCreated: (GoogleMapController controller) {
          _map_controller = controller;
        },
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        mapType: MapType.normal,
        onCameraMove: (CameraPosition cameraPosition) {
          print(cameraPosition);
        },
        onCameraIdle: () {
          print("Fetching data");
        },
        onTap: (LatLng) {
          print(LatLng);
        },
        markers: <Marker>{
          Marker(
            markerId: MarkerId("my-office"),
            position: LatLng(23.838839835357646, 90.36606488384469),
            draggable: true,
            flat: false,
            onTap: () {
              print("Tapped in my office marker");
            },
            onDrag: (LatLng latlng) {
              print(latlng);
            },
            onDragEnd: (LatLng latlng) {
              print(latlng);
            },
            onDragStart: (LatLng latlng) {
              print(latlng);
            },
            infoWindow: InfoWindow(title: "My office"),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueBlue,
            ),
          ),
          Marker(
            markerId: MarkerId("rampora"),
            position: LatLng(23.7664608933631, 90.42210929095745),
            infoWindow: InfoWindow(title: "Rampora Bridge"),
          ),
          Marker(
            markerId: MarkerId("home"),
            position: LatLng(23.764517333506777, 90.42605649679899),
            infoWindow: InfoWindow(title: "My-Home"),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueBlue,
            ),
          ),
          Marker(
            markerId: MarkerId("intersection"),
            position: LatLng(23.767245796108046, 90.42322173714638),
            infoWindow: InfoWindow(title: "Rampora intersection"),
          ),
          Marker(
            markerId: MarkerId("b tv"),
            position: LatLng(23.766199769469083, 90.42415983974934),
            infoWindow: InfoWindow(title: "B-TV"),
            icon: BitmapDescriptor.defaultMarkerWithHue(
              BitmapDescriptor.hueGreen,
            ),
          ),
          Marker(
            markerId: MarkerId("hatir-jhil"),
            position: LatLng(23.769640671425726, 90.42135894298553),
            infoWindow: InfoWindow(title: "Hatir jhil"),
            draggable: true,
          ),
        },
        circles: <Circle>{
          Circle(
            circleId: CircleId("read-zone"),
            center: LatLng(23.76590949481906, 90.42460978031158),
            fillColor: Colors.red.shade50,
            strokeColor: Colors.red,
            radius: 200,
            strokeWidth: 2,
            consumeTapEvents: true,
          ),
          Circle(
            circleId: CircleId("read-zone-2"),
            center: LatLng(23.77202046797989, 90.42154937982559),
            fillColor: Colors.red.shade50,
            strokeColor: Colors.red,
            radius: 100,
            strokeWidth: 2,
            consumeTapEvents: true,
          ),
        },
        polylines: <Polyline>{
          Polyline(
            polylineId: PolylineId("MY-ROAD"),
            points: [
              LatLng(23.764517333506777, 90.42605649679899),
              LatLng(23.76432923563011, 90.42594451457262),
              LatLng(23.764151263489946, 90.42628012597561),
              LatLng(23.76562719749813, 90.42723063379526),
              LatLng(23.767632108894645, 90.42307823896408),
              LatLng(23.770377688885333, 90.42470298707485),
              LatLng(23.770344550804435, 90.42289115488529),
              LatLng(23.769718914526504, 90.42290959507227),
            ],
            width: 6,
            jointType: JointType.round,
            endCap: Cap.roundCap,
            color: Colors.green,
          ),
        },
        polygons: <Polygon>{
          Polygon(
            polygonId: PolygonId("Restricted area"),
            points: [
              LatLng(23.76936083689196, 90.42797964066267),
              LatLng(23.770107060977697, 90.42533095926046),
              LatLng(23.7684062652202, 90.42469963431358),
              LatLng(23.767452300226424, 90.42655739933252),
            ],
            fillColor: Colors.blue.shade50,
            strokeWidth: 2,
            strokeColor: Colors.blue,
            onTap: () {},
            consumeTapEvents: true,
          ),
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // _map_controller.moveCamera(
          //   CameraUpdate.newCameraPosition(
          //     CameraPosition(target: LatLng(23.7688475, 90.4224783), zoom: 16),
          //   ),
          // );

          _map_controller.animateCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: LatLng(23.7688475, 90.4224783), zoom: 16),
            ),
          );
        },
      ),
    );
  }
}
