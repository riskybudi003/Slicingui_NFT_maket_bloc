import 'package:flutter/material.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/button_widget.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/input_widget.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/page_widget.dart';
import 'package:flutter_decbasic/presentation/pages/sign_up_page.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _body(),
            TextButton(
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(
                    builder: (context) => SignUpPage(),
                  ),
                );
              },
              child: Text(
                "Create new account",
                style: GoogleFonts.inter(
                  color: Color(0xFF909FB4),
                  fontSize: 16,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  SingleChildScrollView _body() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Gap(60),

          // Tittle
          Padding(
            padding: const EdgeInsets.all(40.0),
            child: Text(
              "Start Collecting\nAmazing Artworks",
              style: GoogleFonts.inter(
                  color: Color(0xFF0D1220),
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  height: 36 / 26),
              textAlign: TextAlign.center,
            ),
          ),
          Gap(40),
          // Form
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24.0),
            ),
            child: Column(
              children: [
                InputWidget(
                  label: "Email Address",
                ),
                InputWidget(
                  label: "Password",
                  isPassword: true,
                ),
                const Gap(10),
                ButtonWidget(
                  text: 'Sign In',
                  isFullWidth: true,
                  onPressed: () {},
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
