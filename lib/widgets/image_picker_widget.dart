// lib/widgets/image_picker_widget.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerWidget extends StatefulWidget {
  final int maxImages;
  final ValueChanged<List<String>> onImagesSelected;

  const ImagePickerWidget({
    Key? key,
    this.maxImages = 5,
    required this.onImagesSelected,
  }) : super(key: key);

  @override
  State<ImagePickerWidget> createState() => _ImagePickerWidgetState();
}

class _ImagePickerWidgetState extends State<ImagePickerWidget> {
  final ImagePicker _picker = ImagePicker();
  final List<String> _paths = [];

  Future<void> _pickFromCamera() async {
    if (_paths.length >= widget.maxImages) return;

    final XFile? picked = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );
    if (picked == null) return;

    setState(() {
      _paths.add(picked.path);
    });
    widget.onImagesSelected(List<String>.from(_paths));
  }

  Future<void> _pickFromGallery() async {
    if (_paths.length >= widget.maxImages) return;

    final List<XFile> picked = await _picker.pickMultiImage(
      imageQuality: 80,
    );
    if (picked.isEmpty) return;

    setState(() {
      for (final x in picked) {
        if (_paths.length < widget.maxImages) {
          _paths.add(x.path);
        }
      }
    });
    widget.onImagesSelected(List<String>.from(_paths));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ElevatedButton.icon(
              onPressed: _pickFromCamera,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Camera'),
            ),
            const SizedBox(width: 12),
            OutlinedButton.icon(
              onPressed: _pickFromGallery,
              icon: const Icon(Icons.photo_library),
              label: const Text('Gallery'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (_paths.isEmpty)
          Container(
            height: 100,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white24),
              color: Colors.white.withOpacity(0.05),
            ),
            child: const Text(
              'No images selected',
              style: TextStyle(color: Colors.white70),
            ),
          )
        else
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _paths.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final path = _paths[index];
                return Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(path),
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 2,
                      right: 2,
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            _paths.removeAt(index);
                          });
                          widget.onImagesSelected(
                              List<String>.from(_paths));
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.black54,
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(4),
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
      ],
    );
  }
}
