import 'package:email_pb_viewer/generated_proto/proto/email_message.pb.dart';
import 'package:email_pb_viewer/services/email_message_loader.dart';

// Repository responsible for retrieving email data
class EmailRepository {
  final EmailMessageLoader emailMessageLoader;

  EmailRepository(this.emailMessageLoader);

  // Fetches the email message from the data source
  // Currently loads the email from local assets, can later be replaced with an API
  Future<EmailMessage> fetchEmail() {
    return emailMessageLoader.loadEmail();
  }
}