import 'package:flutter/widgets.dart';
import 'zaypay_platform_interface.dart';
import 'zaypay_options.dart';

export 'zaypay_options.dart';

class ZayPay {
  Future<void> launch(
    {
      required BuildContext context,
      required String apiKey,
      required String withdrawAddress, 
      ZayPayOptions options = const ZayPayOptions()
    }
  ) async {
    return ZayPayPlatform.instance.launch(context, apiKey, withdrawAddress, options);
  }
}
