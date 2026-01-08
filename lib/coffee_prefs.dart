import 'package:coffee_card_kotlin/styled_body/styledFilledButton.dart';
import 'package:coffee_card_kotlin/styled_body/styled_body_text.dart';
import 'package:coffee_card_kotlin/styled_body/styled_text_button.dart';
import 'package:flutter/material.dart';

class CoffeePrefs extends StatefulWidget {
  const CoffeePrefs({super.key});

  @override
  State<CoffeePrefs> createState() => _CoffeePrefsState();
}

class _CoffeePrefsState extends State<CoffeePrefs> {
  int noStrength = 1;
  int noSugar = 1;

  void increaseStrength() {
    setState(() {
      noStrength = noStrength < 5 ? noStrength + 1 : noStrength;
    });
  }

  void increaseSugar() {
    setState(() {
      noSugar = noSugar < 5 ? noSugar + 1 : noSugar;
    });
  }

  void decreaseStrength() {
    setState(() {
      if (noStrength <= 1) {
        noStrength = 1;
      } else {
        noStrength -= 1;
      }
    });
  }

  void decreaseSugar() {
    setState(() {
      if (noSugar <= 0) {
        noSugar = 0;
      } else {
        noSugar -= 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const StyledBodyText('Strength: '),

            for (int i = 0; i < noStrength; i++)
              Image.asset(
                'assets/img/coffee_bean.png',
                width: 25,
                color: Colors.brown[100],
                colorBlendMode: BlendMode.multiply,
              ),

            Expanded(child: SizedBox()),
            StyledFilledbutton(onPressed: increaseStrength, child: Text('+')),
            SizedBox(width: 10,),
            StyledTextButton(onPressed: decreaseStrength, child: Text('-')),
          ],
        ),
        Row(
          children: [
            const StyledBodyText('Sugars: '),

            if(noSugar == 0)
              StyledBodyText('No sugar')
            else
              for (int i = 0; i < noSugar; i++)
                Image.asset(
                  'assets/img/sugar_cube.png',
                  width: 25,
                  color: Colors.brown[100],
                  colorBlendMode: BlendMode.multiply,
                ),

            Expanded(child: SizedBox()),
            StyledFilledbutton(onPressed: increaseSugar, child: Text('+')),
            SizedBox(width: 10,),
            StyledTextButton(onPressed: decreaseSugar, child: Text('-')),
          ],
        ),
      ],
    );
  }
}
