import 'package:flutter/material.dart';
import 'package:flutter_movie_app/common/constants/translation_constants.dart';
import 'package:flutter_movie_app/domain/entities/app_error.dart';
import 'package:flutter_movie_app/common/extensions/string_extensions.dart';
import 'package:flutter_movie_app/presentation/widgets/button.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wiredash/wiredash.dart';

class CarouselLoadErrorWidget extends StatelessWidget {
  final AppErrorType errorType;
  final VoidCallback onPressed;

  const CarouselLoadErrorWidget({
    Key? key,
    required this.errorType,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            errorType == AppErrorType.api
                ? TranslationConstants.somethingWentWrong.t(context)
                : TranslationConstants.checkNetwork.t(context),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.subtitle1,
          ),
          ButtonBar(
            children: [
              Button(
                text: TranslationConstants.retry,
                onPressed: onPressed,
              ),
              Button(
                text: TranslationConstants.feedback,
                onPressed: () => Wiredash.of(context)!.show(),
              ),
            ],
          )
        ],
      ),
    );
  }
}
