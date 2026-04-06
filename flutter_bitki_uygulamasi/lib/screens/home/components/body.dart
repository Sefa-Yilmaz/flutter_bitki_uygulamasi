import 'package:flutter/material.dart';
import 'package:flutter_bitki_uygulamasi/constants.dart';
import 'package:flutter_bitki_uygulamasi/screens/home/components/featurred_plants.dart';
import 'package:flutter_bitki_uygulamasi/screens/home/components/header_with_searchbox.dart';
import 'package:flutter_bitki_uygulamasi/screens/home/components/recomend_plants.dart';
import 'package:flutter_bitki_uygulamasi/screens/home/components/title_with_more_bbtn.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          HeaderWithSearchBox(size: size),
          TitleWithMoreBtn(title: "Recomended", press: () {}),
          RecomendsPlants(context),
          TitleWithMoreBtn(title: "Featured", press: () {}),
          FeaturedPlants(),
          SizedBox(height: kDefaultPadding),
        ],
      ),
    );
  }
}
