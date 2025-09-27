
import 'package:flutter/material.dart';
import 'package:islami_c16/ui/design.dart';

class sebhaContent extends StatefulWidget {
  const sebhaContent({super.key});

  @override
  State<sebhaContent> createState() => _sebhaContentState();
}

class _sebhaContentState extends State<sebhaContent> {
  List<String> seb7aContent = ['الله اكبر', 'الحمدلله', 'سبحان الله'];
  int seb7aCurrentElement = 0;
  int seb7aCounter = 0;
  double rotationTurn = 5;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      decoration:  BoxDecoration(

      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 16,
          children: [

            const Text(
              'سَبِّحِ اسْمَ رَبِّكَ الأعلى ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Janna',
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            InkWell(
              radius: 60,
              borderRadius: BorderRadius.circular(360),
              onTap: () {
                setState(() {
                  if (seb7aCounter < 33) {
                    seb7aCounter++;
                  } else {
                    seb7aCounter = 0;
                    seb7aCurrentElement = seb7aNextIndex();
                  }
                  rotationTurn += 5;
                });
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedRotation(
                    turns: rotationTurn / 360,
                    filterQuality: FilterQuality.high,
                    alignment:  Alignment(0, 0.145),
                    duration: Durations.medium1,
                    child: Image.asset(
                      AppImages.sebhaBody,
                      width: MediaQuery.of(context).size.width * 0.68,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    bottom: MediaQuery.of(context).size.height * 0.085,
                    child: Column(
                      children: [
                        Text(
                          seb7aContent[seb7aCurrentElement],
                          style: const TextStyle(
                            fontFamily: 'Janna',
                            fontWeight: FontWeight.w700,
                            fontSize: 36,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          "$seb7aCounter",
                          style: const TextStyle(
                            fontFamily: 'Janna',
                            fontWeight: FontWeight.w700,
                            fontSize: 36,
                            color: Colors.white,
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
      ),
    );
  }

  int seb7aNextIndex() {
    return (seb7aCurrentElement + 1) % seb7aContent.length;
  }
}
