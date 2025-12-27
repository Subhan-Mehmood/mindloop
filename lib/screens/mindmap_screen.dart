import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import '../constants/custom_app_bar.dart';
import '../constants/mindmap_widget.dart';

class MindMapScreen extends StatefulWidget {
  const MindMapScreen({super.key});

  @override
  State<MindMapScreen> createState() => _MindMapScreenState();
}

class _MindMapScreenState extends State<MindMapScreen> {
  final List<Map<String, dynamic>> _mindMapItems = [
    {
      'title': 'Idea',
      'isExpanded': false,
      'color': AppColors.violetLightHover,
      'subIdeas': [
        {
          'title': 'Sub Idea',
          'isExpanded': false,
          'color': AppColors.redLightActive,
          'subItems': ['Sub Idea', 'Sub Idea', 'Sub Idea'],
        },
        {
          'title': 'Sub Idea',
          'isExpanded': false,
          'color': AppColors.redLightActive,
          'subItems': ['Sub Idea', 'Sub Idea'],
        },
      ],
    },
    {
      'title': 'Idea',
      'isExpanded': false,
      'color': AppColors.violetLightHover,
      'subIdeas': [
        {
          'title': 'Sub Idea',
          'isExpanded': false,
          'color': AppColors.redLightActive,
          'subItems': [
            'Sub Idea',
            'Sub Idea',
            'Sub Idea',
            'Sub Idea',
          ],
        },
        {
          'title': 'Sub Idea',
          'isExpanded': false,
          'color': AppColors.redLightActive,
          'subItems': ['Sub Idea', 'Sub Idea'],
        },
      ],
    },
    {
      'title': 'Idea',
      'isExpanded': false,
      'color': AppColors.violetLightHover,
      'subIdeas': [
        {
          'title': 'Sub Idea',
          'isExpanded': false,
          'color': AppColors.redLightActive,
          'subItems': ['Sub Idea', 'Sub Idea'],
        },
        {
          'title': 'Sub Idea',
          'isExpanded': false,
          'color': AppColors.redLightActive,
          'subItems': ['Sub Idea', 'Sub Idea', 'Sub Idea'],
        },
        {
          'title': 'Sub Idea',
          'isExpanded': false,
          'color': AppColors.redLightActive,
          'subItems': ['Sub Idea'],
        },
      ],
    },
  ];

  void _toggleMainExpansion(int index) {
    setState(() {
      _mindMapItems[index]['isExpanded'] = !_mindMapItems[index]['isExpanded'];
    });
  }

  void _toggleSubExpansion(int mainIndex, int subIndex) {
    setState(() {
      _mindMapItems[mainIndex]['subIdeas'][subIndex]['isExpanded'] =
      !_mindMapItems[mainIndex]['subIdeas'][subIndex]['isExpanded'];
    });
  }

  void _onMindMapNodeTap(String nodeName) {
    // Handle node tap from the mind map
    print('Mind Map Node tapped: $nodeName');
    // You can add additional functionality here, like expanding corresponding sections
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'Mind Map'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Use the separate MindMapWidget
            MindMapWidget(onNodeTap: _onMindMapNodeTap),

            // Expandable containers section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                children: List.generate(_mindMapItems.length, (mainIndex) {
                  final item = _mindMapItems[mainIndex];
                  return _buildMainExpandableContainer(
                    title: item['title'],
                    isExpanded: item['isExpanded'],
                    color: item['color'],
                    subIdeas: item['subIdeas'],
                    onTap: () => _toggleMainExpansion(mainIndex),
                    mainIndex: mainIndex,
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildMainExpandableContainer({
    required String title,
    required bool isExpanded,
    required Color color,
    required List<dynamic> subIdeas,
    required VoidCallback onTap,
    required int mainIndex,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            title: Row(
              children: [
                Text(
                  title,
                  style: AppFonts.Sub1.copyWith(
                    color: AppColors.redDarkActive,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            trailing: GestureDetector(
              onTap: onTap,
              child: Image.asset(
                isExpanded
                    ? 'assets/icons/arrow-up.png'
                    : 'assets/icons/arrow-down.png',
                width: 20,
                height: 20,
                color: AppColors.greyDarker,
              ),
            ),
          ),
          if (isExpanded) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: List.generate(subIdeas.length, (subIndex) {
                  final subIdea = subIdeas[subIndex];
                  return _buildSubExpandableContainer(
                    title: subIdea['title'],
                    isExpanded: subIdea['isExpanded'],
                    color: subIdea['color'],
                    subItems: subIdea['subItems'],
                    onTap: () => _toggleSubExpansion(mainIndex, subIndex),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  Widget _buildSubExpandableContainer({
    required String title,
    required bool isExpanded,
    required Color color,
    required List<String> subItems,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            title: Text(
              title,
              style: AppFonts.LabelH.copyWith(
                color: AppColors.greyDarker,
                fontWeight: FontWeight.bold,
              ),
            ),
            trailing: GestureDetector(
              onTap: onTap,
              child: Image.asset(
                isExpanded
                    ? 'assets/icons/arrow-up.png'
                    : 'assets/icons/arrow-down.png',
                width: 20,
                height: 20,
                color: AppColors.greyDarker,
              ),
            ),
          ),
          if (isExpanded) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: subItems
                    .map((item) => _buildFinalSubItem(item))
                    .toList(),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }

  Widget _buildFinalSubItem(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.greenLight,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppFonts.Label.copyWith(color: AppColors.greyDarker),
            ),
          ),
        ],
      ),
    );
  }
}