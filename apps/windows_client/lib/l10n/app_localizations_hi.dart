// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Orbita';

  @override
  String get newChat => 'नई चैट';

  @override
  String get send => 'भेजें';

  @override
  String get messageHint => 'Orbita को संदेश…';

  @override
  String get signIn => 'साइन इन';

  @override
  String get signOut => 'साइन आउट';

  @override
  String usageRemaining(int remaining) {
    return 'आज $remaining संदेश शेष';
  }

  @override
  String get upgradePro => 'Pro में अपग्रेड करें';

  @override
  String get goPro => 'Go Pro';

  @override
  String get poweredBy => 'Powered by Orbita';

  @override
  String get freePlan => 'मुफ़्त';

  @override
  String get proPlan => 'Pro';

  @override
  String get freeQuotaHint =>
      'मुफ़्त: 60 संदेश/दिन · प्रति संदेश अधिकतम 3 छवियाँ (5 MB), 8/दिन';

  @override
  String get proQuotaHint =>
      'Pro: 400 संदेश/दिन · प्रति संदेश अधिकतम 8 छवियाँ (8 MB), 20/दिन';

  @override
  String messageQuotaReached(String resetsAt) {
    return 'दैनिक संदेश सीमा पूरी हो गई। जारी रखने के लिए अगले रीसेट ($resetsAt) तक प्रतीक्षा करें।';
  }

  @override
  String imageQuotaReached(String resetsAt) {
    return 'दैनिक छवि अपलोड सीमा पूरी हो गई। और अपलोड करने के लिए अगले रीसेट ($resetsAt) तक प्रतीक्षा करें।';
  }

  @override
  String monthlyImageAllowanceReached(String resetsAt) {
    return 'आपने इस महीने की छवि सीमा पूरी कर ली है। $resetsAt तक अपलोड मुफ़्त सीमा (प्रति संदेश 3, प्रति दिन 8) का उपयोग करेंगे। टेक्स्ट चैट प्रभावित नहीं होगी।';
  }

  @override
  String get conversations => 'बातचीत';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get language => 'भाषा';

  @override
  String get languagePickerHint => 'ऐप प्रदर्शन भाषा चुनें';

  @override
  String get searchChats => 'चैट खोजें';

  @override
  String get library => 'लाइब्रेरी';

  @override
  String get tools => 'टूल्स';

  @override
  String get about => 'परिचय';

  @override
  String get stubAuthHint =>
      'Supabase जुड़ने तक डेव ऑथ स्टब टोकन उपयोग करता है।';

  @override
  String get emptyChat => 'बातचीत शुरू करें';

  @override
  String get streaming => 'सोच रहा है…';

  @override
  String get stop => 'रोकें';

  @override
  String get storeStubHint =>
      'केवल डेव Store stub अनुदान (ALLOW_STORE_STUB_GRANT)। सामान्य बिल्ड इन-ऐप खरीद उपयोग करते हैं।';

  @override
  String get storePurchaseHint =>
      'Microsoft Store के ज़रिए ऐप में Pro खरीदें (Go Pro)। Store भुगतान Orbita में प्रोसेस करता है।';

  @override
  String get restorePurchases => 'खरीदारी पुनर्स्थापित करें';

  @override
  String get storeOnlyUpgradeMessage =>
      'Pro में अपग्रेड केवल Microsoft Store से इंस्टॉल किए गए संस्करण में उपलब्ध है।';

  @override
  String get storePurchaseFailed =>
      'खरीदारी पूरी नहीं हो सकी। कृपया बाद में पुनः प्रयास करें।';

  @override
  String get authSignInTitle => 'Orbita में साइन इन करें';

  @override
  String get authEmail => 'ईमेल';

  @override
  String get authPassword => 'पासवर्ड';

  @override
  String get authRetypePassword => 'पासवर्ड फिर से लिखें';

  @override
  String get authPasswordsDoNotMatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get authSignIn => 'साइन इन';

  @override
  String get authCreateAccount => 'खाता बनाएँ';

  @override
  String get authSwitchToSignUp => 'नए हैं? खाता बनाएँ';

  @override
  String get authSwitchToSignIn => 'पहले से खाता है? साइन इन करें';

  @override
  String get authUseEmailCode => 'इसके बजाय ईमेल पर साइन-इन कोड भेजें';

  @override
  String get authUsePassword => 'पासवर्ड का उपयोग करें';

  @override
  String get authSendCode => 'कोड भेजें';

  @override
  String get authCodeLabel => 'आपके ईमेल में आया कोड';

  @override
  String get authVerifyCode => 'सत्यापित करें';

  @override
  String get authCodeSent =>
      'हमने आपके ईमेल पर कोड भेजा है। उसे नीचे दर्ज करें।';

  @override
  String get authConfirmEmail =>
      'अपना पता सत्यापित करने के लिए ईमेल देखें, फिर साइन इन करें।';

  @override
  String get authFailed =>
      'साइन इन विफल रहा। जानकारी जाँचें और फिर प्रयास करें।';

  @override
  String get authNotConfigured => 'इस बिल्ड में साइन-इन कॉन्फ़िगर नहीं है।';

  @override
  String authWeakPassword(int minLength) {
    return 'पासवर्ड बहुत छोटा है। कम से कम $minLength अक्षर उपयोग करें।';
  }

  @override
  String get authEmailAlreadyRegistered =>
      'इस ईमेल से पहले से एक खाता मौजूद है। साइन इन करने का प्रयास करें।';

  @override
  String get authSignupDisabled => 'नए खातों का पंजीकरण फ़िलहाल बंद है।';

  @override
  String get authRateLimited =>
      'बहुत अधिक प्रयास किए गए। कृपया कुछ देर रुकें और फिर प्रयास करें।';

  @override
  String get authNetworkError =>
      'साइन-इन सेवा से संपर्क नहीं हो सका। अपना इंटरनेट कनेक्शन जाँचें और फिर प्रयास करें।';

  @override
  String get authSignOut => 'साइन आउट';

  @override
  String get authAccount => 'खाता';
}
