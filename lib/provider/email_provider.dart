import 'package:email_pb_viewer/generated_proto/proto/email_message.pb.dart';
import 'package:email_pb_viewer/helpers/error_handling.dart';
import 'package:email_pb_viewer/repositories/email_repository.dart';
import 'package:email_pb_viewer/services/email_message_verifier.dart';
import 'package:flutter/material.dart';

class EmailProvider extends ChangeNotifier {
  final EmailRepository emailRepository;
  final EmailMessageVerifier emailMessageVerifier;

  EmailProvider(this.emailRepository, this.emailMessageVerifier);

  EmailMessage? email;
  bool bodyVerified = false;
  bool imageVerified = false;
  EmailErrorType errorType = EmailErrorType.none;

  bool isLoading = false;
  String? error;

  // Loads the email and verifies its integrity
  Future<void> loadAndVerifyEmail() async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      // Fetch email data
      email = await emailRepository.fetchEmail();

      // Verify integrity
      bodyVerified = emailMessageVerifier.verifyBody(email!);
      // if (!bodyVerified) {
      //   errorType = EmailErrorType.bodyVerificationFailed;
      //   return;
      // }

      imageVerified = emailMessageVerifier.verifyImage(email!);
      // if (!imageVerified) {
      //   errorType = EmailErrorType.imageVerificationFailed;
      //   return;
      // }
    } on FlutterError {
      errorType = EmailErrorType.fileNotFound;
    } on FormatException {
      errorType = EmailErrorType.invalidFormat;
    } catch (_) {
      errorType = EmailErrorType.unknown;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Indicates whether there was any error
  bool get hasError => errorType != EmailErrorType.none;

  // Provides appropriate error message
  String get errorMessage => EmailErrorHandler.messageFor(errorType);

  // Indicates whether the entire email is verified
  bool get isVerified => bodyVerified && imageVerified;
}
