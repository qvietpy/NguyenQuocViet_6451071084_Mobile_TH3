import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:buoi3/utils/database_helper.dart';
import 'package:buoi3/utils/constants.dart';
import 'package:buoi3/common/widget/profile_card.dart';
import 'package:buoi3/common/widget/dialog_button.dart';
import 'package:buoi3/common/widget/skill_tag.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "Loading...";
  String email = "Loading...";
  String aboutMe = "";
  List<Map<String, dynamic>> skillsList = [];

  bool _isAboutMeExpanded = false;
  bool _isSkillsExpanded = false;

  @override
  void initState() {
    super.initState();
    _fetchDataFromSQLite();
  }

  Future<void> _fetchDataFromSQLite() async {
    final profile = await DatabaseHelper.instance.getProfile();
    final skills = await DatabaseHelper.instance.getSkills();

    if (profile != null) {
      setState(() {
        name = profile['name'];
        email = profile['email'];
        aboutMe = profile['about_me'] ?? "";
        skillsList = skills;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Profile",
          style: TextStyle(
            color: kPrimaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: kPrimaryColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: SvgPicture.asset('assets/images/logo.svg', fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    name,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kPrimaryColor),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    email,
                    style: TextStyle(fontSize: 14, color: kPrimaryColor.withOpacity(0.6)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            ProfileCard(
              title: "About me",
              icon: Icons.person_outline,
              isExpanded: _isAboutMeExpanded,
              onPressedActionIcon: _openAboutMeDialog,
              onTapBody: () => setState(() => _isAboutMeExpanded = !_isAboutMeExpanded),
              content: aboutMe.isNotEmpty
                  ? Text(aboutMe, style: TextStyle(color: kPrimaryColor.withOpacity(0.7), height: 1.4))
                  : null,
            ),

            ProfileCard(title: "Work experience", icon: Icons.business_center_outlined, isExpanded: false),
            ProfileCard(title: "Education", icon: Icons.school_outlined, isExpanded: false),

            ProfileCard(
              title: "Skill",
              icon: Icons.stars_outlined,
              isExpanded: _isSkillsExpanded,
              onPressedActionIcon: _openSkillManagerDialog,
              onTapBody: () => setState(() => _isSkillsExpanded = !_isSkillsExpanded),
              content: skillsList.isEmpty
                  ? null
                  : Wrap(
                spacing: 8,
                runSpacing: 8,
                children: skillsList.map((skill) => SkillTag(name: skill['skill_name'])).toList(),
              ),
            ),

            ProfileCard(title: "Language", icon: Icons.translate_outlined, isExpanded: false),
            ProfileCard(title: "Appreciation", icon: Icons.emoji_events_outlined, isExpanded: false),
            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _fetchDataFromSQLite,
                child: const Text("UPDATE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  void _openAboutMeDialog() {
    final textController = TextEditingController(text: aboutMe);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text("About me", style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
        content: TextField(
          controller: textController,
          maxLines: 4,
          style: const TextStyle(color: kPrimaryColor),
          decoration: InputDecoration(
            hintText: "Tell me about you.",
            hintStyle: TextStyle(color: kPrimaryColor.withOpacity(0.3)),
            border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
          ),
        ),
        actionsPadding: const EdgeInsets.only(bottom: 16, right: 16, left: 16),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: kPrimaryColor),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    minimumSize: const Size(0, 45),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text("CLOSE", style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    minimumSize: const Size(0, 45),
                  ),
                  onPressed: () async {
                    await DatabaseHelper.instance.updateAboutMe(textController.text.trim());
                    if (mounted) Navigator.pop(context);
                    _fetchDataFromSQLite();
                  },
                  child: const Text("SAVE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  void _openSkillManagerDialog() {
    final skillController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text("Add Skill", style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: skillController,
                        style: const TextStyle(color: kPrimaryColor),
                        decoration: InputDecoration(
                          hintText: "Enter skill name...",
                          hintStyle: TextStyle(color: kPrimaryColor.withOpacity(0.3)),
                          border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      icon: const Icon(Icons.add_box_rounded, color: kAccentColor, size: 40),
                      onPressed: () async {
                        if (skillController.text.isNotEmpty) {
                          await DatabaseHelper.instance.insertSkill(skillController.text.trim());
                          skillController.clear();
                          final updatedSkills = await DatabaseHelper.instance.getSkills();
                          setDialogState(() {
                            skillsList = updatedSkills;
                          });
                          _fetchDataFromSQLite();
                        }
                      },
                    )
                  ],
                ),
                const SizedBox(height: 16),
                Flexible(
                  child: SingleChildScrollView(
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: skillsList.map((skill) {
                        return InputChip(
                          label: Text(skill['skill_name']),
                          labelStyle: const TextStyle(color: kPrimaryColor, fontWeight: FontWeight.w500),
                          backgroundColor: kBackgroundColor.withOpacity(0.5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          deleteIcon: const Icon(Icons.cancel, size: 18, color: Colors.redAccent),
                          onDeleted: () async {
                            await DatabaseHelper.instance.deleteSkill(skill['id']);
                            final updatedSkills = await DatabaseHelper.instance.getSkills();
                            setDialogState(() {
                              skillsList = updatedSkills;
                            });
                            _fetchDataFromSQLite();
                          },
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actionsPadding: const EdgeInsets.only(bottom: 16, right: 16, left: 16),
          actions: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: kPrimaryColor),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size(0, 45),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("CLOSE", style: TextStyle(color: kPrimaryColor, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      minimumSize: const Size(0, 45),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("SAVE", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}