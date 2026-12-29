/// One `messages/{id}` document: a contact-form submission.
class ContactMessage {
  const ContactMessage({
    required this.name,
    required this.email,
    required this.subject,
    required this.message,
    this.company = '',
    this.at,
  });

  factory ContactMessage.fromMap(Map<String, dynamic> m, DateTime? at) {
    String str(String k) => m[k] is String ? m[k] as String : '';
    return ContactMessage(
      name: str('name'),
      email: str('email'),
      subject: str('subject'),
      message: str('message'),
      company: str('company'),
      at: at,
    );
  }

  final String name, email, subject, message, company;
  final DateTime? at;
}
