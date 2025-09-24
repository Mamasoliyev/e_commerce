// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/banner.png
  AssetGenImage get banner => const AssetGenImage('assets/images/banner.png');

  /// File path: assets/images/banner2 .png
  AssetGenImage get banner2 =>
      const AssetGenImage('assets/images/banner2 .png');

  /// File path: assets/images/banner3.jpg
  AssetGenImage get banner3 => const AssetGenImage('assets/images/banner3.jpg');

  /// File path: assets/images/earbuds.png
  AssetGenImage get earbuds => const AssetGenImage('assets/images/earbuds.png');

  /// File path: assets/images/iphone.jpg
  AssetGenImage get iphone => const AssetGenImage('assets/images/iphone.jpg');

  /// File path: assets/images/iphone2.jpg
  AssetGenImage get iphone2 => const AssetGenImage('assets/images/iphone2.jpg');

  /// File path: assets/images/iphone3.jpg
  AssetGenImage get iphone3 => const AssetGenImage('assets/images/iphone3.jpg');

  /// File path: assets/images/iphone4.webp
  AssetGenImage get iphone4 =>
      const AssetGenImage('assets/images/iphone4.webp');

  /// File path: assets/images/laptop.png
  AssetGenImage get laptop => const AssetGenImage('assets/images/laptop.png');

  /// File path: assets/images/tefal.png
  AssetGenImage get tefal => const AssetGenImage('assets/images/tefal.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    banner,
    banner2,
    banner3,
    earbuds,
    iphone,
    iphone2,
    iphone3,
    iphone4,
    laptop,
    tefal,
  ];
}

class $AssetsLottieGen {
  const $AssetsLottieGen();

  /// File path: assets/lottie/Gadgets.json
  String get gadgets => 'assets/lottie/Gadgets.json';

  /// File path: assets/lottie/loading circle.json
  String get loadingCircle => 'assets/lottie/loading circle.json';

  /// List of all assets
  List<String> get values => [gadgets, loadingCircle];
}

class $AssetsTranslationsGen {
  const $AssetsTranslationsGen();

  /// File path: assets/translations/en-US.json
  String get enUS => 'assets/translations/en-US.json';

  /// File path: assets/translations/ru-RU.json
  String get ruRU => 'assets/translations/ru-RU.json';

  /// File path: assets/translations/uz-UZ.json
  String get uzUZ => 'assets/translations/uz-UZ.json';

  /// List of all assets
  List<String> get values => [enUS, ruRU, uzUZ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsLottieGen lottie = $AssetsLottieGen();
  static const $AssetsTranslationsGen translations = $AssetsTranslationsGen();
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
