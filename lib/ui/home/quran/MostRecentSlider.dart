import 'package:flutter/material.dart';
import 'package:islami_c16/ui/design.dart';
import 'package:islami_c16/ui/providers/MostRecentProvider.dart';
import 'package:provider/provider.dart';

class MostRecentSlider extends StatefulWidget {
  MostRecentSlider({super.key});

  @override
  State<MostRecentSlider> createState() => _MostRecentSliderState();
}

class _MostRecentSliderState extends State<MostRecentSlider> {
  // List<Chapter> visitedChapters = [];

  @override
  void initState() {
    // call before build
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    MostRecentProvider provider = Provider.of<MostRecentProvider>(context);
    var visitedChapters = provider.getMostRecentChapters();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 12),
        Text('Most Recent'),
        SizedBox(height: 12),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.160,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: visitedChapters.length,
            itemBuilder: (context, index) {
              return Container(
                width: MediaQuery.of(context).size.width * 0.658,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Color(0xFFE2BE7F),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: 8,
                        children: [
                          Text(
                            visitedChapters[index].englishName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF202020),
                              fontSize: 24,
                              fontFamily: 'Janna',
                            ),
                          ),
                          Text(
                            visitedChapters[index].arabicName,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF202020),
                              fontSize: 24,
                              fontFamily: 'Janna',
                            ),
                          ),
                          Text(
                            '${visitedChapters[index].versesNumber} Verses',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF202020),
                              fontSize: 14,
                              fontFamily: 'Janna',
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Image.asset(AppImages.imageMostRecent),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const SizedBox(width: 10);
            },
          ),
        ),
        SizedBox(height: 12),
      ],
    );
  }
}
