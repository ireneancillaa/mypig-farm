import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mypig_farm/app_assets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mypig_farm/controller/home_controller.dart';
import 'package:mypig_farm/models/role_item.dart';

String displayRoleName(String name) {
  return name.replaceAll('.', ' ');
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final RoleItem? role = Get.arguments as RoleItem?;
    final String displayName = role != null
        ? displayRoleName(role.name)
        : 'Admin';

    final double headerHeight = MediaQuery.paddingOf(context).top + 140;

    return SingleChildScrollView(
      child: Column(
        children: [
          HomeHeader(
            role: role,
            displayName: displayName,
            headerHeight: headerHeight,
          ),
          Transform.translate(
            offset: const Offset(0, -50),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x22000000),
                      blurRadius: 2,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Wrap(
                  runSpacing: 16,
                  children: [
                    MenuTile(title: 'Pig List', assetPath: AppAssets.pigList),
                    MenuTile(title: 'Keluar', assetPath: AppAssets.exit),
                    MenuTile(title: 'Pakan', assetPath: AppAssets.pakan),
                    MenuTile(title: 'Obat', assetPath: AppAssets.obat),
                    MenuTile(
                      title: 'Relocation',
                      assetPath: AppAssets.realocation,
                    ),
                    MenuTile(title: 'SPPB', assetPath: AppAssets.sppb),
                    MenuTile(
                      title: 'Inventory',
                      assetPath: AppAssets.inventory,
                    ),
                    MenuTile(title: 'Transfer', assetPath: AppAssets.transfer),
                  ],
                ),
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(0, -34),
            child: const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 14),
              child: SummaryTable(),
            ),
          ),
        ],
      ),
    );
  }
}

class HomeHeader extends GetView<HomeController> {
  const HomeHeader({
    super.key,
    required this.role,
    required this.displayName,
    required this.headerHeight,
  });

  final RoleItem? role;
  final String displayName;
  final double headerHeight;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: headerHeight,
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.paddingOf(context).top + 16,
        20,
        24,
      ),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppAssets.grass),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(
              initialFromName(role?.name ?? ''),
              style: const TextStyle(
                color: Color(0xFF549553),
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Obx(
                  () => Row(
                    children: [
                      const Icon(
                        Icons.access_time,
                        color: Colors.white,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        controller.nowText.value,
                        style: const TextStyle(
                          color: Color(0xFFF2F8F2),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MenuTile extends StatelessWidget {
  const MenuTile({super.key, required this.title, required this.assetPath});

  final String title;
  final String assetPath;

  @override
  Widget build(BuildContext context) {
    final width = (MediaQuery.sizeOf(context).width - 64) / 4;
    return SizedBox(
      width: width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFFE8EDDF),
              shape: BoxShape.circle,
            ),
            child: Center(child: AssetMenuIcon(assetPath: assetPath, size: 38)),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0D0D0D),
            ),
          ),
        ],
      ),
    );
  }
}

class AssetMenuIcon extends StatelessWidget {
  const AssetMenuIcon({super.key, required this.assetPath, required this.size});

  final String assetPath;
  final double size;

  @override
  Widget build(BuildContext context) {
    if (assetPath.toLowerCase().endsWith('.svg')) {
      return SvgPicture.asset(
        assetPath,
        width: size,
        height: size,
        fit: BoxFit.contain,
      );
    }
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
    );
  }
}

class SummaryTable extends StatelessWidget {
  static const _kTableBorderColor = Color(0xFFC8CDC8);
  static const _kSummaryRowColor = Color(0xFFD2DFC5);
  static const _kHeaderColor = Color(0xFF549553);
  static const _kTypeColumnFlex = 18;
  static const _kValueColumnFlex = 10;
  static const _kTotalColumnFlex = 13;

  const SummaryTable({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: _kTableBorderColor, width: 1),
        ),
        child: const Column(
          children: [
            SummaryStandardRow(
              backgroundColor: _kHeaderColor,
              cells: [
                SummaryCellData('Type', alignLeft: true, header: true),
                SummaryCellData('S00', header: true),
                SummaryCellData('S10', header: true),
                SummaryCellData('S11', header: true),
                SummaryCellData('S12', header: true),
                SummaryCellData('Total', header: true, isTotal: true),
              ],
            ),
            SummaryStandardRow(
              cells: [
                SummaryCellData('Feed In', bold: true, alignLeft: true),
                SummaryCellData('120'),
                SummaryCellData('45'),
                SummaryCellData('30'),
                SummaryCellData('30'),
                SummaryCellData('225', bold: true, isTotal: true),
              ],
            ),
            SummaryStandardRow(
              cells: [
                SummaryCellData('Feed Used', bold: true, alignLeft: true),
                SummaryCellData('80'),
                SummaryCellData('20'),
                SummaryCellData('15'),
                SummaryCellData('15'),
                SummaryCellData('130', bold: true, isTotal: true),
              ],
            ),
            SummaryStandardRow(
              cells: [
                SummaryCellData('Trf In', bold: true, alignLeft: true),
                SummaryCellData('120'),
                SummaryCellData('45'),
                SummaryCellData('30'),
                SummaryCellData('30'),
                SummaryCellData('225', bold: true, isTotal: true),
              ],
            ),
            SummaryStandardRow(
              cells: [
                SummaryCellData('Trf Out', bold: true, alignLeft: true),
                SummaryCellData('80'),
                SummaryCellData('20'),
                SummaryCellData('15'),
                SummaryCellData('15'),
                SummaryCellData('130', bold: true, isTotal: true),
              ],
            ),
            SummaryStandardRow(
              backgroundColor: _kSummaryRowColor,
              cells: [
                SummaryCellData('Saldo', bold: true, alignLeft: true),
                SummaryCellData('80', bold: true, green: true),
                SummaryCellData('50', bold: true, green: true),
                SummaryCellData('30', bold: true, green: true),
                SummaryCellData('30', bold: true, green: true),
                SummaryCellData('190', bold: true, green: true, isTotal: true),
              ],
            ),
            SummaryMergedRow(label: 'FCR', value: '2.412'),
          ],
        ),
      ),
    );
  }
}

