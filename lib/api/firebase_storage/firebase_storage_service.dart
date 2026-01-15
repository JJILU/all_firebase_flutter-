import 'dart:io';
import 'dart:math';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FirebaseStorageService extends ChangeNotifier {
  // firebase storage
  final firebaseStorage = FirebaseStorage.instance;

  //  images are stored in firebase as download URLS
  List<String> _imageUrls = [];

  // loading status
  bool _isloading = false;

  // uploading status
  bool _isUploading = false;

  // GETTERS
  List<String> get imageUrls => _imageUrls;
  bool get isloading => _isloading;
  bool get isUploading => _isUploading;

  // READ IMAGES
  Future<void> fetchImages() async {
    // start loading..
    _isloading = true;

    // get the list under the directory: uploaded_images/
    final ListResult result = await firebaseStorage
        .ref('uploaded_images')
        .listAll();

    // get the download url for each image
    final urls = await Future.wait(
      result.items.map((image) => image.getDownloadURL()),
    );

    // 🔥 assign urls to your list
  _imageUrls = urls;

    // loadin finished
    _isloading = false;

    // update UI
    notifyListeners();
  }

  // DELETE IMAGES
  /// images are stored as download images 
  /// https://firebasestorage.googleapis/...../uploaded_images/image_name.png

  String extractedPathFromUrl(String url) {
    Uri uri = Uri.parse(url);

    // extracting the part of the url we need
    String encodedPath = uri.pathSegments.last;

    // url decoding the path
    return Uri.decodeComponent(encodedPath);
  }

  Future<void> deleteImage(String imageUrl) async {
    try {
      // remove from local list
      _imageUrls.remove(imageUrl);
      notifyListeners(); // update UI immediately

      // get path name and delete from firebase
      final String path = extractedPathFromUrl(imageUrl);
      await firebaseStorage.ref(path).delete();
    } catch (e) {
      print("Error deleting image: $e");

      // update UI
      notifyListeners();
    }
  }

  // UPLOAD IMAGES
  Future<void> uploadingImage() async {
    //  start uploading..
    _isUploading = true;

    // update UI
    notifyListeners();

    // pick an image
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image == null) return; // user cancelled the picker

    File file = File(image.path);

    try {
      //  define the path in storage
      String filePath = 'uploaded_images/${DateTime.now()}.png';

      // upload the file to firebase storage
      await firebaseStorage.ref(filePath).putFile(file);

      // after uploading,fetch the download URL
      String downloadUrl = await firebaseStorage.ref(filePath).getDownloadURL();

      // update the image urls and ui
      _imageUrls.add(downloadUrl);
      notifyListeners();
    } catch (e) {
      print("Error deleting image: $e");
    } finally {
      _isUploading = false;
      //  update ui
      notifyListeners();
    }
  }
}
