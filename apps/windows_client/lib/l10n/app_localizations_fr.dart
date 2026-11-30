// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Orbita';

  @override
  String get newChat => 'Nouveau chat';

  @override
  String get send => 'Envoyer';

  @override
  String get messageHint => 'Écrire à Orbita…';

  @override
  String get signIn => 'Connexion';

  @override
  String get signOut => 'Déconnexion';

  @override
  String usageRemaining(int remaining) {
    return '$remaining messages restants aujourd’hui';
  }

  @override
  String get upgradePro => 'Passer à Pro';

  @override
  String get goPro => 'Go Pro';

  @override
  String get poweredBy => 'Powered by Orbita';

  @override
  String get freePlan => 'Gratuit';

  @override
  String get proPlan => 'Pro';

  @override
  String get freeQuotaHint =>
      'Gratuit : 60 messages/jour · jusqu’à 3 images/message (5 Mo), 8/jour';

  @override
  String get proQuotaHint =>
      'Pro : 400 messages/jour · jusqu’à 8 images/message (8 Mo), 20/jour';

  @override
  String messageQuotaReached(String resetsAt) {
    return 'Limite quotidienne de messages atteinte. Attendez la prochaine réinitialisation ($resetsAt) pour continuer.';
  }

  @override
  String imageQuotaReached(String resetsAt) {
    return 'Limite quotidienne d’images atteinte. Attendez la prochaine réinitialisation ($resetsAt) pour en envoyer davantage.';
  }

  @override
  String monthlyImageAllowanceReached(String resetsAt) {
    return 'Vous avez atteint le quota d’images du mois. Jusqu’à $resetsAt, les envois utilisent les limites Gratuites (3 par message, 8 par jour). Le chat texte n’est pas affecté.';
  }

  @override
  String get conversations => 'Conversations';

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get languagePickerHint => 'Choisir la langue d’affichage';

  @override
  String get searchChats => 'Rechercher des chats';

  @override
  String get library => 'Bibliothèque';

  @override
  String get tools => 'Outils';

  @override
  String get about => 'À propos';

  @override
  String get stubAuthHint =>
      'L’auth de développement utilise des jetons stub jusqu’à la connexion Supabase.';

  @override
  String get emptyChat => 'Démarrer une conversation';

  @override
  String get streaming => 'Réflexion…';

  @override
  String get stop => 'Arrêter';

  @override
  String get storeStubHint =>
      'Octroi stub Store réservé au développement (ALLOW_STORE_STUB_GRANT). Les builds normales utilisent l’achat in-app.';

  @override
  String get storePurchaseHint =>
      'Achetez Pro dans l’app via le Microsoft Store (Go Pro). Le Store traite le paiement dans Orbita.';

  @override
  String get restorePurchases => 'Restaurer les achats';

  @override
  String get storeOnlyUpgradeMessage =>
      'Le passage à Pro n’est disponible que dans la version installée depuis le Microsoft Store.';

  @override
  String get storePurchaseFailed =>
      'Impossible de finaliser l’achat. Veuillez réessayer plus tard.';

  @override
  String get authSignInTitle => 'Connectez-vous à Orbita';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String get authRetypePassword => 'Confirmer le mot de passe';

  @override
  String get authPasswordsDoNotMatch =>
      'Les mots de passe ne correspondent pas.';

  @override
  String get authSignIn => 'Se connecter';

  @override
  String get authCreateAccount => 'Créer un compte';

  @override
  String get authSwitchToSignUp => 'Nouveau ? Créez un compte';

  @override
  String get authSwitchToSignIn => 'Déjà un compte ? Connectez-vous';

  @override
  String get authUseEmailCode => 'Recevoir un code de connexion par e-mail';

  @override
  String get authUsePassword => 'Utiliser un mot de passe';

  @override
  String get authSendCode => 'Envoyer le code';

  @override
  String get authCodeLabel => 'Code reçu par e-mail';

  @override
  String get authVerifyCode => 'Vérifier';

  @override
  String get authCodeSent =>
      'Nous avons envoyé un code à votre e-mail. Saisissez-le ci-dessous.';

  @override
  String get authConfirmEmail =>
      'Vérifiez votre e-mail pour confirmer votre adresse, puis connectez-vous.';

  @override
  String get authFailed =>
      'Échec de la connexion. Vérifiez vos informations et réessayez.';

  @override
  String get authNotConfigured =>
      'La connexion n\'est pas configurée dans cette version.';

  @override
  String authWeakPassword(int minLength) {
    return 'Le mot de passe est trop court. Utilisez au moins $minLength caractères.';
  }

  @override
  String get authEmailAlreadyRegistered =>
      'Un compte existe déjà avec cet e-mail. Essayez de vous connecter.';

  @override
  String get authSignupDisabled =>
      'La création de nouveaux comptes est actuellement désactivée.';

  @override
  String get authRateLimited =>
      'Trop de tentatives. Veuillez patienter un instant et réessayer.';

  @override
  String get authNetworkError =>
      'Impossible de joindre le service de connexion. Vérifiez votre connexion Internet et réessayez.';

  @override
  String get authSignOut => 'Se déconnecter';

  @override
  String get authAccount => 'Compte';
}
