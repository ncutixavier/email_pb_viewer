import 'package:flutter_test/flutter_test.dart';
import 'package:email_pb_viewer/helpers/error_handling.dart';

void main() {
  test('returns correct message for invalid format', () {
    final message = EmailErrorHandler.messageFor(EmailErrorType.invalidFormat);
    expect(message, 'Email file is corrupted or invalid');
  });
}
