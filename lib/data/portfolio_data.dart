import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/theme/app_colors.dart';
import 'models/models.dart';

/// Single source of truth for all résumé content shown on the site.
class PortfolioData {
  PortfolioData._();

  static const String name = 'Rupesh Rajak';
  static const String firstName = 'Rupesh';
  static const String role = 'Senior Flutter Developer';
  static const String location = 'Pune, India';
  static const String email = 'rupesh.rajak.official9211@gmail.com';
  static const String phone = '+91 9516687164';
  static const String phoneRaw = '+919516687164';
  static const String linkedin = 'https://www.linkedin.com/in/iamrupeshrajak/';
  static const String github = 'https://github.com/rupeshrajak0285';
  static const String pubDev = 'https://pub.dev/packages/json_form_engine';
  /// Public Google Drive link to the current résumé (what the Resume buttons open).
  static const String resumeUrl = 'https://drive.google.com/file/d/1v4mU9mQsjSibT_eX72Vnb53JXckKTzFM/view?usp=sharing';
  /// Bundled copy kept in the build for offline / direct access.
  static const String resumeAsset = 'assets/docs/Rupesh_Rajak_Resume.pdf';
  static const String siteUrl = 'https://rupeshflutter.web.app';
  /// Source of this site.
  static const String repoUrl = 'https://github.com/rupeshrajak0285/rupesh_portfolio';
  /// Short availability line used in the hero badge.
  static const String availability = 'Open to work · Remote / Pune';
  /// Pre-filled subject for the "Email me" CTAs.
  static const String enquirySubject = 'Flutter project / senior role enquiry';

  static const List<String> heroTitles = [
    'Senior Flutter Developer',
    'Cross-Platform Architect',
    'Odoo ERP Integration Specialist',
    'Open-Source Author',
  ];

  static const String summary =
      'Senior Flutter Developer with 4+ years of experience designing, building and shipping 20+ production '
      'apps for Android, iOS and Web across FinTech, EdTech, HealthTech and Enterprise ERP. I own the full '
      'lifecycle, from requirement analysis and architecture to store release and post-production support, '
      'with deep native integration work (Twilio VoIP, CallKit, BLE devices, Google Maps, ML Kit) and 10+ '
      'Odoo ERP-integrated apps, three of them published on the Odoo Apps Store. I also author open-source '
      'Dart packages: json_form_engine on pub.dev and odoo_network_kit.';

  static const List<String> whyChooseMe = [
    'End-to-end ownership: requirement analysis, architecture, development, release management and post-production support.',
    'Technical leadership: architecture decisions (Clean Architecture, MVVM, BLoC / Provider), code reviews, mentoring juniors and client-facing demos.',
    'Odoo ERP depth: 10+ Odoo-integrated apps, 3 on the Odoo Apps Store, plus companion Odoo addons written in Python.',
    'Native and release engineering: Twilio VoIP, CallKit, PushKit, BLE, Shorebird OTA, flavors, code signing and R8-level crash debugging.',
  ];

  static const List<String> experienceSummary = [
    'Pragmatic Techsoft (2026 – now): 10+ Odoo-integrated apps, including Chivalry CRM with native VoIP, a multi-role Healthcare platform on Odoo 19/20 and three Odoo Apps Store releases.',
    'Vizzhy Inc (2025 – 2026): HealthTech app with BLE / IoT devices, Azure streaming, flavors and Shorebird OTA.',
    'LOGIMONK (2022 – 2025): FinTech, EdTech and enterprise web apps on both stores, with code reviews and mentoring.',
  ];

  static const List<Stat> stats = [
    Stat(value: 4, suffix: '+', label: 'Years Experience'),
    Stat(value: 20, suffix: '+', label: 'Apps Shipped'),
    Stat(value: 10, suffix: '+', label: 'Odoo ERP Apps'),
    Stat(value: 3, suffix: '', label: 'Odoo Store Apps'),
    Stat(value: 2, suffix: '', label: 'Open-Source Packages'),
  ];

  static final List<SocialLink> socials = [
    SocialLink(label: 'LinkedIn', url: linkedin, icon: FontAwesomeIcons.linkedinIn.data),
    SocialLink(label: 'GitHub', url: github, icon: FontAwesomeIcons.github.data),
    SocialLink(label: 'pub.dev', url: pubDev, icon: FontAwesomeIcons.dartLang.data),
    SocialLink(label: 'Email', url: 'mailto:$email', icon: FontAwesomeIcons.envelope.data),
  ];

  static final List<SkillGroup> skillGroups = [
    SkillGroup(
      title: 'Languages & Frameworks',
      icon: FontAwesomeIcons.code.data,
      color: AppColors.primary,
      skills: ['Dart', 'Flutter', 'Flutter Web', 'Android', 'iOS', 'Python (Odoo addons)'],
    ),
    SkillGroup(
      title: 'State Management',
      icon: FontAwesomeIcons.layerGroup.data,
      color: AppColors.secondary,
      skills: ['BLoC / Cubit', 'Provider', 'GetX', 'Riverpod', 'GoRouter', 'GetIt / Injectable'],
    ),
    SkillGroup(
      title: 'Architecture',
      icon: FontAwesomeIcons.diagramProject.data,
      color: AppColors.accent,
      skills: [
        'Clean Architecture',
        'MVVM',
        'SOLID',
        'Repository Pattern',
        'Feature-based Modules',
        'Offline-First Sync',
        'RBAC',
      ],
    ),
    SkillGroup(
      title: 'APIs & Backend',
      icon: Icons.cable_rounded,
      color: AppColors.success,
      skills: [
        'REST',
        'Odoo JSON-RPC / XML-RPC',
        'WebSocket',
        'Dio + Interceptors',
        'JWT / Session Auth',
        'SQLite',
        'Secure Storage',
        'Odoo Custom Modules',
      ],
    ),
    SkillGroup(
      title: 'Firebase & Cloud',
      icon: FontAwesomeIcons.fire.data,
      color: AppColors.warning,
      skills: [
        'Authentication',
        'Cloud Messaging',
        'Firestore',
        'Realtime Database',
        'Crashlytics',
        'Hosting',
        'Azure SDK',
      ],
    ),
    SkillGroup(
      title: 'Native & Integrations',
      icon: Icons.memory_rounded,
      color: AppColors.primary,
      skills: [
        'Platform / Method Channels',
        'Twilio Voice SDK',
        'CallKit & PushKit',
        'Bluetooth (BLE) / IoT',
        'Google Maps & GPS',
        'Google ML Kit (OCR)',
        'Apple Pay & Google Pay',
        'OpenAI API',
        'WhatsApp / SMS APIs',
        'Isolates',
      ],
    ),
    SkillGroup(
      title: 'Quality & Tooling',
      icon: FontAwesomeIcons.screwdriverWrench.data,
      color: AppColors.secondary,
      skills: [
        'Unit & Widget Testing',
        'Flutter DevTools',
        'Performance Profiling',
        'Crash Analysis',
        'Code Reviews',
        'Git & GitHub',
        'Jira / Agile / Scrum',
        'Postman',
      ],
    ),
    SkillGroup(
      title: 'Release & DevOps',
      icon: FontAwesomeIcons.rocket.data,
      color: AppColors.accent,
      skills: [
        'Build Flavors',
        'Code Signing',
        'ProGuard / R8',
        'TestFlight & App Store Connect',
        'Play Console',
        'Shorebird Code Push (OTA)',
        'Odoo Apps Store Publishing',
        'pub.dev Publishing',
      ],
    ),
  ];

