import 'package:flutter/material.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/button_widget.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/page_widget.dart';
import 'package:flutter_decbasic/presentation/pages/sign_up_page.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/illustration.png'),

            // Tittle
            const Gap(60),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                "Collect NFTs As\nYour Own Collection",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                    fontSize: 26, fontWeight: FontWeight.w700, height: 36 / 26),
              ),
            ),

            // Subtittle
            const Gap(20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Text(
                "NFT is gonna help us to keep what\nis belong to us like forever",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Color(0xFF0D1220),
                  fontSize: 16,
                  height: 26 / 16,
                ),
              ),
            ),
            const Gap(40),
            ButtonWidget(
              text: "Getting Started",
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => const SignUpPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
