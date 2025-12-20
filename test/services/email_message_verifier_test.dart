import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:email_pb_viewer/generated_proto/proto/email_message.pb.dart';
import 'package:email_pb_viewer/services/email_message_verifier.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('verifies body hash correctly', () {
    const body = 'Hello world';
    final bodyHash = sha256.convert(utf8.encode(body)).toString();

    final email = EmailMessage()
      ..body = body
      ..bodyHash = bodyHash;

    final verifier = EmailMessageVerifier();

    expect(verifier.verifyBody(email), true);
  });

  test('fails when body hash is invalid', () {
    final email = EmailMessage()
      ..body = 'Hello world'
      ..bodyHash = 'invalid_hash';

    final verifier = EmailMessageVerifier();

    expect(verifier.verifyBody(email), false);
  });
}