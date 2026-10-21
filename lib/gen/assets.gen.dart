// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $LibGen {
  const $LibGen();

  /// Directory path: lib/assets
  $LibAssetsGen get assets => const $LibAssetsGen();
}

class $LibAssetsGen {
  const $LibAssetsGen();

  /// Directory path: lib/assets/fonts
  $LibAssetsFontsGen get fonts => const $LibAssetsFontsGen();

  /// Directory path: lib/assets/images
  $LibAssetsImagesGen get images => const $LibAssetsImagesGen();
}

class $LibAssetsFontsGen {
  const $LibAssetsFontsGen();

  /// File path: lib/assets/fonts/ArbFONTS-Janna-LT-Regular.ttf
  String get arbFONTSJannaLTRegular =>
      'lib/assets/fonts/ArbFONTS-Janna-LT-Regular.ttf';

  /// File path: lib/assets/fonts/Janna LT Bold (1).ttf
  String get jannaLTBold1 => 'lib/assets/fonts/Janna LT Bold (1).ttf';

  /// List of all assets
  List<String> get values => [arbFONTSJannaLTRegular, jannaLTBold1];
}

class $LibAssetsImagesGen {
  const $LibAssetsImagesGen();

  /// File path: lib/assets/images/App_Icons.png
  AssetGenImage get appIcons =>
      const AssetGenImage('lib/assets/images/App_Icons.png');

  /// File path: lib/assets/images/Islami.png
  AssetGenImage get islami =>
      const AssetGenImage('lib/assets/images/Islami.png');

  /// File path: lib/assets/images/Mosque-01 1.png
  AssetGenImage get mosque011 =>
      const AssetGenImage('lib/assets/images/Mosque-01 1.png');

  /// File path: lib/assets/images/QuranIcon.svg
  String get quranIcon => 'lib/assets/images/QuranIcon.svg';

  /// File path: lib/assets/images/hadethitembg.png
  AssetGenImage get hadethitembg =>
      const AssetGenImage('lib/assets/images/hadethitembg.png');

  /// File path: lib/assets/images/ic_hadeth.svg
  String get icHadeth => 'lib/assets/images/ic_hadeth.svg';

  /// File path: lib/assets/images/ic_radio.svg
  String get icRadio => 'lib/assets/images/ic_radio.svg';

  /// File path: lib/assets/images/ic_sebha.svg
  String get icSebha => 'lib/assets/images/ic_sebha.svg';

  /// File path: lib/assets/images/ic_time.svg
  String get icTime => 'lib/assets/images/ic_time.svg';

  /// File path: lib/assets/images/img_header.png
  AssetGenImage get imgHeader =>
      const AssetGenImage('lib/assets/images/img_header.png');

  /// File path: lib/assets/images/islamy_star.svg
  String get islamyStar => 'lib/assets/images/islamy_star.svg';

  /// File path: lib/assets/images/quranBG.png
  AssetGenImage get quranBG =>
      const AssetGenImage('lib/assets/images/quranBG.png');

  /// File path: lib/assets/images/quranbackground.svg
  String get quranbackground => 'lib/assets/images/quranbackground.svg';

  /// File path: lib/assets/images/sura_image.png
  AssetGenImage get suraImage =>
      const AssetGenImage('lib/assets/images/sura_image.png');

  /// File path: lib/assets/images/taj-mahal-agra-india 1 (1).png
  AssetGenImage get tajMahalAgraIndia11 =>
      const AssetGenImage('lib/assets/images/taj-mahal-agra-india 1 (1).png');

  /// List of all assets
  List<dynamic> get values => [
    appIcons,
    islami,
    mosque011,
    quranIcon,
    hadethitembg,
    icHadeth,
    icRadio,
    icSebha,
    icTime,
    imgHeader,
    islamyStar,
    quranBG,
    quranbackground,
    suraImage,
    tajMahalAgraIndia11,
  ];
}

abstract final class Assets {
  static const $LibGen lib = $LibGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
