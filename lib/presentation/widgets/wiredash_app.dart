import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_movie_app/presentation/themes/theme_color.dart';
import 'package:wiredash/wiredash.dart';

class WiredashApp extends StatelessWidget {
  final navigatorKey;
  final Widget child;
  final String languageCode;

  const WiredashApp(
      {Key? key,
      required this.navigatorKey,
      required this.child,
      required this.languageCode})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Check if Wiredash credentials are configured
    final projectId = dotenv.env['WIREDASH_PROJECT_ID'];
    final secret = dotenv.env['WIREDASH_SECRET'];
    
    // If Wiredash is not configured, return child without feedback wrapper
    if (projectId == null || 
        secret == null || 
        projectId.isEmpty || 
        secret.isEmpty ||
        projectId == 'your_project_id_here' ||
        secret == 'your_secret_here') {
      return child;
    }

    return Wiredash(
      projectId: projectId,
      secret: secret,
      navigatorKey: navigatorKey,
      child: child,
      options: WiredashOptionsData(
          locale: Locale.fromSubtags(
        languageCode: languageCode,
      )),
      theme: WiredashThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColor.royalBlue,
        secondaryColor: AppColor.violet,
        secondaryBackgroundColor: AppColor.vulcan,
        dividerColor: AppColor.vulcan,
      ),
    );
  }
}
