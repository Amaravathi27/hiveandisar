import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_demo/hive/hive_model.dart';

// class HiveHomeScreen extends StatefulWidget {
//   const HiveHomeScreen({super.key});

//   @override
//   State<HiveHomeScreen> createState() => _HiveHomeScreenState();
// }

// class _HiveHomeScreenState extends State<HiveHomeScreen> {
//   Future<String> saveImageLocal(XFile pickedImage) async {
//     final directory = await getApplicationDocumentsDirectory();

//     final filename = DateTime.now().millisecondsSinceEpoch.toString();

//     final savedImage = await File(
//       pickedImage.path,
//     ).copy('${directory.path}/$filename.png');

//     return savedImage.path;
//   }

//   Future<void> saveImagedata({
//     required XFile pickedImage,
//     required double lat,
//     required double lan,
//   }) async {
//     final imagePath = await saveImageLocal(pickedImage);

//     final imageData = ImageModel(
//       imagePath: imagePath,
//       latitude: lat,
//       longitude: lan,
//       createAt: DateTime.now(),
//     );

//     final box = Hive.box<ImageModel>('imageBox');
//     await box.add(imageData);
//   }

//   @override
//   Widget build(BuildContext context) {

//     final box = Hive.box<ImageModel>('imageBox');

//     return Scaffold(
//       appBar: AppBar(title: Text('Home Screen')),
//       body: Column(
//         children: [
//           Center(
//             child: ElevatedButton.icon(
//               icon: Icon(Icons.camera_alt_rounded),
//               onPressed: () async {

//               },

//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Theme.of(context).colorScheme.primary,
//                 foregroundColor: Colors.white,

//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 textStyle: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//               label: const Text("Capture"),
//             ),
//           ),

//           Expanded(child: ListView.builder(itemBuilder: (context,index){
//             final item = box.getAt(index);

//             return Card(

//               child: Column(
//                 children: [
//                   Image.file(File(item!.imagePath)),
//           Text("Latitude: ${item.latitude}"),
//           Text("Longitude: ${item.longitude}"),
//           // Text("Time: ${item.createdAt}"),
//                 ],
//               ),
//             );
//           }))
//         ],
//       ),
//     );
//   }
// }

class ImageCaptureScreen extends StatefulWidget {
  const ImageCaptureScreen({super.key});

  @override
  State<ImageCaptureScreen> createState() => _ImageCaptureScreenState();
}

class _ImageCaptureScreenState extends State<ImageCaptureScreen> {
  Future<void> captureAndSave() async {
    final picker = ImagePicker();
    final XFile? pickedImage = await picker.pickImage(
      source: ImageSource.camera,
    );

    if (pickedImage == null) return;

    LocationPermission permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final directory = await getApplicationDocumentsDirectory();

    final fileName = DateTime.now().millisecondsSinceEpoch.toString();

    final savedImage = await File(
      pickedImage.path,
    ).copy('${directory.path}/$fileName.png');

    final imageData = ImageModel(
      imagePath: savedImage.path,
      latitude: position.latitude,
      longitude: position.longitude,
      createAt: DateTime.now(),
    );

    final box = Hive.box<ImageModel>('imagesBox');
    await box.add(imageData);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<ImageModel>('imagesBox');

    return Scaffold(
      appBar: AppBar(
        title: const Text("Capture Image"),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: captureAndSave,
            child: const Text("Capture & Save"),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: ListView.builder(
              itemCount: box.length,
              itemBuilder: (context, index) {
                final item = box.getAt(index);
                if (item == null) return const SizedBox();

                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: FileImage(File(item.imagePath)),
                    ),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Latitude: ${item.latitude}"),
                        Text("Longitude: ${item.longitude}"),
                        Text("Time: ${item.createAt}"),

                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                  // Column(
                  //   children: [

                  //     Image.file(
                  //       File(item.imagePath),
                  //       height: 200,
                  //       fit: BoxFit.cover,
                  //     ),

                  //     Text("Latitude: ${item.latitude}"),
                  //     Text("Longitude: ${item.longitude}"),
                  //     Text("Time: ${item.createAt}"),

                  //     const SizedBox(height: 10),
                  //   ],
                  // ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
