import 'package:flutter/material.dart';
import 'package:flutter_decbasic/constants/color_constant.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/bid_tile_widget.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/browse_tile_widget.dart';
import 'package:flutter_decbasic/presentation/pages/blocs/widgets/page_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class DiscoverPage extends StatelessWidget {
  const DiscoverPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      bottomNavigationBar: _bottomNavigationBar(),
      child: SingleChildScrollView(
        child: Column(
          children: [
            _userInfo(),
            _popularBids(),
            _browwse(),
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

  Widget _popularBids() {
    var bids = [
      Bid(
          image:
              'https://images.unsplash.com/photo-1764893216411-c4ee22e22a91?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          title: "The Masa",
          ends: "35m 12s",
          price: "12.4"),
      Bid(
          image:
              'https://images.unsplash.com/photo-1761839257469-96c78a7c2dd3?q=80&w=1169&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDF8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          title: "Centre Power",
          ends: "34m 12s",
          price: "12.4"),
    ];

    return Padding(
      padding: EdgeInsets.only(top: 36),
      child: _listPopularbid(
        title: "Popular Bid",
        itemHeight: 268,
        itemCount: bids.length,
        itemBuilder: (context, index) => BidTileWidget(
          bid: bids[index],
        ),
      ),
    );
  }

  Widget _browwse() {
    var browse = [
      Browse(
          image:
              'https://images.unsplash.com/photo-1640231912426-0d5feab0b9f9?q=80&w=900&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          title: "Veector",
          itemCount: 12.000),
      Browse(
          image:
              'https://images.unsplash.com/photo-1640231912426-0d5feab0b9f9?q=80&w=900&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          title: "3D",
          itemCount: 12.000),
      Browse(
          image:
              'https://images.unsplash.com/photo-1640231912426-0d5feab0b9f9?q=80&w=900&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          title: "2D",
          itemCount: 12.000),
      Browse(
          image:
              'https://images.unsplash.com/photo-1640231912426-0d5feab0b9f9?q=80&w=900&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          title: "Title",
          itemCount: 12.000)
    ];

    return Padding(
      padding: EdgeInsets.only(top: 36),
      child: _listPopularbid(
        title: "Browse",
        itemHeight: 196,
        itemCount: browse.length,
        itemBuilder: (context, index) => BrowseTileWidget(
          browse: browse[index],
        ),
      ),
    );
  }

  Column _listPopularbid({
    required String title,
    required double itemHeight,
    required NullableIndexedWidgetBuilder itemBuilder,
    int itemCount = 5,
  }) {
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
          height: itemHeight,
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 24.0),
              itemBuilder: itemBuilder,
              separatorBuilder: (context, index) => const Gap(24),
              itemCount: itemCount),
        )
      ],
    );
  }

  Widget _bottomNavigationBar() {
    var menus = ["Discover", "History", "Wishlist", "Setting"];
    var active = 0;
    return Container(
      height: 80,
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ...menus
              .asMap()
              .entries
              .map(
                (element) => TextButton(
                  onPressed: () {},
                  child: Column(
                    children: [
                      SvgPicture.asset(
                          'assets/svgs/icon_${element.value.toLowerCase()}.svg'),
                      Gap(5),
                      Text(
                        element.value,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: active == element.key
                              ? ColorConstant.primary
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }
}
