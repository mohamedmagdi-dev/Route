import 'package:flutter/material.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:islami_c16/ui/Chapter.dart';
import 'package:islami_c16/ui/design.dart';
import 'package:islami_c16/ui/home/quran/MostRecentSlider.dart';
import 'package:islami_c16/ui/home/quran/chapter_row.dart';

class QuranContent extends StatefulWidget {
  const QuranContent({super.key});

  @override
  State<QuranContent> createState() => _QuranContentState();
}

class _QuranContentState extends State<QuranContent> {
  final List<Chapter> chapters = Chapter.chapters;
  List<Chapter> filterdChapters = [];


  _QuranContentState() {
    filterdChapters = chapters;
  }

  // state management

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(

            onChanged: (text) {
              filterChapters(text.toLowerCase());
            },
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontFamily: 'Janna',
              fontSize: 16,
              color: Color(0xFFFEFFE8),
            ),
            cursorColor: const Color(0xFFFEFFE8),
            decoration: InputDecoration(
              prefixIcon: ImageIcon(
                Svg(
                  AppImages.ic_quran,
                ),
                color: Theme
                    .of(context)
                    .colorScheme
                    .primary,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:  BorderSide(
                  color: AppColors.gold,
                  width: 1.5,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide:  BorderSide(
                  color: AppColors.gold,
                  width: 1.5,
                ),
              ),

              hintText: 'Sura Name',
              hintStyle: const TextStyle(
                fontWeight: FontWeight.w700,
                fontFamily: 'Janna',
                fontSize: 16,
                color: Color(0xFFFEFFE8),
              ),
            ),
          ),
        ),

        MostRecentSlider(),
        Expanded(
          child: ListView.separated(
            itemBuilder: (context, index) {
              return ChapterRow(chapter: filterdChapters[index]);
            },
            separatorBuilder: (context, index) {
              return Container(
                height: 1,
                color: Colors.white,
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 64),
              );
            },
            itemCount: filterdChapters.length,
          ),
        ),
      ],
    );
  }

  void filterChapters(String text) {
    List<Chapter> filterList = [];
    for (int i = 0; i < chapters.length; i++) {
      if (chapters[i].englishName.toLowerCase().contains(text)
          || chapters[i].arabicName.toLowerCase().contains(text)
      ) {
        filterList.add(chapters[i]);
      }
    }
    setState(() {
      filterdChapters = filterList;
    });
  }
}
