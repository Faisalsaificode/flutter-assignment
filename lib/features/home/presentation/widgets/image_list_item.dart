import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../models/picsum_image.dart';

class ImageListItem extends StatelessWidget {
  final PicsumImage image;
  final TextStyle titleStyle;
  final TextStyle descStyle;

  const ImageListItem({
    super.key,
    required this.image,
    required this.titleStyle,
    required this.descStyle,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final aspectH = image.height.toDouble();
    final aspectW = image.width.toDouble();
    final computedHeight = aspectW == 0 ? 200 : screenWidth * (aspectH / aspectW);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: screenWidth - 24,
            height: computedHeight.toDouble(),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: image.downloadUrl,
                fit: BoxFit.cover,
                placeholder: (c, _) => const Center(child: CircularProgressIndicator()),
                errorWidget: (c, _, __) => const Center(child: Icon(Icons.broken_image)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(image.author.isEmpty ? 'Unknown Author' : image.author, style: titleStyle),
          const SizedBox(height: 4),
          Text(
            'ID: ${image.id}  •  ${image.width}×${image.height}',
            style: descStyle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
