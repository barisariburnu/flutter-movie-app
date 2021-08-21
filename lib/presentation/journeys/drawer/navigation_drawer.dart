import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_movie_app/common/constants/languages.dart';
import 'package:flutter_movie_app/common/constants/translation_constants.dart';
import 'package:flutter_movie_app/common/extensions/string_extensions.dart';
import 'package:flutter_movie_app/presentation/blocs/language/language_bloc.dart';
import 'package:flutter_movie_app/presentation/journeys/drawer/navigation_expanded_list_tile.dart';
import 'package:flutter_movie_app/presentation/journeys/drawer/navigation_list_item.dart';
import 'package:flutter_movie_app/presentation/widgets/app_dialog.dart';
import 'package:flutter_movie_app/presentation/widgets/logo.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wiredash/wiredash.dart';

class NavigationDrawer extends StatelessWidget {
  const NavigationDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double drawerWidth = ScreenUtil().screenWidth * 2 / 3;

    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withOpacity(0.7),
            blurRadius: 4,
          )
        ],
      ),
      width: drawerWidth,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                top: 16.h,
                bottom: 48.h,
                left: (drawerWidth - 192.h) / 2,
                right: (drawerWidth - 192.h) / 2,
              ),
              child: Logo(
                height: 60.h,
              ),
            ),
            NavigationListItem(
              title: TranslationConstants.favoriteMovies.t(context),
              onPressed: () {},
            ),
            NavigationExpandedListItem(
              title: TranslationConstants.language.t(context),
              children: Languages.languages.map((e) => e.value).toList(),
              onPressed: (index) {
                BlocProvider.of<LanguageBloc>(context).add(
                  ToggleLanguageEvent(
                    Languages.languages[index],
                  ),
                );
              },
            ),
            NavigationListItem(
              title: TranslationConstants.feedback.t(context),
              onPressed: () {
                Navigator.of(context).pop();
                Wiredash.of(context)!.show();
              },
            ),
            NavigationListItem(
              title: TranslationConstants.about.t(context),
              onPressed: () {
                Navigator.of(context).pop();
                _showDialog(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  _showDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AppDialog(
        title: TranslationConstants.about,
        description: TranslationConstants.aboutDescription,
        buttonText: TranslationConstants.okay,
        image: Image.asset(
          'assets/pngs/tmdb_logo.png',
          height: 32.h,
        ),
      ),
    );
  }
}
