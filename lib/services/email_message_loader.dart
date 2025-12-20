import 'package:email_pb_viewer/generated_proto/proto/email_message.pb.dart';
import 'package:flutter/services.dart';

class EmailMessageLoader {
  Future<EmailMessage> loadEmail() async {
    // Load the binary .pb file from assets
    final data = await rootBundle.load('assets/sample_email.pb');

    // Decode protobuf into Dart object
    return EmailMessage.fromBuffer(data.buffer.asUint8List());
  }
}
