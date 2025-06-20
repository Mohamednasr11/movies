import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:movies/movies/presentation/components/show_search_overlay.dart';

class SearchComponent extends StatelessWidget {
  const SearchComponent({super.key});

  @override
  Widget build(BuildContext context) {
    Color mainBlue = const Color(0xFF2596BE);
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(
                  'assets/images/TMDB_logo.svg',
                  height: 30,
                  width: 50,
                ),
                const SizedBox(width: 10,),
                IconButton(
                  onPressed: (){},
                  icon: SvgPicture.asset(
                    'assets/icons/bell.svg',colorFilter: ColorFilter.mode(
                      mainBlue.withOpacity(0.8), BlendMode.srcIn),
                    height: 25,
                    width: 40,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    showSearchOverlay(context);
                  },
                  icon: Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: SvgPicture.asset(
                      'assets/icons/search.svg',
                      colorFilter: ColorFilter.mode(
                          mainBlue.withOpacity(0.8), BlendMode.srcIn),
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
