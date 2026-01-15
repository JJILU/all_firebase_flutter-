import 'package:firebase_all_services/api/firebase_storage/firebase_storage_service.dart';
import 'package:firebase_all_services/components/image_post.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class StorageItems extends StatefulWidget {
  const StorageItems({super.key});

  @override
  State<StorageItems> createState() => _StorageItemsState();
}

class _StorageItemsState extends State<StorageItems> {
  @override
  void initState() {
    super.initState();

    fetchImages();
  }

  Future<void> fetchImages() async {
    await Provider.of<FirebaseStorageService>(
      context,
      listen: false,
    ).fetchImages();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FirebaseStorageService>(
      builder: (context, storageService, child) {
        // list of all image urls
        final List<String> imageUrls = storageService.imageUrls;

        // home page ui
        return Scaffold(
          floatingActionButton: FloatingActionButton(
            child: Icon(Icons.upload),
            onPressed: () => storageService.uploadingImage(),
          ),
          body: ListView.builder(
            itemCount: imageUrls.length,
            itemBuilder: (ctx, index) {
              // get each individual image
              final String imageUrl = imageUrls[index];

              return ImagePost(imageUrl: imageUrl);
            },
          ),
        );
      },
    );
  }
}