class SummaryCellData {
  const SummaryCellData(
    this.text, {
    this.header = false,
    this.bold = false,
    this.green = false,
    this.alignLeft = false,
    this.isTotal = false,
  });

  final String text;
  final bool header;
  final bool bold;
  final bool green;
  final bool alignLeft;
  final bool isTotal;
}

class SummaryStandardRow extends StatelessWidget {
  const SummaryStandardRow({
    super.key,
    required this.cells,
    this.backgroundColor,
  });

  final List<SummaryCellData> cells;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: List.generate(cells.length, (index) {
          final cell = cells[index];
          final isLastCell = index == cells.length - 1;
          final flex = index == 0
              ? SummaryTable._kTypeColumnFlex
              : cell.isTotal
              ? SummaryTable._kTotalColumnFlex
              : SummaryTable._kValueColumnFlex;

          return Expanded(
            flex: flex,
            child: SummaryBoxCell(
              text: cell.text,
              backgroundColor: backgroundColor,
              alignLeft: cell.alignLeft,
              bold: cell.header || cell.bold,
              green: cell.green,
              header: cell.header,
              showRightBorder: !isLastCell,
              showBottomBorder: true,
              compactHeader: cell.isTotal,
            ),
          );
        }),
      ),
    );
  }
}

class SummaryMergedRow extends StatelessWidget {
  const SummaryMergedRow({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: SummaryTable._kTypeColumnFlex,
            child: SummaryBoxCell(
              text: label,
              backgroundColor: SummaryTable._kSummaryRowColor,
              alignLeft: true,
              bold: true,
              showRightBorder: true,
              showBottomBorder: false,
            ),
          ),
          Expanded(
            flex:
                (SummaryTable._kValueColumnFlex * 4) +
                SummaryTable._kTotalColumnFlex,
            child: SummaryBoxCell(
              text: value,
              backgroundColor: SummaryTable._kSummaryRowColor,
              bold: true,
              green: true,
              showRightBorder: false,
              showBottomBorder: false,
            ),
          ),
        ],
      ),
    );
  }
}

class SummaryBoxCell extends StatelessWidget {
  const SummaryBoxCell({
    super.key,
    required this.text,
    this.backgroundColor,
    this.alignLeft = false,
    this.bold = false,
    this.green = false,
    this.header = false,
    this.showRightBorder = true,
    this.showBottomBorder = true,
    this.compactHeader = false,
  });

  final String text;
  final Color? backgroundColor;
  final bool alignLeft;
  final bool bold;
  final bool green;
  final bool header;
  final bool showRightBorder;
  final bool showBottomBorder;
  final bool compactHeader;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignLeft ? Alignment.centerLeft : Alignment.center,
      constraints: BoxConstraints(minHeight: header ? 56 : 50),
      padding: EdgeInsets.fromLTRB(
        alignLeft ? 14 : 6,
        header ? 10 : 10,
        alignLeft ? 10 : 6,
        header ? 10 : 10,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border(
          right: showRightBorder
              ? const BorderSide(
                  color: SummaryTable._kTableBorderColor,
                  width: 1,
                )
              : BorderSide.none,
          bottom: showBottomBorder
              ? const BorderSide(
                  color: SummaryTable._kTableBorderColor,
                  width: 1,
                )
              : BorderSide.none,
        ),
      ),
      child: Text(
        text,
        textAlign: alignLeft ? TextAlign.left : TextAlign.center,
        maxLines: header ? 1 : 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: header
              ? Colors.white
              : green
              ? const Color(0xFF549553)
              : const Color(0xFF1E1E1E),
          fontSize: header
              ? compactHeader
                    ? 12
                    : 13
              : 12,
          fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}

String initialFromName(String name) {
  final parts = name.split('.').where((part) => part.isNotEmpty).toList();
  if (parts.isEmpty) return 'NA';
  if (parts.length == 1) {
    return parts.first
        .substring(0, parts.first.length >= 2 ? 2 : 1)
        .toUpperCase();
  }
  return (parts[0][0] + parts[1][0]).toUpperCase();
}
