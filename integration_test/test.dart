import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:integration_test/integration_test.dart';
import 'package:study_flow_v2/flutter_flow/flutter_flow_drop_down.dart';
import 'package:study_flow_v2/flutter_flow/flutter_flow_icon_button.dart';
import 'package:study_flow_v2/flutter_flow/flutter_flow_widgets.dart';
import 'package:study_flow_v2/flutter_flow/flutter_flow_theme.dart';
import 'package:study_flow_v2/index.dart';
import 'package:study_flow_v2/main.dart';
import 'package:study_flow_v2/flutter_flow/flutter_flow_util.dart';

import 'package:study_flow_v2/backend/firebase/firebase_config.dart';
import 'package:study_flow_v2/auth/firebase_auth/auth_util.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await initFirebase();

    await FlutterFlowTheme.initialize();
  });

  setUp(() async {
    await authManager.signOut();
  });

  group('User Login', () {
    testWidgets('Test Valid Login', (WidgetTester tester) async {
      _overrideOnError();

      await tester.pumpWidget(const MyApp());
      await GoogleFonts.pendingFonts();

      await tester.enterText(
          find.byKey(const ValueKey('emailField_861g')), '\$email');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.enterText(
          find.byKey(const ValueKey('passwordField_axoi')), '\$password');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.tap(find.byKey(const ValueKey('signInButton_uojz')));
      await tester.pumpAndSettle(
        const Duration(milliseconds: 100),
        EnginePhase.sendSemanticsUpdate,
        const Duration(milliseconds: 500),
      );
      expect(find.byKey(const ValueKey('PageTitle_y850')), findsWidgets);
    });

    testWidgets('Test Invalid Password', (WidgetTester tester) async {
      _overrideOnError();

      await tester.pumpWidget(MyApp(
        entryPage: SignInWidget(),
      ));
      await GoogleFonts.pendingFonts();

      await tester.enterText(
          find.byKey(const ValueKey('emailField_861g')), '\$email');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.enterText(find.byKey(const ValueKey('passwordField_axoi')),
          '\$invalidPassword');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.tap(find.byKey(const ValueKey('signInButton_uojz')));
      await tester.pumpAndSettle(
        const Duration(milliseconds: 100),
        EnginePhase.sendSemanticsUpdate,
        const Duration(milliseconds: 500),
      );
      expect(find.byKey(const ValueKey('Text_wan6')), findsWidgets);
    });

    testWidgets('Test Invalid Email', (WidgetTester tester) async {
      _overrideOnError();

      await tester.pumpWidget(MyApp(
        entryPage: SignInWidget(),
      ));
      await GoogleFonts.pendingFonts();

      await tester.enterText(
          find.byKey(const ValueKey('emailField_861g')), '\$invalidEmail');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.enterText(
          find.byKey(const ValueKey('passwordField_axoi')), '\$password');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.tap(find.byKey(const ValueKey('signInButton_uojz')));
      await tester.pumpAndSettle(
        const Duration(milliseconds: 100),
        EnginePhase.sendSemanticsUpdate,
        const Duration(milliseconds: 500),
      );
      expect(find.byKey(const ValueKey('Text_wan6')), findsWidgets);
    });

    testWidgets('Test Accountless Email', (WidgetTester tester) async {
      _overrideOnError();

      await tester.pumpWidget(MyApp(
        entryPage: SignInWidget(),
      ));
      await GoogleFonts.pendingFonts();

      await tester.enterText(
          find.byKey(const ValueKey('emailField_861g')), '\$accountlessEmail');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.enterText(
          find.byKey(const ValueKey('passwordField_axoi')), '\$password');
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.tap(find.byKey(const ValueKey('signInButton_uojz')));
      await tester.pumpAndSettle(
        const Duration(milliseconds: 100),
        EnginePhase.sendSemanticsUpdate,
        const Duration(milliseconds: 500),
      );
      expect(find.byKey(const ValueKey('Text_wan6')), findsWidgets);
    });
  });

  group('GoldenPath', () {
    testWidgets('Create Course', (WidgetTester tester) async {
      _overrideOnError();
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: 'test2@gmail.com', password: '123456');
      await tester.pumpWidget(MyApp(
        entryPage: CoursesWidget(),
      ));
      await GoogleFonts.pendingFonts();

      await tester.tap(find.byKey(const ValueKey('CourseAdd_ktcq')));
      await tester.enterText(
          find.byKey(const ValueKey('NameField_dlvj')), 'CSC210');
      await tester.enterText(
          find.byKey(const ValueKey('DescriptionField_yzu5')),
          'Computer Science');
      await tester.tap(find.byKey(const ValueKey('CalenderContainer_srcz')));
      await tester.tap(find.byKey(const ValueKey('Text_yg31')));
      await tester.tap(find.byKey(const ValueKey('ColorContainer_2073')));
      await tester.tap(find.byKey(const ValueKey('Text_yg31')));
      await tester.tap(find.byKey(const ValueKey('AddCourse_5tgn')));
    });

    testWidgets('Create Task', (WidgetTester tester) async {
      _overrideOnError();
      await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: 'test2@gmail.com', password: '123456');
      await tester.pumpWidget(MyApp(
        entryPage: TasksWidget(),
      ));
      await GoogleFonts.pendingFonts();

      await tester.tap(find.byKey(const ValueKey('FloatingActionButton_xp2q')));
      await tester.enterText(
          find.byKey(const ValueKey('titleField_36bt')), 'Computer Work');
      await tester.tap(find.byKey(const ValueKey('courseDropdown_exyx')));
      await tester.tap(find.descendant(
        of: find.byKey(const ValueKey('courseDropdown_exyx')),
        matching: find.text('testcourse'),
      ));
      await tester.tap(find.byKey(const ValueKey('Row_855a')));
      await tester.tap(find.byKey(const ValueKey('Text_mb1b')));
      await tester.tap(find.byKey(const ValueKey('Container_w3d0')));
    });
  });

  group('U5 task creation/deletion', () {});
}

// There are certain types of errors that can happen during tests but
// should not break the test.
void _overrideOnError() {
  final originalOnError = FlutterError.onError!;
  FlutterError.onError = (errorDetails) {
    if (_shouldIgnoreError(errorDetails.toString())) {
      return;
    }
    originalOnError(errorDetails);
  };
}

bool _shouldIgnoreError(String error) {
  // It can fail to decode some SVGs - this should not break the test.
  if (error.contains('ImageCodecException')) {
    return true;
  }
  // Overflows happen all over the place,
  // but they should not break tests.
  if (error.contains('overflowed by')) {
    return true;
  }
  // Sometimes some images fail to load, it generally does not break the test.
  if (error.contains('No host specified in URI') ||
      error.contains('EXCEPTION CAUGHT BY IMAGE RESOURCE SERVICE')) {
    return true;
  }
  // These errors should be avoided, but they should not break the test.
  if (error.contains('setState() called after dispose()')) {
    return true;
  }
  // Web-specific error when interacting with TextInputType.emailAddress
  if (error.contains('setSelectionRange') &&
      error.contains('HTMLInputElement')) {
    return true;
  }

  return false;
}
