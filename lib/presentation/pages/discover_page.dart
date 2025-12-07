import 'package:flutter/material.dart';
import 'package:flutter_decbasic/constants/color_constant.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/page_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      child: SingleChildScrollView(
        child: Column(
          children: [
            _userInfo(),
            _popularBids(),
          ],
        ),
      ),
    );
  }

  Widget _userInfo() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: ColorConstant.primary),
                    borderRadius: BorderRadius.circular(60 / 2),
                  ),
                  child: Image.asset(
                    'assets/images/user.png',
                  ),
                ),
                Gap(12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Risky Budi",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w500,
                        fontSize: 18,
                        color: Color(0xFF0D1220),
                      ),
                    ),
                    Gap(5),
                    Text(
                      "Level 99",
                      style: GoogleFonts.inter(
                        fontWeight: FontWeight.w200,
                        fontSize: 14,
                        color: Color(0xFF909FB4),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                onPressed: () {},
                icon: SvgPicture.asset('assets/svgs/notification.svg'),
              ),
            )
          ],
        ),
      );

  Widget _popularBids() => Padding(
        padding: EdgeInsets.only(top: 36),
        child: _listPopularbid(title: "Popular Bid"),
      );

  Column _listPopularbid({required String title}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Text(
            title,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: Color(0xFF0D1220),
            ),
          ),
        ),
        Gap(16),
        SizedBox(
          height: 268,
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              itemBuilder: (context, index) => Text('$index'),
              separatorBuilder: (context, index) => const Gap(24),
              itemCount: 5),
        )
      ],
    );
  }
}
