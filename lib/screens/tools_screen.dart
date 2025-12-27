import 'package:flutter/material.dart' hide ButtonStyle;
import '../constants/app_colors.dart';
import '../constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/custom_navbar.dart';

class ToolsScreen extends StatefulWidget {
  const ToolsScreen({super.key});

  @override
  State<ToolsScreen> createState() => _ToolsScreenState();
}

class _ToolsScreenState extends State<ToolsScreen> {
  final Map<String, bool> _expandedSections = {
    'Core Tool': false,
    'Visual': false,
    'Audio': false,
    'Creative': false,
    'Applied': false,
  };

  final Map<String, List<ToolItem>> _toolsData = {
    'Core Tool': [
      ToolItem(name: 'core toggle 1', isEnabled: true),
      ToolItem(name: 'core toggle 2', isEnabled: false),
      ToolItem(name: 'core toggle 3', isEnabled: true),
    ],
    'Visual': [
      ToolItem(name: 'visual toggle 1', isEnabled: false),
      ToolItem(name: 'visual toggle 2', isEnabled: true),
      ToolItem(name: 'visual toggle 3', isEnabled: false),
    ],
    'Audio': [
      ToolItem(name: 'audio toggle 1', isEnabled: true),
      ToolItem(name: 'audio toggle 2', isEnabled: true),
      ToolItem(name: 'audio toggle 3', isEnabled: false),
    ],
    'Creative': [
      ToolItem(name: 'creative tool 1', isEnabled: false),
      ToolItem(name: 'creative tool 2', isEnabled: true),
      ToolItem(name: 'creative tool 3', isEnabled: false),
    ],
    'Applied': [
      ToolItem(name: 'applied feature 1', isEnabled: true),
      ToolItem(name: 'applied feature 2', isEnabled: false),
      ToolItem(name: 'applied feature 3', isEnabled: true),
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(title: 'Tools'),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildExpandableContainers(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableContainers() {
    return Column(
      children: _toolsData.entries.map((entry) {
        final sectionName = entry.key;
        final tools = entry.value;
        final isExpanded = _expandedSections[sectionName] ?? false;

        return Column(
          children: [
            _buildExpandableContainer(
              title: sectionName,
              isExpanded: isExpanded,
              onTap: () {
                setState(() {
                  _expandedSections[sectionName] = !isExpanded;
                });
              },
              children: isExpanded
                  ? tools.map((tool) => _buildToolRow(tool)).toList()
                  : [],
            ),
            if (sectionName != _toolsData.keys.last) const SizedBox(height: 12),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildExpandableContainer({
    required String title,
    required bool isExpanded,
    required VoidCallback onTap,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            onTap: onTap,
            title: Text(
              title,
              style: AppFonts.Sub1.copyWith(
                color: AppColors.greyDarker,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: Image.asset(
              isExpanded
                  ? 'assets/icons/arrow-up.png'
                  : 'assets/icons/arrow-down.png',
              width: 24,
              height: 24,
              color: AppColors.greyDarker,
            ),
          ),
          if (isExpanded && children.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(children: children),
            ),
        ],
      ),
    );
  }

  Widget _buildToolRow(ToolItem tool) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Transform.scale(
            scale: 0.7,
            child: Switch(
              value: tool.isEnabled,
              onChanged: (bool value) {
                setState(() {
                  tool.isEnabled = value;
                });
              },
              activeColor: Colors.white,
              activeTrackColor: AppColors.blueNormalActive,
              inactiveThumbColor: AppColors.greyNormal,
              inactiveTrackColor: AppColors.greyLight,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
          SizedBox(width: 2),
          Expanded(
            child: Text(
              tool.name,
              style: AppFonts.B1.copyWith(color: AppColors.greyDarkActive),
            ),
          ),
        ],
      ),
    );
  }
}

class ToolItem {
  final String name;
  bool isEnabled;

  ToolItem({required this.name, required this.isEnabled});
}
