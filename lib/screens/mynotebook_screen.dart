import 'package:flutter/material.dart' hide ButtonStyle;
import 'package:mindloop_ai/constants/app_colors.dart';
import 'package:mindloop_ai/constants/app_fonts.dart';
import 'package:mindloop_ai/constants/custom_app_bar.dart';
import 'package:mindloop_ai/constants/bottom_tip_banner.dart';

class NotebookScreen extends StatefulWidget {
  const NotebookScreen({super.key});

  @override
  State<NotebookScreen> createState() => _NotebookScreenState();
}

class _NotebookScreenState extends State<NotebookScreen> {
  final List<Subject> _subjects = [Subject(title: 'New Subject', subIdeas: [])];

  void _addNewSubject() {
    setState(() {
      _subjects.add(
        Subject(title: 'New Subject ${_subjects.length + 1}', subIdeas: []),
      );
    });
  }

  void _addSubIdea(int subjectIndex) {
    setState(() {
      _subjects[subjectIndex].subIdeas.add(
        SubIdea(title: 'New Idea', subSubIdeas: []),
      );
    });
  }

  void _addSubSubIdea(int subjectIndex, int subIdeaIndex) {
    setState(() {
      _subjects[subjectIndex].subIdeas[subIdeaIndex].subSubIdeas.add(
        SubSubIdea(title: 'New Sub Idea'),
      );
    });
  }

  void _editSubjectTitle(int index, String newTitle) {
    setState(() {
      _subjects[index] = _subjects[index].copyWith(title: newTitle);
    });
  }

  void _editSubIdeaTitle(int subjectIndex, int subIdeaIndex, String newTitle) {
    setState(() {
      final updatedSubIdeas = List<SubIdea>.from(
        _subjects[subjectIndex].subIdeas,
      );
      updatedSubIdeas[subIdeaIndex] = updatedSubIdeas[subIdeaIndex].copyWith(
        title: newTitle,
      );
      _subjects[subjectIndex] = _subjects[subjectIndex].copyWith(
        subIdeas: updatedSubIdeas,
      );
    });
  }

