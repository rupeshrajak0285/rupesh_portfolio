import '../core/theme/app_colors.dart';
import 'models/engineering.dart';

/// "How it is built": three real systems. Facts match the project entries in
/// portfolio_data.dart; keep the two in step.
class EngineeringData {
  EngineeringData._();

  static const List<(String, String)> numbers = [
    ('195', 'test files across three apps'),
    ('6', 'user roles from one codebase'),
    ('~3k', 'lines of Kotlin and Swift for calling'),
    ('16', 'repositories in the hospital app'),
  ];

  static const List<SystemDesign> systems = [
    SystemDesign(
      name: 'Phone calls inside a CRM',
      project: 'Chivalry CRM',
      color: AppColors.primary,
      summary: 'How an incoming call reaches a locked phone and ends up as a record in Odoo.',
      nodes: [
        SystemNode('Twilio Voice', 'Call invite', 'The call starts here. The app refreshes its access token every 45 minutes so it stays registered for calls.'),
        SystemNode('FCM / PushKit', 'Wake the phone', 'Android receives the invite through FCM and iOS through PushKit, so a call can arrive when the app is not open.'),
        SystemNode('Kotlin / Swift', 'Ring natively', 'Android shows a full-screen CallStyle notification from a foreground service. iOS reports the call to CallKit and manages the audio session.'),
        SystemNode('Platform channels', 'Native to Dart', 'A MethodChannel carries commands such as mute, hold and speaker. An EventChannel streams the call state back.'),
        SystemNode('Flutter + Provider', 'Call screen', 'A small Dart service wraps both channels, so screens listen to one call state and never touch native code.'),
        SystemNode('Odoo 18', 'Call history', 'Call logs, recordings and transcripts sync to the lead, where the agent can play them back.'),
      ],
      decisions: [
        ('Native ringing, not a Flutter screen', 'A locked phone has to ring before Flutter has started.'),
        ('Two channels instead of one', 'Commands need an answer; call state is a stream. Keeping them apart keeps both simple.'),
        ('R8 keep rules for Twilio', 'Release builds crashed in the JNI layer while debug builds worked. Native logs showed the cause.'),
      ],
      codeFile: 'call_service.dart',
      code: '''
class CallService {
  static const _commands = MethodChannel('voice/commands');
  static const _events = EventChannel('voice/events');

  // One stream of call state for every screen.
  Stream<CallState> get states => _events
      .receiveBroadcastStream()
      .map(CallState.fromEvent);

  Future<void> mute(bool on) =>
      _commands.invokeMethod('mute', {'on': on});
}''',
    ),
    SystemDesign(
      name: 'Live GPS from a driver\'s phone',
      project: 'Fleet Management Mobile App',
      color: AppColors.warning,
      summary: 'How a normal phone replaces a vehicle tracker, from the GPS fix to the dispatcher\'s map.',
      nodes: [
        SystemNode('Phone GPS', 'Adaptive stream', 'A fix every 5 m or 4 s while driving, and every 25 m or 20 s while parked.'),
        SystemNode('Foreground service', 'Keep running', 'On Android the stream runs in a foreground service, so tracking goes on with the screen off.'),
        SystemNode('Upload layer', 'Backoff and batches', 'Live positions retry with backoff. Route points are collected and sent in batches.'),
        SystemNode('Odoo 20', 'Shifts and routes', 'Shifts and breaks are stored on hr.attendance. Route points are saved as attachments.'),
        SystemNode('Admin map', 'Live view', 'Drivers show as Live, Break, Offline or Off duty. Recorded routes are snapped to roads with the Google Roads API.'),
      ],
      decisions: [
        ('Slower updates while parked', 'A parked vehicle needs fewer fixes, which means less GPS and network use.'),
        ('Live position and route sent separately', 'The map needs the latest point quickly; the full route can wait for a batch.'),
        ('50 m check before "Complete"', 'It needs a fresh and accurate fix, so an old location cannot close a task.'),
      ],
      codeFile: 'location_settings.dart',
      code: '''
LocationSettings settingsFor({required bool moving}) {
  return AndroidSettings(
    accuracy: LocationAccuracy.high,
    // Fewer fixes while the vehicle is parked.
    distanceFilter: moving ? 5 : 25,
    intervalDuration: Duration(
      seconds: moving ? 4 : 20,
    ),
  );
}''',
    ),
    SystemDesign(
      name: 'One hospital app, six roles',
      project: 'Pragtech Healthcare Management',
      color: AppColors.success,
      summary: 'How about 70 screens for six kinds of user stay in one codebase that can be tested.',
      nodes: [
        SystemNode('Role shells', 'Six entry points', 'Patient, doctor, receptionist, nurse, lab technician and pharmacy each get their own shell and navigation.'),
        SystemNode('Feature modules', 'MVVM + Provider', '14 features, each with its own screens and view models.'),
        SystemNode('Repositories', '16 contracts', 'View models depend on repositories, not on Odoo, so unit tests run on fake ones.'),
        SystemNode('Odoo client', 'Dio + RPC', 'One custom client on Dio speaks both XML-RPC and JSON-RPC.'),
        SystemNode('Python addons', 'Odoo 19 / 20', 'Two addons I wrote: diagnostics with prescription invoicing, and the notification engine.'),
        SystemNode('FCM push', 'Next role notified', 'When results are ready or an invoice is due, the right role gets a push and an in-app inbox entry.'),
      ],
      decisions: [
        ('One app instead of six', 'Roles share the data layer and design, so a fix reaches every role at once.'),
        ('Fake repositories in tests', '59 unit-test files run without a server. Separate role tests run against a live one.'),
        ('Branding read from Odoo', 'Colours, logo and app name come from settings, so each hospital gets its own look.'),
      ],
      codeFile: 'appointment_repository.dart',
      code: '''
abstract interface class AppointmentRepository {
  Future<List<Slot>> slots(int doctorId);
  Future<Appointment> book(Slot slot);
}

// The app uses the Odoo version, unit tests the fake.
class BookingViewModel extends ChangeNotifier {
  BookingViewModel(this._repo);
  final AppointmentRepository _repo;
}''',
    ),
  ];
}
