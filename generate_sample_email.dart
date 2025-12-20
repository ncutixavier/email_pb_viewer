import 'dart:io';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:email_pb_viewer/generated_proto/proto/email_message.pb.dart';

void main() async {
  const body = 'Hello, this is a sample email stored in Protocol Buffers.';
  final imageBytes = await File('sample_image.jpg').readAsBytes();
  final bodyHash = sha256.convert(utf8.encode(body)).toString();
  final imageHash = sha256.convert(imageBytes).toString();

  final email = EmailMessage()
    ..senderName = 'Example'
    ..senderEmailAddress = 'info@example.com'
    ..subject = 'Sample Email'
    ..body = body
    ..attachedImage = imageBytes
    ..bodyHash = bodyHash
    ..imageHash = imageHash;

  await File('sample_email.pb').writeAsBytes(email.writeToBuffer());
}
