import 'package:firebase_all_services/api/firebase_storage/firebase_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ImagePost extends StatelessWidget {
  const ImagePost({super.key, required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Consumer<FirebaseStorageService>(
      builder: (ctx, storageService, child) => Container(
        decoration: BoxDecoration(color: Colors.grey.shade200),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            // delete button
            IconButton(
              onPressed: () => storageService.deleteImage(imageUrl),
              icon: Icon(Icons.delete),
            ),

            // image post
            Image.network(
              imageUrl,
              fit: BoxFit.fitWidth,
              loadingBuilder: (context, child, loadingProgress) {
                // loading
                if (loadingProgress != null) {
                  return SizedBox(
                    height: 300,
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    ),
                  );
                } else {
                  return child;
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