  static const List<Experience> experiences = [
    Experience(
      role: 'Senior Flutter Developer',
      company: 'Pragmatic Techsoft Pvt. Ltd. (Pragtech)',
      logo: 'assets/images/pragtech.png',
      companyUrl: 'https://www.pragtech.co.in',
      tagline: 'Odoo ERP services and custom software, Pune',
      period: 'Jun 2026 – Present',
      location: 'Pune, India',
      isCurrent: true,
      products: ['Chivalry CRM', 'Healthcare Management', 'Fleet Management', 'LeadTracker Pro', 'Apartment Maintenance', 'Fitness Tracker', 'Delivery Driver App', 'ACGS Webshop'],
      tech: ['Flutter', 'Odoo 18 / 19 / 20', 'Provider', 'BLoC', 'Dio', 'Twilio Voice', 'CallKit', 'PushKit', 'FCM', 'JSON-RPC', 'Python'],
      highlights: [
        'Lead end-to-end development of 10+ enterprise Flutter apps (Android, iOS) integrated with Odoo ERP for CRM, Helpdesk, Fleet, Attendance, Driver and Task Management, from requirement analysis and architecture through store release.',
        'Sole owner of Chivalry CRM, an Odoo 18 sales CRM (lead pipeline, quotations, chatter, WhatsApp) with native in-app VoIP: Twilio Voice SDK over Platform Channels, CallKit on iOS, full-screen call UI on Android and push-driven incoming calls via FCM and APNs / PushKit, packaged as the internal twilio_voice_kit plugin.',
        'Building the Pragtech Healthcare Management app on Odoo 19/20: one codebase with role-based experiences for patients, doctors, receptionists, nurses, lab technicians and pharmacy staff across appointments, admissions, surgeries, diagnostics, prescriptions, deliveries and invoicing, with companion Odoo addons in Python for FCM push.',
        'Published three apps on the Odoo Apps Store (Apartment Maintenance and Fitness Tracker for Odoo 19, Fleet Management for Odoo 20) and delivered LeadTracker Pro (AI-assisted lead assignment), a delivery driver app and the ACGS Webshop app with Apple Pay, Google Pay and card payments.',
        'Architected maintainable codebases with MVVM, Clean Architecture, Provider / BLoC and Dio: reusable Odoo API services, repository layer, centralised error handling, offline caching, unit tests on fake repositories and white-label branding pulled from Odoo at build time.',
        'Implemented RBAC for 5+ roles with secure token auth and session management, multi-channel messaging (WhatsApp, Facebook, Instagram, SMS, in-app chat) and Google Maps / GPS live tracking with route visualisation.',
        'Own release engineering company-wide: keystore signing, ProGuard / R8, App Store Connect and store submissions. Diagnosed a release-only native crash (R8 stripping Twilio JNI symbols) via logcat / tombstone analysis and fixed it with keep rules.',
        'Produce technical documentation and client demos, review code and work in Agile / Scrum sprints.',
      ],
    ),
    Experience(
      role: 'Flutter Developer',
      company: 'Vardhan SK Health Care Pvt. Ltd. (Vizzhy Inc)',
      logo: 'assets/images/vizzhy_inc.png',
      companyUrl: 'https://www.vizzhy.com',
      tagline: 'HealthTech: connected wellness devices and coaching',
      period: 'Nov 2025 – May 2026',
      location: 'India',
      products: ['Vizzhy Health & Wellness'],
      tech: ['Flutter', 'IoT / BLE', 'Azure SDK', 'Method Channels', 'Shorebird', 'Build Flavors'],
      highlights: [
        'Owned end-to-end development of the Vizzhy Health & Wellness app: Flutter UI, REST APIs, native device connectivity, testing and Android / iOS releases (live on Google Play and the App Store).',
        'Integrated IoT / BLE health devices (glucose monitors, BP monitors, weight scales) and engineered real-time data streaming with the Azure SDK through Method Channels.',
        'Set up Dev / Staging / Prod flavors, code signing and provisioning profiles, and introduced Shorebird Code Push for OTA updates, cutting bug-fix delivery time and store-review dependency.',
        'Optimised API calls, widget rebuilds, memory and state handling, and collaborated with backend and IoT teams on secure, HIPAA-conscious handling of health data.',
      ],
    ),
    Experience(
      role: 'Software Engineer (Flutter)',
      company: 'LOGIMONK Technologies',
      logo: 'assets/images/logimonk.png',
      tagline: 'Software services for FinTech, EdTech and enterprise clients',
      period: 'Nov 2022 – Aug 2025',
      location: 'India',
      products: ['OctaveHI', 'Aspirant League', 'PIMS HQ'],
      tech: ['Flutter', 'Flutter Web', 'Firebase', 'MVVM', 'REST', 'WebSocket', 'Play Store', 'App Store'],
      highlights: [
        'Developed and maintained production apps across Android, iOS and Web, including OctaveHI (FinTech), Aspirant League (EdTech) and PIMS HQ (Enterprise).',
        'Delivered features end to end: UI, state management, REST API and WebSocket integration, Firebase (Auth, Firestore, FCM, Realtime DB), testing and store deployment.',
        'Applied MVVM, SOLID and clean code to build scalable architectures, reusable widget libraries and centralised Dio API services with interceptors and token auth.',
        'Improved performance via efficient rendering, lazy loading and DevTools profiling (60 fps), managed Android / iOS release pipelines, conducted code reviews and mentored junior developers.',
      ],
    ),
  ];

