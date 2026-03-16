import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mypig_farm/app_assets.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F8F2),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF549553),
        elevation: 0,
        title: const Text(
          'Events',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: GridView.count(
        crossAxisCount: 4,
        padding: const EdgeInsets.all(16),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
        children: const [
          EventTile(title: 'Pig List', assetPath: AppAssets.pigList),
          EventTile(title: 'Entry', assetPath: AppAssets.entry),
          EventTile(title: 'Exit', assetPath: AppAssets.exit),
          EventTile(title: 'Pakan', assetPath: AppAssets.pakan),
          EventTile(title: 'Kawin', assetPath: AppAssets.kawin),
          EventTile(
            title: 'Konfirmasi Bunting',
            assetPath: AppAssets.konfirmasi,
          ),
          EventTile(title: 'Lahir', assetPath: AppAssets.lahir),
          EventTile(title: 'Sapih', assetPath: AppAssets.sapi),
          EventTile(title: 'Obat', assetPath: AppAssets.obat),
          EventTile(title: 'Relocation', assetPath: AppAssets.realocation),
          EventTile(title: 'SPPB', assetPath: AppAssets.sppb),
          EventTile(title: 'Transfer', assetPath: AppAssets.transfer),
          EventTile(title: 'Inventory', assetPath: AppAssets.inventory),
          EventTile(title: 'Nafsu Makan', assetPath: AppAssets.nafsuMakan),
        ],
      ),
    );
  }
}

class EventTile extends StatelessWidget {
  const EventTile({super.key, required this.title, required this.assetPath});

  final String title;
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 2,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildIcon(assetPath),
          const SizedBox(height: 8),
          Flexible(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.black,
                height: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(String path) {
    const double size = 40;
    if (path.toLowerCase().endsWith('.svg')) {
      return SvgPicture.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.contain,
      );
    }
    return Image.asset(path, width: size, height: size, fit: BoxFit.contain);
  }
}
