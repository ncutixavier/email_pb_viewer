import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:email_pb_viewer/generated_proto/proto/email_message.pb.dart';

class EmailMessageVerifier {
  // Verifies that the email body text has not been modified.
  // It recalculates the SHA-256 hash of the email body and compares it with the stored hash inside the email.
  bool verifyBody(EmailMessage email) {
    final computedHash = sha256.convert(utf8.encode(email.body)).toString();
    return computedHash == email.bodyHash;
  }

  // Verifies that the attached image has not been modified.
  // It generates a SHA-256 hash directly from the raw image bytes and compares it with the stored image hash.
  bool verifyImage(EmailMessage email) {
    final computedHash = sha256.convert(email.attachedImage).toString();
    return computedHash == email.imageHash;
  }
}
