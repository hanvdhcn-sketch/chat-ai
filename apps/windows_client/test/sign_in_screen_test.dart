import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:chatai/l10n/app_localizations.dart';
import 'package:chatai/screens/sign_in_screen.dart';
import 'package:chatai/services/auth_service.dart';

http.Response _json(Object body, [int status = 200]) => http.Response(
      jsonEncode(body),
      status,
      headers: {'content-type': 'application/json'},
    );

Widget _wrap(AuthService auth, {Locale locale = const Locale('en')}) {
  return ChangeNotifierProvider<AuthService>.value(
    value: auth,
    child: MaterialApp(
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      home: const SignInScreen(),
    ),
  );
}

AuthService _configuredAuth(MockClient client) => AuthService(
      client: client,
      supabaseUrl: 'https://proj.supabase.co',
      supabaseAnonKey: 'sb_publishable_test',
      apiBaseUrl: 'https://api.example.com',
      devStub: false,
    );

Future<void> _enterSignUpMode(WidgetTester tester) async {
  await tester.tap(find.text('New here? Create an account'));
  await tester.pumpAndSettle();
}

Future<void> _fillSignUpForm(
  WidgetTester tester, {
  String email = 'user@example.com',
  String password = 'password9',
  String retype = 'password9',
}) async {
  final fields = find.byType(TextField);
  expect(fields, findsNWidgets(3));
  await tester.enterText(fields.at(0), email);
  await tester.enterText(fields.at(1), password);
  await tester.enterText(fields.at(2), retype);
  await tester.tap(find.widgetWithText(FilledButton, 'Create account'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('retype password appears only in create account mode',
      (tester) async {
    final auth = _configuredAuth(MockClient((_) async => _json({})));
    await tester.pumpWidget(_wrap(auth));

    expect(find.text('Retype password'), findsNothing);
    expect(find.byType(TextField), findsNWidgets(2));

    await _enterSignUpMode(tester);
    expect(find.text('Retype password'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(3));

    await tester.tap(find.text('Already have an account? Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('Retype password'), findsNothing);
    expect(find.byType(TextField), findsNWidgets(2));
  });

  testWidgets('mismatched passwords block submit with inline error',
      (tester) async {
    var requests = 0;
    final auth = _configuredAuth(MockClient((_) async {
      requests++;
      return _json({});
    }));
    await tester.pumpWidget(_wrap(auth));
    await _enterSignUpMode(tester);

    await _fillSignUpForm(
      tester,
      password: 'password9',
      retype: 'different9',
    );

    expect(requests, 0);
    expect(find.text('Passwords do not match.'), findsOneWidget);
  });

  testWidgets('matching passwords submit and show email confirmation notice',
      (tester) async {
    var signUpCalled = false;
    final auth = _configuredAuth(MockClient((req) async {
      if (req.url.path == '/auth/v1/signup') {
        signUpCalled = true;
        return _json({
          'id': '11111111-1111-1111-1111-111111111111',
          'email': 'user@example.com',
          'identities': [
            {'id': 'ident-1'}
          ],
        });
      }
      return _json({}, 404);
    }));
    await tester.pumpWidget(_wrap(auth));
    await _enterSignUpMode(tester);

    await _fillSignUpForm(tester);

    expect(signUpCalled, isTrue);
    expect(
      find.text('Check your email to confirm your address, then sign in.'),
      findsOneWidget,
    );
    expect(find.text('Sign-in failed. Check your details and try again.'),
        findsNothing);
  });

  testWidgets('shows specific localized error for not configured build',
      (tester) async {
    final auth = AuthService(
      client: MockClient((_) async => _json({})),
      supabaseUrl: '',
      supabaseAnonKey: '',
      apiBaseUrl: 'https://api.example.com',
      devStub: false,
    );
    await tester.pumpWidget(_wrap(auth));
    await _enterSignUpMode(tester);
    await _fillSignUpForm(tester);

    expect(find.text('Sign-in is not configured in this build.'), findsOneWidget);
  });

  testWidgets('shows specific localized error for weak password with min length',
      (tester) async {
    final auth = _configuredAuth(MockClient((_) async => _json(
          {
            'code': 422,
            'error_code': 'weak_password',
            'msg': 'Password should be at least 8 characters.',
          },
          422,
        )));
    await tester.pumpWidget(_wrap(auth));
    await _enterSignUpMode(tester);
    await _fillSignUpForm(tester, password: 'short', retype: 'short');

    expect(
      find.text('Password is too short. Use at least 8 characters.'),
      findsOneWidget,
    );
  });

  testWidgets('shows specific localized error for email already registered',
      (tester) async {
    final auth = _configuredAuth(MockClient((_) async => _json(
          {
            'code': 422,
            'error_code': 'user_already_exists',
            'msg': 'User already registered',
          },
          422,
        )));
    await tester.pumpWidget(_wrap(auth));
    await _enterSignUpMode(tester);
    await _fillSignUpForm(tester);

    expect(
      find.text(
          'An account with this email already exists. Try signing in instead.'),
      findsOneWidget,
    );
  });

  testWidgets('shows specific localized error for signup disabled',
      (tester) async {
    final auth = _configuredAuth(MockClient((_) async => _json(
          {
            'code': 422,
            'error_code': 'signup_disabled',
            'msg': 'Signups not allowed for this instance',
          },
          422,
        )));
    await tester.pumpWidget(_wrap(auth));
    await _enterSignUpMode(tester);
    await _fillSignUpForm(tester);

    expect(find.text('New account sign-ups are currently disabled.'),
        findsOneWidget);
  });

  testWidgets('shows specific localized error for rate limit', (tester) async {
    final auth = _configuredAuth(MockClient((_) async => _json(
          {
            'code': 429,
            'error_code': 'over_email_send_rate_limit',
            'msg': 'Email rate limit exceeded',
          },
          429,
        )));
    await tester.pumpWidget(_wrap(auth));
    await _enterSignUpMode(tester);
    await _fillSignUpForm(tester);

    expect(
      find.text('Too many attempts. Please wait a moment and try again.'),
      findsOneWidget,
    );
  });

  testWidgets('shows specific localized error for network error',
      (tester) async {
    final auth = _configuredAuth(MockClient((_) async {
      throw const SocketException('No route to host');
    }));
    await tester.pumpWidget(_wrap(auth));
    await _enterSignUpMode(tester);
    await _fillSignUpForm(tester);

    expect(
      find.text(
          "Couldn't reach the sign-in service. Check your internet connection and try again."),
      findsOneWidget,
    );
  });

  testWidgets('sign-in with unconfirmed email shows confirm notice',
      (tester) async {
    final auth = _configuredAuth(MockClient((_) async => _json(
          {
            'code': 400,
            'error_code': 'email_not_confirmed',
            'msg': 'Email not confirmed',
          },
          400,
        )));
    await tester.pumpWidget(_wrap(auth));

    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'user@example.com');
    await tester.enterText(fields.at(1), 'password9');
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();

    expect(
      find.text('Check your email to confirm your address, then sign in.'),
      findsOneWidget,
    );
    expect(find.text('Sign-in failed. Check your details and try again.'),
        findsNothing);
  });

  test('every supported locale ships all sign-up and auth error strings', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final loc = lookupAppLocalizations(locale);
      expect(loc.authRetypePassword, isNotEmpty, reason: '$locale');
      expect(loc.authPasswordsDoNotMatch, isNotEmpty, reason: '$locale');
      expect(loc.authWeakPassword(8), contains('8'), reason: '$locale');
      expect(loc.authEmailAlreadyRegistered, isNotEmpty, reason: '$locale');
      expect(loc.authSignupDisabled, isNotEmpty, reason: '$locale');
      expect(loc.authRateLimited, isNotEmpty, reason: '$locale');
      expect(loc.authNetworkError, isNotEmpty, reason: '$locale');
      expect(loc.authConfirmEmail, isNotEmpty, reason: '$locale');
      expect(loc.authNotConfigured, isNotEmpty, reason: '$locale');
    }
  });
}
