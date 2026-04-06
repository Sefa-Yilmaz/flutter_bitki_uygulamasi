import 'package:flutter/material.dart';
import 'package:flutter_bitki_uygulamasi/constants.dart';
import 'package:flutter_bitki_uygulamasi/screens/details/components/image_and_icons.dart';
import 'package:flutter_bitki_uygulamasi/screens/details/components/title_and_price.dart';

class DetailBody extends StatelessWidget {
  const DetailBody({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          ImageAndIcons(size: size),
          TitleAndPrice(title: "Angelica", country: "Russia", prince: 440),
          SizedBox(height: kDefaultPadding),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                flex: 1,
                child: SizedBox(
                  width: size.width / 2,
                  height: 84,
                  child: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: kPrimaryColor, // Arka plan rengi
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(20),
                        ),
                      ),
                    ),
                    onPressed: () {},
                    child: Text(
                      "Buy Now",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ), // Metin rengini buradan ayarlayabilirsiniz
                    ),
                  ),
                ),
              ),
              Expanded(
                flex: 1,
                child: SizedBox(
                  height: 84,
                  child: TextButton(
                    onPressed: () {},
                    child: Text("Description"),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