  static const List<Project> projects = [
    Project(
      title: 'Chivalry CRM',
      category: 'Sales CRM · Odoo 18 · VoIP',
      tagline: 'Odoo sales CRM for a real-estate agency, with every customer channel and native VoIP in one app.',
      description:
          'Sales agents at Chivalry (Australia) were switching between Odoo, WhatsApp, Meta inboxes, SMS and a desk phone to work one lead. This app, which I own single-handedly from architecture to store release, brings all of it into one Flutter client on Odoo 18. Agents log in with Odoo session auth and a per-user API key, toggle their availability (synced with the web dialer), work a stage-filtered opportunity pipeline with search, lost filter and priority, and open a lead into a 10-tab timeline: all channels, AI lead summary, Gmail thread with inline reply, Facebook and Instagram ads and DMs, WhatsApp, SMS and VoIP logs, plus chatter and customer linking. Quotations and sales orders are created and edited through Odoo\'s web_save with product search, UoM, taxes, pricelists and payment terms, then confirmed or cancelled. Calling is fully native: Twilio Voice SDK on Android (Kotlin, ~2k lines) and iOS (Swift, ~1.1k lines) exposed through Method and Event channels; incoming calls arrive by FCM into a foreground service with a full-screen CallStyle notification on Android and by PushKit into CallKit on iOS; access tokens refresh every 45 minutes; call logs, recordings with a speed-controlled player and transcripts sync back to Odoo. Provider MVVM, a single Dio + XML-RPC Odoo service with retry and typed exceptions, mocktail unit tests, and ProGuard keep rules that fixed a release-only R8 crash in the Twilio JNI layer.',
      features: [
        'Opportunity pipeline with stage, lost & priority filters; quotations & sales orders',
        '10-tab lead timeline: Gmail, FB / IG ads & DMs, WhatsApp, SMS, VoIP, AI summary',
        'Native Twilio Voice via Method / Event channels (Kotlin + Swift)',
        'Incoming calls: FCM + CallStyle full-screen UI (Android), PushKit + CallKit (iOS)',
        'Call history, recording player & transcripts synced to Odoo',
        'Agent availability toggle, 45-min token refresh, R8 keep rules',
      ],
      tech: ['Flutter', 'Odoo 18', 'Provider', 'Dio', 'XML-RPC', 'Twilio Voice', 'Kotlin', 'Swift', 'CallKit', 'PushKit', 'FCM'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.primary,
      icon: 'assets/images/screens/chivalry/icon.png',
      screenshots: ['assets/images/screens/chivalry/s1.png', 'assets/images/screens/chivalry/s2.png', 'assets/images/screens/chivalry/s3.png', 'assets/images/screens/chivalry/s4.png', 'assets/images/screens/chivalry/s5.png', 'assets/images/screens/chivalry/s6.png'],
      featured: true,
      problem:
          'Sales agents at Chivalry (Australia) were switching between Odoo, WhatsApp, Meta inboxes, SMS and a desk phone to work a single lead.',
      solution:
          'One Flutter client on Odoo 18: a stage-filtered pipeline, a 10-tab lead timeline (Gmail, Facebook / Instagram, WhatsApp, SMS, VoIP, AI summary), quotations through web_save, and fully native Twilio calling with CallKit / PushKit on iOS and FCM-driven full-screen incoming calls on Android.',
      impact:
          'Every channel and the phone in one app, owned single-handedly from architecture to store release. Call logs, recordings and transcripts sync back to Odoo, and a release-only R8 crash in the Twilio JNI layer was fixed with ProGuard keep rules.',
    ),
    Project(
      title: 'Vizzhy Health & Wellness',
      category: 'HealthTech · IoT / BLE',
      tagline: 'Metabolic health tracking from connected devices, live on both stores.',
      description:
          'Vizzhy helps people manage metabolic health by reading their own devices instead of typing numbers in. I owned the Flutter app end to end: UI, REST integration, native device connectivity, testing and Android / iOS releases. Glucose monitors, blood-pressure monitors and weight scales pair over Bluetooth, and readings stream in real time through native code bridged with Method Channels into the Azure SDK pipeline. The project ran on Dev / Staging / Prod flavors with separate signing and provisioning, and shipped Shorebird Code Push so bug fixes reached users in minutes instead of waiting on store review. Performance work on API calls, widget rebuilds and memory, plus HIPAA-conscious handling of health data agreed with the backend and IoT teams.',
      features: [
        'BLE pairing with glucose, BP and weight devices',
        'Real-time streaming via Method Channels into the Azure SDK',
        'Dev / Staging / Prod flavors, signing & provisioning',
        'Shorebird OTA: fixes without store review',
        'HIPAA-conscious health-data handling',
      ],
      tech: ['Flutter', 'BLE / IoT', 'Azure SDK', 'Method Channels', 'REST', 'Shorebird', 'Flavors'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.accent,
      icon: 'assets/images/screens/vizzhy/icon.png',
      screenshots: ['assets/images/screens/vizzhy/s1.png', 'assets/images/screens/vizzhy/s2.png', 'assets/images/screens/vizzhy/s3.png', 'assets/images/screens/vizzhy/s4.png', 'assets/images/screens/vizzhy/s5.png', 'assets/images/screens/vizzhy/s6.png'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.vizzhy.multiomics',
      appStoreUrl: 'https://apps.apple.com/in/app/vizzhy/id6677031163',
      featured: true,
      problem: 'People managing metabolic health had to type readings from their devices in by hand.',
      solution:
          'Bluetooth pairing for glucose monitors, blood-pressure monitors and weight scales, with readings streamed in real time through Method Channels into the Azure SDK pipeline; Dev / Staging / Prod flavors with separate signing and provisioning.',
      impact:
          'Live on Google Play and the App Store. Shorebird Code Push gets bug fixes to users in minutes instead of waiting on store review, with HIPAA-conscious handling of health data agreed with the backend and IoT teams.',
    ),
    Project(
      title: 'OctaveHI · Investor Portal',
      category: 'FinTech',
      tagline: 'Investor and advisor portals with live portfolio analytics, on both stores.',
      description:
          'Investment platform where two roles see the same money from different sides: investors track their portfolio, advisors manage the investors they serve. Secure token-based authentication, real-time portfolio charts and analytics, and FCM alerts for portfolio events, built at LOGIMONK with MVVM, centralised Dio API services with interceptors and token refresh, and released to Google Play and the App Store.',
      features: [
        'Investor & advisor roles',
        'Real-time portfolio charts & analytics',
        'Token-based auth with Dio interceptors',
        'FCM alerts for portfolio events',
      ],
      tech: ['Flutter', 'MVVM', 'Dio', 'REST', 'FCM', 'Charts'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.secondary,
      icon: 'assets/images/screens/octavehi/icon.png',
      screenshots: ['assets/images/screens/octavehi/s1.png', 'assets/images/screens/octavehi/s2.png', 'assets/images/screens/octavehi/s3.png', 'assets/images/screens/octavehi/s4.png', 'assets/images/screens/octavehi/s5.png', 'assets/images/screens/octavehi/s6.png'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.octavehi.app',
      appStoreUrl: 'https://apps.apple.com/in/app/octavehi/id1592076532',
      featured: true,
    ),
    Project(
      title: 'Delivery Driver App',
      category: 'Logistics · Odoo 18',
      tagline: 'Driver app for an Odoo delivery module: dispatch, navigation and proof of delivery.',
      description:
          'Drivers for an Odoo 18 delivery operation needed one screen for the whole run instead of a dispatcher on the phone. The app lists open jobs and broadcast orders with search and load-more pagination, lets a driver toggle availability and accept an order, previews the route with coloured legs and alternates, then drives turn-by-turn with spoken instructions. At the door the driver collects payment, captures a signature and a delivery photo, confirms with the customer\'s delivery code, or rejects / reports an issue with a reason that flows back to Odoo. Location syncs to the server in the background with user consent and throttling. Thin-client architecture over Odoo XML-RPC with a strict UI / services / API / models split, Google Directions with automatic OSRM fallback, and a per-state action-button system driven by the Odoo order state machine.',
      features: [
        'Open & broadcast jobs, availability toggle, search + pagination',
        'Route preview with alternates; turn-by-turn with voice guidance',
        'Collect payment, signature pad, delivery photo, delivery-code confirmation',
        'Reject / report-issue flows with reasons synced to Odoo',
        'Background location sync with consent & throttling',
        'Google Directions → OSRM fallback routing',
      ],
      tech: ['Flutter', 'Odoo 18', 'XML-RPC', 'Provider', 'Google Maps', 'Directions / OSRM', 'TTS', 'Camera'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.warning,
      icon: 'assets/images/screens/delivery/icon.png',
      screenshots: ['assets/images/screens/delivery/s1.png', 'assets/images/screens/delivery/s2.png', 'assets/images/screens/delivery/s3.png', 'assets/images/screens/delivery/s4.png', 'assets/images/screens/delivery/s5.png', 'assets/images/screens/delivery/s6.png', 'assets/images/screens/delivery/s7.png'],
      featured: true,
    ),
    Project(
      title: 'Fastpeer AI',
      category: 'AI · Voice',
      tagline: 'Voice-first AI assistant with lifelike talking avatars, on both stores.',
      description:
          'Consumer voice assistant that turns an OpenAI conversation into a talking avatar: speech in, OpenAI API for the reply, text-to-speech out and a D-ID avatar video lip-synced to the answer, with chat history and multi-modal prompts. The pipeline chains three network services per turn, so the work was in streaming, caching and keeping the UI responsive while video renders. Published to Google Play and the App Store.',
      features: [
        'OpenAI conversational engine',
        'D-ID avatar video generation',
        'Speech-to-text in, text-to-speech out',
        'Chat history & multi-modal prompts',
      ],
      tech: ['Flutter', 'OpenAI', 'D-ID', 'TTS', 'REST'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.pink,
      icon: 'assets/images/screens/fastpeer_ai/icon.png',
      screenshots: ['assets/images/screens/fastpeer_ai/s1.png', 'assets/images/screens/fastpeer_ai/s2.png', 'assets/images/screens/fastpeer_ai/s3.png', 'assets/images/screens/fastpeer_ai/s4.png', 'assets/images/screens/fastpeer_ai/s5.png', 'assets/images/screens/fastpeer_ai/s6.png'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.fastpeer.ai',
      appStoreUrl: 'https://apps.apple.com/gb/app/fastpeer-ai/id6742652329',
    ),
    Project(
      title: 'Fastpeer Business AI',
      category: 'AI · Business',
      tagline: 'Business edition of Fastpeer AI, shipped from the same core.',
      description:
          'Business-focused companion to Fastpeer AI that reuses the same OpenAI, text-to-speech and D-ID avatar pipeline with assistant flows tailored for teams. Maintaining two store products from one shared core kept feature parity and release cadence in step across four store listings.',
      features: [
        'Shared AI core with Fastpeer AI',
        'Business-oriented assistant flows',
        'Avatar video + voice responses',
        'Parallel Play Store & App Store releases',
      ],
      tech: ['Flutter', 'OpenAI', 'D-ID', 'REST'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.pink,
      icon: 'assets/images/screens/fastpeer_business/icon.png',
      screenshots: ['assets/images/screens/fastpeer_business/s1.png', 'assets/images/screens/fastpeer_business/s2.png', 'assets/images/screens/fastpeer_business/s3.png', 'assets/images/screens/fastpeer_business/s4.png', 'assets/images/screens/fastpeer_business/s5.png', 'assets/images/screens/fastpeer_business/s6.png'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.fastpeerbusiness',
      appStoreUrl: 'https://apps.apple.com/in/app/fastpeer-business/id6742652520',
    ),
    Project(
      title: 'Aspirant League',
      category: 'EdTech',
      tagline: 'Competitive-exam prep as live multiplayer gameplay.',
      description:
          'EdTech app that makes competitive-exam practice competitive: students join live rounds over WebSocket, answer against the clock through a timed exam engine, and review analytics dashboards afterwards. Firebase Auth for sign-in and FCM for round alerts. Built at LOGIMONK and published on Google Play and the App Store.',
      features: [
        'WebSocket real-time multiplayer rounds',
        'Timed exam engine',
        'Performance analytics dashboards',
        'Firebase Auth & FCM',
      ],
      tech: ['Flutter', 'WebSocket', 'Firebase Auth', 'FCM', 'Analytics'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.primary,
      icon: 'assets/images/screens/aspirant_league/icon.png',
      screenshots: ['assets/images/screens/aspirant_league/s2.png', 'assets/images/screens/aspirant_league/s3.png', 'assets/images/screens/aspirant_league/s4.png', 'assets/images/screens/aspirant_league/s5.png', 'assets/images/screens/aspirant_league/s6.png'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.aspirantleague.app',
      appStoreUrl: 'https://apps.apple.com/in/app/aspirant-league/id6838343091',
    ),
    Project(
      title: 'PIMS HQ',
      category: 'Enterprise · Web',
      tagline: 'Enterprise dashboards and invoicing as a responsive Flutter Web app.',
      description:
          'Enterprise web application built entirely in Flutter Web: responsive dashboards, invoicing and real-time data modules whose layouts are driven by API responses rather than hard-coded screens. Clean architecture kept the data, domain and presentation layers independent so the same modules scale from laptop to wide desktop. Live at pimshq.com.',
      features: [
        'Responsive Flutter Web layouts',
        'API-driven dynamic rendering',
        'Invoicing & reporting modules',
        'Clean architecture layers',
      ],
      tech: ['Flutter Web', 'REST', 'Clean Architecture', 'Responsive'],
      platforms: [ProjectPlatform.web],
      accent: AppColors.warning,
      image: 'assets/images/pims_project.png',
      webUrl: 'https://www.pimshq.com/',
    ),
    Project(
      title: 'Apartment Maintenance Mobile App',
      category: 'PropTech · Odoo 19 Helpdesk',
      tagline: 'Three-role maintenance ticketing for housing societies, live on the Odoo Apps Store.',
      description:
          'Housing societies run maintenance over phone calls and WhatsApp, so nobody knows who owns a job or whether it got done. This mobile app puts the whole loop on Odoo 19 Helpdesk for three roles. Apartment owners register properties (admin-approved, with address-change requests), raise tickets with category, sub-category, priority, photos and a preferred date, follow a 13-stage lifecycle from New to Closed, reopen with "Report Issue" and rate the job 1 to 5 stars. Technicians accept or reject with a reason, start a work timer, request reschedules and close with remarks and completion photos. Admins approve properties and reschedules, assign and reassign across Helpdesk teams, verify and close, and track KPIs, with parts delivery orders, repair orders, FSM tasks and planning slots surfaced from Odoo. Built as MVVM + Repository with flutter_bloc and get_it, Dio JSON-RPC against custom /apartment/* endpoints, an sqflite offline queue that replays pending work, FCM push with an in-app notification centre, and four build flavors (dev, admin, owner, technician).',
      features: [
        'Owner, technician & admin roles with server-side role resolution',
        '13-stage ticket lifecycle: accept / reject, work timer, reschedule approvals, verify & close',
        'Property & address-change approvals, 1–5 star job ratings',
        'Parts delivery, repair orders, FSM tasks & planning from Odoo',
        'sqflite offline queue with pending-sync replay',
        'FCM push + in-app notification centre, 4 build flavors',
      ],
      tech: ['Flutter', 'Odoo 19', 'Helpdesk', 'JSON-RPC', 'BLoC', 'get_it', 'sqflite', 'FCM'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.secondary,
      icon: 'assets/images/screens/apartment/icon.png',
      odooUrl: 'https://apps.odoo.com/apps/modules/19.0/apartment_maintenance_mobile_app',
      videoUrl: 'https://youtu.be/e6cndLYYNoY',
      videoTitle: 'Apartment Maintenance Ticket Management in Odoo 19 | Full demo',
      featured: true,
    ),
    Project(
      title: 'LeadTracker Pro',
      category: 'Field Sales · Odoo 19',
      tagline: 'Assignment-aware field-sales app with geofenced visits and live team tracking.',
      description:
          'Field-sales teams lose leads between the manager who assigns them and the rep who is actually nearby. LeadTracker Pro closes that gap on Odoo 19 CRM for two roles. Managers create leads, pin them on the map and get a ranked "best salesperson" suggestion scored on distance, current workload, territory and availability, then re-ranked by real road ETA from Google Directions. Salespeople accept or reject with a reason (rejected leads return to a reassignment queue that greys out previous rejecters), start a geofence-checked visit, navigate with a locked-in navigation screen and close the visit with an outcome, remarks and meeting minutes; reschedules need manager approval. A background location service with offline buffering, heartbeat and interruption logging feeds a live team map that the manager polls every 5 seconds, and Odoo crons escalate acceptance SLAs and purge old location logs. Clean Architecture (domain / data / presentation) with flutter_bloc, Dio and a hand-written composition root; 27 test files on the Flutter side and 41 Python tests on the companion Odoo addon, which exposes ~40 RPC methods on a single API model.',
      features: [
        'Manager & salesperson roles mapped from Odoo groups and record rules',
        'Scored lead assignment: distance, workload, territory, availability + road ETA',
        'Accept / reject with reasons, reassignment queue, manager-approved reschedules',
        'Geofenced visit start, locked navigation, outcome + meeting minutes',
        'Background tracking with offline buffering & interruption logs',
        'Clean Architecture + BLoC, 27 Flutter test files, 41 Odoo tests',
      ],
      tech: ['Flutter', 'Odoo 19', 'BLoC', 'Clean Architecture', 'Dio', 'Google Maps', 'Directions API', 'Python'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.primary,
      icon: 'assets/images/screens/leadtracker/icon.png',
      screenshots: [
        'assets/images/screens/leadtracker/s1.png',
        'assets/images/screens/leadtracker/s2.png',
        'assets/images/screens/leadtracker/s3.png',
        'assets/images/screens/leadtracker/s4.png',
        'assets/images/screens/leadtracker/s5.png',
        'assets/images/screens/leadtracker/s6.png',
        'assets/images/screens/leadtracker/s7.png',
        'assets/images/screens/leadtracker/s8.png',
      ],
      featured: true,
      problem: 'Field-sales teams lose leads between the manager who assigns them and the rep who is actually nearby.',
      solution:
          'A ranked "best salesperson" suggestion scored on distance, workload, territory and availability, re-ranked by real road ETA from Google Directions; geofence-checked visits, a reassignment queue for rejected leads and a live team map fed by background tracking with offline buffering.',
      impact:
          'Clean Architecture + BLoC with 27 Flutter test files and 41 Python tests on the companion Odoo addon (~40 RPC methods on one API model). Acceptance SLAs escalate and old location logs purge through Odoo crons.',
    ),
    Project(
      title: 'Fleet Management Mobile App',
      category: 'Fleet · Odoo 20',
      tagline: 'Admin and driver apps with live GPS tracking, shifts and task dispatch, on the Odoo Apps Store.',
      description:
          'Dispatchers need to know where every driver is, what they are working on and how long their shift ran, without buying trackers. This Odoo 20 app turns each driver\'s phone into the tracker. Admins create drivers (Odoo users plus employees with vehicle number and type, which picks the map marker), dispatch tasks with a customer, destination pin, assignees and deadline, and watch a live map with Live / Break / Offline / Off-duty states, shift timelines and recorded routes. Drivers check in and out of shifts, take reason-coded breaks, run tasks from a home map with turn-by-turn guidance and can only complete a task within 50 m of the pin with a fresh, accurate fix. Location runs as an Android foreground service with an adaptive stream (5 m / 4 s moving, 25 m / 20 s parked), uploads positions with backoff and batches route points to Odoo attachments; recorded tracks are snapped to roads with the Google Roads API. Provider MVVM over repository interfaces, JSON-RPC login with XML-RPC data calls, SharedPreferences caching with stale-data and offline banners, en / es / ar localisation and light / dark themes, backed by 101 test files.',
      features: [
        'Admin & driver roles; drivers created as Odoo users + employees',
        'Task dispatch with customer, pin, assignees & deadline; 50 m arrival check',
        'Shift check-in / out and reason-coded breaks on hr.attendance',
        'Adaptive foreground GPS service with backoff and route batching',
        'Live map, shift timeline & road-snapped route playback',
        'Offline cache, en / es / ar, dark mode, 101 test files',
      ],
      tech: ['Flutter', 'Odoo 20', 'Provider', 'XML-RPC', 'Google Maps', 'Directions & Roads API', 'Geolocator', 'Foreground Service'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.warning,
      icon: 'assets/images/screens/fleet/icon.png',
      screenshots: [
        'assets/images/screens/fleet/s1.png',
        'assets/images/screens/fleet/s2.png',
        'assets/images/screens/fleet/s3.png',
        'assets/images/screens/fleet/s4.png',
        'assets/images/screens/fleet/s5.png',
        'assets/images/screens/fleet/s6.png',
        'assets/images/screens/fleet/s7.png',
      ],
      odooUrl: 'https://apps.odoo.com/apps/modules/20.0/pragtech_fleet_tracking_management',
      featured: true,
      problem:
          'Dispatchers need to know where every driver is, what they are working on and how long their shift ran, without buying dedicated trackers.',
      solution:
          'Each driver\'s phone becomes the tracker: an adaptive Android foreground GPS service (5 m / 4 s moving, 25 m / 20 s parked) with backoff and route batching, shift check-in / out and reason-coded breaks on hr.attendance, task dispatch with a 50 m arrival check, and recorded tracks snapped with the Google Roads API.',
      impact:
          'Published on the Odoo Apps Store for Odoo 20. Offline cache with stale-data banners, en / es / ar localisation, light / dark themes and 101 test files.',
    ),
    Project(
      title: 'RoomRadar',
      category: 'PropTech · Firebase',
      tagline: 'Map-first room and rental finder with an admin moderation console.',
      description:
          'Three-sided rental marketplace on Firebase: seekers search approved listings within a 1 to 10 km radius using geohash queries on Firestore and contact owners by call or WhatsApp; owners list properties with photo upload to Storage and GPS capture; admins approve listings and block users from a dashboard that also runs on Flutter Web. Google Sign-In, GoRouter navigation, BLoC state and GetIt / Injectable dependency injection.',
      features: [
        'Seeker, owner & admin roles',
        'Geohash radius search (1–10 km) on Firestore',
        'Listings with photo upload & GPS capture',
        'Admin approvals & user blocking (Flutter Web too)',
        'GoRouter, BLoC, GetIt / Injectable DI',
      ],
      tech: ['Flutter', 'Firebase', 'Google Maps', 'BLoC', 'GoRouter'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios, ProjectPlatform.web],
      accent: AppColors.accent,
      icon: 'assets/images/screens/room_radar/icon.png',
    ),
    Project(
      title: 'Fitness Tracker Mobile App',
      category: 'Fitness · Odoo 19 CRM',
      tagline: 'Member app for gyms and coaches: plans, daily logs and progress, live on the Odoo Apps Store.',
      description:
          'Gyms and personal trainers manage members in Odoo but members had no way to see their plan or report back. This Odoo 19 app is the member side of a Fitness CRM: coaches and admins work in Odoo dashboards, members work in the app. New members self-register as portal users and wait for staff approval; once in, they follow a day-wise workout plan (16 workout types with alternative exercises) and a diet plan, log water, sleep, steps, mood and meals with photos, submit one weekly measurement (weight, BMI, arm, thigh, hip and more, with progress photos), read a 30 / 90-day weight trend with logged-day counts, receive coach feedback tied to specific logs and call or email their trainer in one tap. MVVM with flutter_bloc (14 blocs) and get_it, a custom Dio JSON-RPC client that uses the member\'s session for their own data and a service account for reset-password and registration flows, an Odoo schema file as the single source of model and field names, hand-drawn charts, and 17 test files with fake repositories. Server config is injected per build with dart-define.',
      features: [
        'Member self-registration with staff approval (portal users)',
        'Day-wise workout plans (16 types, alternatives) & diet plans',
        'Daily logs: water, sleep, steps, mood, meals with photos',
        'Weekly measurements, BMI, progress photos & 30 / 90-day trend',
        'Coach feedback on specific logs; one-tap trainer call / email',
        'BLoC + get_it, custom JSON-RPC client, 17 test files',
      ],
      tech: ['Flutter', 'Odoo 19', 'BLoC', 'get_it', 'Dio', 'JSON-RPC'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.success,
      icon: 'assets/images/screens/fitness/icon.png',
      odooUrl: 'https://apps.odoo.com/apps/modules/19.0/pragmatic_fitness_mobile_app',
      videoUrl: 'https://youtu.be/2aM7HNb9rZ0',
      videoTitle: 'Odoo Fitness Tracker Mobile App Demo | Workout Plans, Diet & Client Progress',
      featured: true,
    ),
    Project(
      title: 'Spa & Salon All-in-One',
      category: 'Lifestyle · Odoo',
      tagline: 'Spa and salon operations app on Odoo, currently in development.',
      description: 'Next Pragtech Odoo product in progress: a mobile app for spa and salon businesses reusing the Odoo JSON-RPC service layer, role-based shells and widget library proven in the Apartment Maintenance and Fitness apps.',
      features: ['Shared Odoo JSON-RPC service layer', 'Role-based shells', 'Reusable widget library'],
      tech: ['Flutter', 'Odoo', 'JSON-RPC'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.pink,
      icon: 'assets/images/screens/spa_salon/icon.png',
      inProgress: true,
    ),
    Project(
      title: 'Pragtech Healthcare Management',
      category: 'HealthTech · Odoo 19/20',
      tagline: 'One white-label hospital app for six roles, from booking to discharge.',
      description:
          'Hospitals running Pragtech\'s Odoo medical suite had the back office in Odoo but patients and ward staff still worked on paper and phone. This app gives six roles one codebase. Patients book against doctor slots, cancel, see lab and imaging results, prescriptions, invoices and a read-only medical summary. Doctors manage slots, confirm or reject appointments with a reason, raise lab and imaging requests, prescribe, confirm admissions and surgeries. Receptionists register admissions, merge and post invoices and collect payments; nurses record vitals, transfer beds, fill pre-op checklists and complete visits; lab technicians enter results; pharmacy bills prescriptions with stock and lot checks and validates deliveries. Every hand-off (results ready, invoice due, medicines delivered) raises a role-targeted FCM push plus an in-app inbox entry, with a 24-hour appointment-reminder cron. Feature-based MVVM with Provider across 14 features (~70 screens, 333 Dart files), 16 repositories behind a custom XML-RPC / JSON-RPC Odoo client on Dio, 59 unit-test files on fake repositories plus live-server role tests, en / es / ar localisation with RTL, and white-label branding (colours, logo, app name, splash) pulled from Odoo settings at launch and at build time. I also wrote the two companion Odoo addons in Python: appointment-linked diagnostics and prescription invoicing, and the FCM HTTP v1 notification engine with model hooks and multilingual message templates.',
      features: [
        '6 roles: patient, doctor, receptionist, nurse, lab technician, pharmacy',
        'Appointments & slots, admissions with bed transfers, surgeries with pre-op checklists',
        'Lab / imaging requests & results, prescriptions, pharmacy billing & deliveries',
        'Invoice merge / post / payment, patient medical summary',
        'Role-targeted FCM push + in-app inbox via custom Python addons',
        'White-label branding from Odoo, en / es / ar RTL, 59 test files',
      ],
      tech: ['Flutter', 'Odoo 19/20', 'Provider', 'Dio', 'XML-RPC', 'FCM', 'Python', 'i18n'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.success,
      icon: 'assets/images/screens/healthcare/icon.png',
      screenshots: [
        'assets/images/screens/healthcare/s1.png',
        'assets/images/screens/healthcare/s2.png',
        'assets/images/screens/healthcare/s3.png',
        'assets/images/screens/healthcare/s4.png',
      ],
      featured: true,
      problem:
          'Hospitals running Pragtech\'s Odoo medical suite had the back office in Odoo, but patients and ward staff still worked on paper and phone.',
      solution:
          'One white-label codebase with six role-based experiences (patient, doctor, receptionist, nurse, lab technician, pharmacy) across appointments, admissions, surgeries, diagnostics, prescriptions, pharmacy billing and invoicing, plus two companion Python addons for role-targeted FCM push and a 24-hour reminder cron.',
      impact:
          '14 features, ~70 screens, 333 Dart files, 16 repositories and 59 unit-test files on fake repositories; en / es / ar with RTL, and branding (colours, logo, name, splash) pulled from Odoo at launch and at build time.',
    ),
    Project(
      title: 'ACGS Webshop',
      category: 'E-commerce · Odoo',
      tagline: 'Native shopping app for an Odoo webshop, with Apple Pay and Google Pay.',
      description:
          'Mobile storefront for All Creatures Great & Small, Inc. that sells from the same Odoo catalogue and orders as their website. Customers browse and search products, save favourites, manage a cart with multiple addresses and delivery methods, pay with Apple Pay, Google Pay or card, and follow order history and detail. Push messaging and a force-update service keep installed versions in step with backend changes.',
      features: [
        'Catalogue, search & favourites from Odoo',
        'Cart, multiple addresses & delivery methods',
        'Apple Pay, Google Pay & card payments',
        'Order history & detail',
        'Push messaging & force-update service',
      ],
      tech: ['Flutter', 'Odoo', 'Payments', 'FCM', 'WebView'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: AppColors.warning,
    ),
    Project(
      title: 'twilio_voice_kit',
      category: 'Plugin · Native',
      tagline: 'Twilio Voice calling layer for Flutter, built for Chivalry CRM and being extracted into a plugin.',
      description:
          'The native calling stack I built inside Chivalry CRM, now being packaged as a reusable Flutter plugin. Android (Kotlin, Twilio voice-android 6.x): a push service that turns FCM call invites into a foreground incoming-call service with ringtone and a full-screen CallStyle notification, a call manager for outbound dialling, mute, speaker and hold, and ProGuard keep rules for the Twilio / WebRTC JNI layer. iOS (Swift, TwilioVoice pod): PushKit registration, CallKit provider and audio-session handling so calls ring on the lock screen. Dart side: a MethodChannel for commands and an EventChannel for call state, wrapped in a small platform service with token refresh.',
      features: [
        'MethodChannel commands + EventChannel call-state stream',
        'Android: FCM invite → foreground service → CallStyle full-screen UI',
        'iOS: PushKit + CallKit provider with audio-session routing',
        'ProGuard / R8 keep rules for Twilio & WebRTC',
      ],
      tech: ['Dart', 'Kotlin', 'Swift', 'Twilio Voice', 'CallKit', 'PushKit', 'FCM'],
      platforms: [ProjectPlatform.package],
      accent: AppColors.pink,
      inProgress: true,
    ),
    Project(
      title: 'json_form_engine',
      category: 'Open Source · pub.dev',
      tagline: 'JSON-driven dynamic form builder for Flutter: 150 pub points, 6 platforms.',
      description:
          'Open-source (MIT) package that renders validated, conditional, multi-step forms from a JSON schema instead of hand-built widgets: 50+ field types, validation rules, conditional logic, wizard steps, theming and localisation, plus built-in image, camera and file pickers. Scores 150 pub points, supports all 6 Flutter platforms and is adopted across internal Pragtech projects. Published and maintained on pub.dev (v0.3.1).',
      features: [
        '50+ field types with validation',
        'Conditional logic & multi-step wizards',
        'Image, camera & file pickers',
        'Theming & localisation, 6 platforms',
      ],
      tech: ['Dart', 'Flutter', 'pub.dev'],
      platforms: [ProjectPlatform.package],
      accent: AppColors.accent,
      pubDevUrl: pubDev,
      githubUrl: '$github/json_form_engine',
    ),
    Project(
      title: 'odoo_network_kit',
      category: 'Open Source · Dart',
      tagline: 'Reusable Dart / Flutter network layer for Odoo v14 – v18+.',
      description:
          'After writing the same Odoo client for the fifth app, I extracted it. odoo_network_kit is an open-source Dart library (MIT) that wraps Odoo JSON-RPC on top of Dio: password or API-key login, automatic session-cookie handling, typed ORM helpers (searchRead, create, write, unlink), attachment and binary helpers, typed exceptions, retry on timeouts and 5xx errors, and session-expiry callbacks, so a new Odoo app starts from a tested transport layer instead of a blank file.',
      features: [
        'Password & API-key login',
        'ORM helpers: searchRead, create, write, unlink',
        'Attachment / binary helpers',
        'Retry on timeouts & 5xx, typed exceptions',
      ],
      tech: ['Dart', 'Flutter', 'Dio', 'Odoo', 'JSON-RPC'],
      platforms: [ProjectPlatform.package],
      accent: AppColors.secondary,
      githubUrl: '$github/odoo_network_kit',
    ),
    Project(
      title: 'ScanVault',
      category: 'OCR · ML Kit',
      tagline: 'On-device OCR for cards and bank passbooks, with no data leaving the phone.',
      description:
          'Flutter OCR app that reads credit / debit cards (number, expiry, holder) and Indian bank passbooks (holder, account number, IFSC) entirely on device with Google ML Kit text recognition. Parsers are unit-tested, card numbers pass Luhn validation and are masked for display. BLoC + MVVM with get_it dependency injection.',
      features: [
        'Google ML Kit text recognition',
        'Luhn validation & card masking',
        'Passbook parsing (account, IFSC)',
        'BLoC + MVVM, get_it DI, unit tests',
      ],
      tech: ['Flutter', 'ML Kit', 'BLoC', 'get_it', 'OCR'],
      platforms: [ProjectPlatform.android],
      accent: AppColors.warning,
      githubUrl: '$github/scanvault',
    ),
  ];

  /// Engagement types shown as chips on the "Hire me" section.
  static const List<String> engagementTypes = [
    'Full-time · remote or Pune',
    'Contract / freelance',
    'Fixed-scope MVP',
    'Code review & consulting',
  ];

  static const String howIWork =
      'A short architecture note before code, weekly demos on real devices, tests on the critical path and a release '
      'checklist for every store submission. Remote-first from Pune (IST), with daily overlap for EU hours and US mornings.';

  static final List<Service> services = [
    Service(
      title: 'Flutter app, end to end',
      description:
          'From requirement analysis and architecture to store release and post-production support, for Android, iOS and Web.',
      icon: FontAwesomeIcons.mobileScreenButton.data,
      color: AppColors.primary,
      bullets: ['Clean Architecture / MVVM with BLoC or Provider', 'Unit & widget tests, build flavors, CI-ready', 'Play Store & App Store submissions'],
    ),
    Service(
      title: 'Odoo ERP mobile integration',
      description:
          'Companion apps for Odoo 14 to 20: JSON-RPC / XML-RPC layer, roles from Odoo groups, offline sync and Python addons for push.',
      icon: FontAwesomeIcons.cubes.data,
      color: AppColors.accent,
      bullets: ['10+ Odoo apps, 3 on the Odoo Apps Store', 'Custom addons & RPC endpoints in Python', 'odoo_network_kit as a tested transport layer'],
    ),
    Service(
      title: 'Native integrations',
      description:
          'VoIP (Twilio, CallKit, PushKit), BLE / IoT devices, Google Maps with background GPS, Apple Pay and Google Pay.',
      icon: Icons.memory_rounded,
      color: AppColors.pink,
      bullets: ['Platform channels in Kotlin & Swift', 'Foreground services, push-driven call UI', 'Real-time device streaming'],
    ),
    Service(
      title: 'App rescue & release engineering',
      description:
          'Inherited codebase, release-only crash or a store rejection? I profile, fix and ship it.',
      icon: Icons.build_rounded,
      color: AppColors.warning,
      bullets: ['R8 / ProGuard, signing & provisioning', 'Shorebird OTA, flavors, performance profiling', 'DevTools-driven jank and memory fixes'],
    ),
  ];

  // TODO: replace with real quotes (name, role, company) before deploying.
  // Cards marked `placeholder: true` are hidden in release builds until then.
  static const List<Testimonial> testimonials = [
    Testimonial(
      placeholder: true,
      quote:
          'Rupesh took our Odoo CRM app from a rough spec to both stores, including the native calling we thought would need a second developer.',
      name: 'Client name',
      role: 'Founder',
      company: 'Company',
    ),
    Testimonial(
      placeholder: true,
      quote:
          'Clear architecture notes, weekly demos and a release that just worked. The BLE streaming he built is still running untouched.',
      name: 'Client name',
      role: 'Product lead',
      company: 'Company',
    ),
    Testimonial(
      placeholder: true,
      quote: 'He inherited a crashing release build, found the R8 issue in a day and fixed it with keep rules instead of guesswork.',
      name: 'Colleague name',
      role: 'Engineering manager',
      company: 'Company',
    ),
  ];

  /// Stores and registries where the work is live; counts derive from [projects].
  static List<PublishedChannel> get publishedWork {
    final play = projects.where((p) => p.playStoreUrl != null).length;
    final appStore = projects.where((p) => p.appStoreUrl != null).length;
    final odoo = projects.where((p) => p.odooUrl != null).length;
    return [
      PublishedChannel(
        label: 'Google Play',
        detail: '$play apps live',
        color: AppColors.success,
        asset: 'assets/images/play_store.png',
        projectFilter: 'On Stores',
      ),
      PublishedChannel(
        label: 'App Store',
        detail: '$appStore apps live',
        color: AppColors.secondary,
        asset: 'assets/images/app_store.png',
        projectFilter: 'On Stores',
      ),
      PublishedChannel(
        label: 'Odoo Apps Store',
        detail: '$odoo published apps',
        color: AppColors.pink,
        icon: Icons.storefront_rounded,
        projectFilter: 'Odoo Store',
      ),
      PublishedChannel(
        label: 'pub.dev',
        detail: 'json_form_engine · 150 points',
        color: AppColors.accent,
        icon: FontAwesomeIcons.dartLang.data,
        url: pubDev,
      ),
    ];
  }

  static const List<Education> education = [
    Education(
      degree: 'B.E. Electronics & Communication Engineering',
      institution: 'Rajiv Gandhi Proudyogiki Vishwavidyalaya (RGPV), Bhopal',
      year: '2020',
      score: 'CGPA 7.6',
      logo: 'assets/images/rgpv_logo.png',
    ),
    Education(
      degree: 'Higher Secondary (12th)',
      institution: 'MP Board of Secondary Education, Bhopal',
      year: '2016',
      score: '88%',
      logo: 'assets/images/mp_board_logo.png',
    ),
    Education(
      degree: 'Secondary (10th)',
      institution: 'MP Board of Secondary Education, Bhopal',
      year: '2014',
      score: '82%',
      logo: 'assets/images/mp_board_logo.png',
    ),
  ];
}