  void _editSubSubIdeaTitle(
      int subjectIndex,
      int subIdeaIndex,
      int subSubIdeaIndex,
      String newTitle,
      ) {
    setState(() {
      final updatedSubIdeas = List<SubIdea>.from(
        _subjects[subjectIndex].subIdeas,
      );
      final updatedSubSubIdeas = List<SubSubIdea>.from(
        updatedSubIdeas[subIdeaIndex].subSubIdeas,
      );
      updatedSubSubIdeas[subSubIdeaIndex] = updatedSubSubIdeas[subSubIdeaIndex]
          .copyWith(title: newTitle);
      updatedSubIdeas[subIdeaIndex] = updatedSubIdeas[subIdeaIndex].copyWith(
        subSubIdeas: updatedSubSubIdeas,
      );
      _subjects[subjectIndex] = _subjects[subjectIndex].copyWith(
        subIdeas: updatedSubIdeas,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const CustomAppBar(title: 'My Notebook'),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: _addNewSubject,
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.blueLightActive,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              'New Subject',
                              style: AppFonts.Sub1.copyWith(
                                color: AppColors.blueDarker,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Image.asset(
                            'assets/icons/plus-sign.png',
                            width: 20,
                            height: 20,
                            color: AppColors.greyDarkActive,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    children: _subjects.asMap().entries.map((entry) {
                      final index = entry.key;
                      final subject = entry.value;
                      return _buildSubjectContainer(subject, index);
                    }).toList(),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),

          BottomTipBanner(
            tipText:
            "Loopy's Hint: Organize your thoughts hierarchically for better learning!",
            iconAssetPath: 'assets/images/loopy_icon.png',
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectContainer(Subject subject, int subjectIndex) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.blueLightActive,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    subject.title,
                    style: AppFonts.Sub1.copyWith(
                      color: AppColors.blueDarker,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Row(
                  children: [
                    _buildIconButton(
                      iconPath: 'assets/icons/edit.png',
                      onPressed: () => _showEditDialog(
                        'Edit Subject Title',
                        subject.title,
                            (newTitle) => _editSubjectTitle(subjectIndex, newTitle),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Plus/Down Arrow Icon
                    _buildIconButton(
                      iconPath: subject.subIdeas.isNotEmpty
                          ? 'assets/icons/arrow-down.png'
                          : 'assets/icons/plus-sign.png',
                      onPressed: () => _addSubIdea(subjectIndex),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Sub Ideas (visible when there are sub ideas)
          if (subject.subIdeas.isNotEmpty)
            Container(
              padding: const EdgeInsets.only(left: 24, right: 16, bottom: 16),
              child: Column(
                children: subject.subIdeas.asMap().entries.map((subEntry) {
                  final subIndex = subEntry.key;
                  final subIdea = subEntry.value;
                  return _buildSubIdeaContainer(
                    subIdea,
                    subjectIndex,
                    subIndex,
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSubIdeaContainer(
      SubIdea subIdea,
      int subjectIndex,
      int subIdeaIndex,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.blueLight,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    subIdea.title,
                    style: AppFonts.LabelH.copyWith(color: AppColors.greyDarker),
                  ),
                ),
                Row(
                  children: [
                    _buildIconButton(
                      iconPath: 'assets/icons/edit.png',
                      onPressed: () => _showEditDialog(
                        'Edit Idea Title',
                        subIdea.title,
                            (newTitle) => _editSubIdeaTitle(
                          subjectIndex,
                          subIdeaIndex,
                          newTitle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildIconButton(
                      iconPath: subIdea.subSubIdeas.isNotEmpty
                          ? 'assets/icons/arrow-down.png'
                          : 'assets/icons/plus-sign.png',
                      onPressed: () =>
                          _addSubSubIdea(subjectIndex, subIdeaIndex),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (subIdea.subSubIdeas.isNotEmpty)
            Container(
              padding: const EdgeInsets.only(left: 24, right: 12, bottom: 12),
              child: Column(
                children: subIdea.subSubIdeas.asMap().entries.map((
                    subSubEntry,
                    ) {
                  final subSubIndex = subSubEntry.key;
                  final subSubIdea = subSubEntry.value;
                  return _buildSubSubIdeaContainer(
                    subSubIdea,
                    subjectIndex,
                    subIdeaIndex,
                    subSubIndex,
                  );
                }).toList(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSubSubIdeaContainer(
      SubSubIdea subSubIdea,
      int subjectIndex,
      int subIdeaIndex,
      int subSubIdeaIndex,
      ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.greyLightActive,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                subSubIdea.title,
                style: AppFonts.Label.copyWith(color: AppColors.greyDarker),
              ),
            ),
            _buildIconButton(
              iconPath: 'assets/icons/edit.png',
              onPressed: () => _showEditDialog(
                'Edit Sub Idea Title',
                subSubIdea.title,
                    (newTitle) => _editSubSubIdeaTitle(
                  subjectIndex,
                  subIdeaIndex,
                  subSubIdeaIndex,
                  newTitle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIconButton({
    required String iconPath,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 32,
        height: 32,
        child: Center(
          child: Image.asset(
            iconPath,
            width: 16,
            height: 16,
            color: AppColors.greyDarker,
          ),
        ),
      ),
    );
  }

  void _showEditDialog(
      String title,
      String initialValue,
      Function(String) onSave,
      ) {
    final controller = TextEditingController(text: initialValue);

    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppFonts.H3.copyWith(
                  color: AppColors.blueNormalActive,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.greyLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.greyLightHover,
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: controller,
                  style: AppFonts.B1.copyWith(
                    color: AppColors.greyDarker,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.all(16),
                    hintText: 'Enter title...',
                    hintStyle: AppFonts.B1.copyWith(
                      color: AppColors.greyDark,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.greyDark,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: Text(
                      'Cancel',
                      style: AppFonts.B1.copyWith(
                        color: AppColors.greyDarker,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.blueNormal,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextButton(
                      onPressed: () {
                        if (controller.text.trim().isNotEmpty) {
                          onSave(controller.text.trim());
                          Navigator.pop(context);
                        }
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                      ),
                      child: Text(
                        'Save',
                        style: AppFonts.B1.copyWith(
                          color: AppColors.greyDarker,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Subject {
  final String title;
  final List<SubIdea> subIdeas;

  const Subject({required this.title, required this.subIdeas});

  Subject copyWith({String? title, List<SubIdea>? subIdeas}) {
    return Subject(
      title: title ?? this.title,
      subIdeas: subIdeas ?? this.subIdeas,
    );
  }
}

class SubIdea {
  final String title;
  final List<SubSubIdea> subSubIdeas;

  const SubIdea({required this.title, required this.subSubIdeas});

  SubIdea copyWith({String? title, List<SubSubIdea>? subSubIdeas}) {
    return SubIdea(
      title: title ?? this.title,
      subSubIdeas: subSubIdeas ?? this.subSubIdeas,
    );
  }
}

class SubSubIdea {
  final String title;

  const SubSubIdea({required this.title});

  SubSubIdea copyWith({String? title}) {
    return SubSubIdea(title: title ?? this.title);
  }
}