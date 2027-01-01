import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../core/theme/app_colors.dart';
import 'models/models.dart';

/// Single source of truth for all résumé content shown on the site.
class PortfolioData {
  PortfolioData._();

  static const String name = 'Rupesh Rajak';
  static const String firstName = 'Rupesh';
  static const String role = 'Software Engineer | Flutter & .NET';
  static const String location = 'Pune, India';
  static const String email = 'rupesh.flutterdev@gmail.com';
  static const String phone = '+91 95166 87164';
  static const String phoneRaw = '+919516687164';
  static const String linkedin = 'https://www.linkedin.com/in/iamrupeshrajak/';
  static const String github = 'https://github.com/rupeshrajak0285';
  static const String pubDev = 'https://pub.dev/packages/json_form_engine';
  /// Bundled résumé (what the Resume buttons open). Replace the file to update it.
  static const String resumeAsset = 'assets/docs/Rupesh_Rajak_Resume.pdf';
  static const String siteUrl = 'https://rupeshrajak0285.github.io/rupesh_portfolio/';
  /// Source of this site.
  static const String repoUrl = 'https://github.com/rupeshrajak0285/rupesh_portfolio';
  /// Short availability line used in the hero badge.
  static const String availability = 'Ready to join · Full-time or contract';
  /// Pre-filled subject for the "Email me" CTAs.
  static const String enquirySubject = 'Flutter project / role enquiry';

  /// Hero headline; the part in [heroAccent] is set in the accent colour.
  static const String heroLead = 'I build Flutter apps for Android, iOS and web, plus .NET backend APIs, ';
  static const String heroAccent = 'end\u00A0to\u00A0end.'; // never split over two lines

  /// Short hero pitch; the longer text is in [about].
  static const String heroPitch =
      'From architecture to store release: native calling, Bluetooth devices, live GPS, payments, Odoo ERP '
      'integration and ASP.NET Web APIs in C#, for FinTech, EdTech, HealthTech and enterprise products.';

  static const List<String> heroFacts = ['4+ years of experience', '20+ apps built', '10+ Odoo ERP apps'];

  static const List<String> coreStack = [
    'Flutter', 'Dart', 'BLoC', 'Provider', 'Riverpod', 'Firebase', 'REST', 'ASP.NET Web API', 'Odoo', 'Kotlin', 'Swift',
  ];

  /// About section, one entry per paragraph.
  static const List<String> about = [
    'I am a software engineer working in Flutter and .NET, with 4+ years of experience and 20+ apps for Android, iOS and web, in FinTech, EdTech, HealthTech and enterprise ERP.',
    'I take an app through its whole life: requirements, architecture, development, testing, store release and the support after it. Much of my work sits where Flutter meets native code, such as calling with Twilio and CallKit, Bluetooth health devices, live maps and text scanning.',
    'I also work on the backend. My first year was ASP.NET Web API development in C#, on the server side of OctaveHI, a FinTech investor portal, with Entity Framework, CQRS and the Repository pattern. After that I moved to its Flutter app.',
    'I have built 10+ apps on Odoo ERP, four of them listed on the Odoo Apps Store. I also publish open-source Dart packages: json_form_engine on pub.dev and odoo_network_kit on GitHub.',
  ];

  /// What sets the work apart: icon, title and the evidence for it.
  static final List<(IconData, String, String)> strengths = [
    (
      Icons.verified_user_outlined,
      'Ownership from start to finish',
      'Requirement analysis, architecture, development, release and support after launch. Chivalry CRM is mine from the first commit to release.',
    ),
    (
      Icons.groups_outlined,
      'Technical leadership',
      'Architecture decisions, code reviews, mentoring junior developers and demos for clients.',
    ),
    (
      Icons.hub_outlined,
      'Odoo ERP depth',
      '10+ Odoo-integrated apps, four of them on the Odoo Apps Store, plus companion addons written in Python.',
    ),
    (
      Icons.memory_rounded,
      'Native and release engineering',
      'Kotlin and Swift for calling and Bluetooth, Shorebird updates, flavors, signing and release-only crash debugging.',
    ),
  ];

  /// The six areas shown right under the hero.
  static final List<(IconData, String, String, String)> capabilities = [
    (Icons.phone_iphone_rounded, 'Cross-platform', 'Flutter and Dart', 'Android, iOS, tablet and web from one codebase'),
    (Icons.hub_outlined, 'ERP', 'Odoo 14 to 20', 'CRM, fleet, healthcare and field-sales apps on live Odoo data'),
    (Icons.memory_rounded, 'Native', 'Kotlin and Swift', 'Calling, Bluetooth devices, camera and payments'),
    (Icons.map_outlined, 'Location', 'Maps and GPS', 'Live tracking, geofences, routes and navigation'),
    (Icons.cloud_outlined, 'Backend', 'ASP.NET and Firebase', 'C# Web APIs, SQL, Auth, Firestore, push and WebSocket'),
    (Icons.rocket_launch_outlined, 'Release', 'Play Store and App Store', 'Signing, flavors, reviews and Shorebird updates'),
  ];

  static const List<Stat> stats = [
    Stat(value: 4, suffix: '+', label: 'Years of experience'),
    Stat(value: 20, suffix: '+', label: 'Apps built'),
    Stat(value: 10, suffix: '+', label: 'Odoo ERP apps'),
    Stat(value: 4, suffix: '', label: 'Odoo Store apps'),
    Stat(value: 2, suffix: '', label: 'Open-source packages'),
  ];

  static final List<SocialLink> socials = [
    SocialLink(label: 'LinkedIn', url: linkedin, icon: FontAwesomeIcons.linkedinIn.data),
    SocialLink(label: 'GitHub', url: github, icon: FontAwesomeIcons.github.data),
    SocialLink(label: 'pub.dev', url: pubDev, icon: FontAwesomeIcons.dartLang.data),
    SocialLink(label: 'Email', url: 'mailto:$email', icon: FontAwesomeIcons.envelope.data),
    SocialLink(label: 'Call', url: 'tel:$phoneRaw', icon: FontAwesomeIcons.phone.data),
  ];

  static final List<SkillGroup> skillGroups = [
    SkillGroup(
      title: 'Languages & Frameworks',
      icon: FontAwesomeIcons.code.data,
      color: AppColors.primary,
      skills: ['Dart', 'Flutter', 'Flutter Web', 'Android', 'iOS', 'C#', 'Python (Odoo addons)'],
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
      title: '.NET Backend & Database',
      icon: Icons.dns_outlined,
      color: AppColors.primary,
      skills: [
        'ASP.NET Web API',
        'ASP.NET Core',
        'Entity Framework',
        'EF Core Migrations',
        'LINQ',
        'CQRS',
        'MediatR',
        'AutoMapper',
        'Dependency Injection',
        'Swagger',
        'SQL Server',
        'SQL Queries',
      ],
    ),
    SkillGroup(
      title: 'APIs & Data',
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
        'CI/CD (GitHub Actions, Codemagic)',
        'Odoo Apps Store Publishing',
        'pub.dev Publishing',
      ],
    ),
  ];

  static const List<Experience> experiences = [
    Experience(
      role: 'Flutter Developer',
      company: 'Pragmatic Techsoft Pvt. Ltd. (Pragtech)',
      logo: 'assets/images/pragtech.png',
      companyUrl: 'https://www.pragtech.co.in',
      tagline: 'Odoo ERP services and custom software, Pune',
      period: 'Jun 2026 – Present',
      location: 'Pune, India',
      isCurrent: true,
      products: ['Chivalry CRM', 'Healthcare Management', 'Beauty Clinic', 'Fleet Management', 'LeadTracker Pro', 'Apartment Maintenance', 'Fitness Tracker', 'Delivery Driver App', 'ACGS Webshop'],
      tech: ['Flutter', 'Odoo 18 / 19 / 20', 'Provider', 'BLoC', 'Dio', 'Twilio Voice', 'CallKit', 'PushKit', 'FCM', 'JSON-RPC', 'Python'],
      highlights: [
        'Lead end-to-end development of 10+ enterprise Flutter apps (Android, iOS) integrated with Odoo ERP for CRM, Helpdesk, Fleet, Attendance, Driver and Task Management, from requirement analysis and architecture through store release.',
        'Sole owner of Chivalry CRM, an Odoo 18 sales CRM (lead pipeline, quotations, chatter, WhatsApp) with native in-app VoIP: Twilio Voice SDK over Platform Channels, CallKit on iOS, full-screen call UI on Android and push-driven incoming calls via FCM and APNs / PushKit, now being packaged as the twilio_voice_kit plugin.',
        'Building the Pragtech Healthcare Management app on Odoo 19/20: one codebase with role-based experiences for patients, doctors, receptionists, nurses, lab technicians and pharmacy staff across appointments, admissions, surgeries, diagnostics, prescriptions, deliveries and invoicing, with companion Odoo addons in Python for FCM push.',
        'Released four apps on the Odoo Apps Store (Apartment Maintenance and Fitness Tracker for Odoo 19, Fleet Management and Healthcare for Odoo 20) and delivered LeadTracker Pro (AI-assisted lead assignment), a delivery driver app and the ACGS Webshop app with Apple Pay, Google Pay and card payments.',
        'Architected maintainable codebases with MVVM, Clean Architecture, Provider / BLoC and Dio: reusable Odoo API services, repository layer, centralised error handling, offline caching, unit tests on fake repositories and white-label branding pulled from Odoo at build time.',
        'Implemented RBAC for 5+ roles with secure token auth and session management, multi-channel messaging (WhatsApp, Facebook, Instagram, SMS, in-app chat) and Google Maps / GPS live tracking with route visualisation.',
        'Manage releases: keystore signing, ProGuard / R8, App Store Connect and store submissions. Diagnosed a release-only native crash (R8 stripping Twilio JNI symbols) via logcat / tombstone analysis and fixed it with keep rules.',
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
      role: 'Software Engineer (ASP.NET Web API & Flutter)',
      company: 'LOGIMONK Technologies',
      logo: 'assets/images/logimonk.png',
      tagline: 'Software services for FinTech, EdTech and enterprise clients',
      period: 'Nov 2022 – Aug 2025',
      location: 'India',
      products: ['OctaveHI', 'Aspirant League', 'PIMS HQ'],
      tech: ['ASP.NET Web API', 'C#', 'Entity Framework', 'SQL', 'Flutter', 'Flutter Web', 'Firebase', 'MVVM', 'REST', 'WebSocket', 'Play Store', 'App Store'],
      highlights: [
        'Worked for 1 year on the ASP.NET Web API backend of OctaveHI, an investor portal (FinTech), before moving to Flutter.',
        'Developed Web APIs in C# for its investor and advisor sides with the CQRS and Repository patterns, Entity Framework for data access, and SQL and LINQ queries on the database side.',
        'Developed and maintained production apps across Android, iOS and Web, including OctaveHI (FinTech), Aspirant League (EdTech) and PIMS HQ (Enterprise).',
        'Delivered features end to end: UI, state management, REST API and WebSocket integration, Firebase (Auth, Firestore, FCM, Realtime DB), testing and store deployment.',
        'Applied MVVM, SOLID and clean code to build scalable architectures, reusable widget libraries and centralised Dio API services with interceptors and token auth.',
        'Improved performance via efficient rendering, lazy loading and DevTools profiling (60 fps), managed Android / iOS release pipelines, conducted code reviews and mentored junior developers.',
      ],
    ),
  ];

  /// Projects in the large interactive panel, in order.
  static const List<String> showcase = [
    'Chivalry CRM',
    'Fleet Management Mobile App',
    'Pragtech Healthcare Management',
    'Vizzhy Health & Wellness',
    'Aspirant League',
    'OctaveHI · Investor Portal',
  ];

  static const List<Project> projects = [
    Project(
      title: 'Chivalry CRM',
      role: 'Sole Flutter developer',
      responsibilities: [
        'Designed the architecture (Provider MVVM, one Dio + XML-RPC Odoo service) and built every screen',
        'Wrote the native calling layer: Kotlin and Swift around the Twilio Voice SDK, with CallKit and PushKit',
        'Built quotations, sales orders and the 10-tab lead timeline against Odoo 18',
        'Traced a release-only R8 crash through native logs and fixed it with keep rules',
        'Own signing, builds and releases',
      ],
      metrics: [('10', 'timeline tabs per lead'), ('~3k', 'lines of native call code'), ('45 min', 'token refresh cycle')],
      flagship: true,
      category: 'Sales CRM · Odoo 18 · VoIP',
      tagline: 'Odoo sales CRM for a real-estate agency, with every customer channel and native VoIP in one app.',
      description:
          'Sales agents at Chivalry (Australia) were switching between Odoo, WhatsApp, Meta inboxes, SMS and a desk phone to work one lead. This app, which I own single-handedly from architecture to release, brings all of it into one Flutter client on Odoo 18. Agents log in with Odoo session auth and a per-user API key, toggle their availability (synced with the web dialer), work a stage-filtered opportunity pipeline with search, lost filter and priority, and open a lead into a 10-tab timeline: all channels, AI lead summary, Gmail thread with inline reply, Facebook and Instagram ads and DMs, WhatsApp, SMS and VoIP logs, plus chatter and customer linking. Quotations and sales orders are created and edited through Odoo\'s web_save with product search, UoM, taxes, pricelists and payment terms, then confirmed or cancelled. Calling is fully native: Twilio Voice SDK on Android (Kotlin, ~2k lines) and iOS (Swift, ~1.1k lines) exposed through Method and Event channels; incoming calls arrive by FCM into a foreground service with a full-screen CallStyle notification on Android and by PushKit into CallKit on iOS; access tokens refresh every 45 minutes; call logs, recordings with a speed-controlled player and transcripts sync back to Odoo. Provider MVVM, a single Dio + XML-RPC Odoo service with retry and typed exceptions, mocktail unit tests, and ProGuard keep rules that fixed a release-only R8 crash in the Twilio JNI layer.',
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
      accent: Color(0xFF5C4B9C),
      icon: 'assets/images/screens/chivalry/icon.png',
      screenshots: [
        'assets/images/screens/chivalry/c3.jpg',
        'assets/images/screens/chivalry/c4.jpg',
        'assets/images/screens/chivalry/c2.jpg',
        'assets/images/screens/chivalry/c1.jpg',
        'assets/images/screens/chivalry/c5.jpg',
        'assets/images/screens/chivalry/c6.jpg',
      ],
      featured: true,
      problem:
          'Sales agents at Chivalry (Australia) were switching between Odoo, WhatsApp, Meta inboxes, SMS and a desk phone to work a single lead.',
      solution:
          'One Flutter client on Odoo 18: a stage-filtered pipeline, a 10-tab lead timeline (Gmail, Facebook / Instagram, WhatsApp, SMS, VoIP, AI summary), quotations through web_save, and fully native Twilio calling with CallKit / PushKit on iOS and FCM-driven full-screen incoming calls on Android.',
      impact:
          'Every channel and the phone in one app, owned single-handedly from architecture to release. Call logs, recordings and transcripts sync back to Odoo, and a release-only R8 crash in the Twilio JNI layer was fixed with ProGuard keep rules.',
    ),
    Project(
      title: 'Vizzhy Health & Wellness',
      role: 'Flutter developer, app owner',
      responsibilities: [
        'Owned the app end to end: UI, REST integration, testing and releases to both stores',
        'Integrated Bluetooth glucose, blood-pressure and weight devices',
        'Bridged real-time readings through Method Channels into the Azure SDK',
        'Set up Dev / Staging / Prod flavors, signing and Shorebird OTA updates',
      ],
      metrics: [('3', 'device types over BLE'), ('3', 'build flavors')],
      category: 'HealthTech · IoT / BLE',
      tagline: 'Metabolic health tracking from connected devices, live on Google Play and the App Store.',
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
      accent: Color(0xFF7A2FD0),
      icon: 'assets/images/screens/vizzhy/icon.png',
      screenshots: [
        'assets/images/screens/vizzhy/s3.png',
        'assets/images/screens/vizzhy/s5.png',
        'assets/images/screens/vizzhy/v1.jpg',
        'assets/images/screens/vizzhy/s6.png',
        'assets/images/screens/vizzhy/v2.jpg',
        'assets/images/screens/vizzhy/v3.jpg',
      ],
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
      role: 'ASP.NET Web API and Flutter developer',
      responsibilities: [
        'Developed the ASP.NET Web APIs for both the investor side and the advisor side of the web application',
        'Structured the C# backend with CQRS, MediatR and the Repository pattern',
        'Handled data access with Entity Framework, LINQ and SQL Server queries',
        'Built investor and advisor features from UI to API integration',
        'Worked on live portfolio charts and analytics screens',
        'Integrated token-based auth, Dio interceptors and FCM alerts',
        'Took part in Play Store and App Store releases',
      ],
      metrics: [('2', 'user roles'), ('2', 'stores')],
      category: 'FinTech',
      tagline: 'Investor and advisor portals with live portfolio analytics, on both stores.',
      description:
          'Investment platform where two roles see the same money from different sides: investors track their portfolio, advisors manage the investors they serve. I first worked on the web application backend, building ASP.NET Web APIs for the investor and advisor sides, and then on the Flutter app. Secure token-based authentication, real-time portfolio charts and analytics, and FCM alerts for portfolio events, built at LOGIMONK with MVVM, centralised Dio API services with interceptors and token refresh, and released to Google Play and the App Store.',
      features: [
        'Investor & advisor roles',
        'ASP.NET Web APIs for the investor and advisor sides',
        'Real-time portfolio charts & analytics',
        'Token-based auth with Dio interceptors',
        'FCM alerts for portfolio events',
      ],
      tech: ['ASP.NET Web API', 'C#', 'Entity Framework', 'SQL Server', 'ASP.NET Core', 'LINQ', 'CQRS', 'MediatR', 'Repository Pattern', 'AutoMapper', 'Dependency Injection', 'EF Core Migrations', 'Swagger', 'Flutter', 'MVVM', 'Dio', 'REST', 'FCM', 'Charts'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: Color(0xFF1F5FB0),
      icon: 'assets/images/screens/octavehi/icon.png',
      screenshots: ['assets/images/screens/octavehi/s1.png', 'assets/images/screens/octavehi/s2.png', 'assets/images/screens/octavehi/s3.png', 'assets/images/screens/octavehi/s4.png', 'assets/images/screens/octavehi/s5.png', 'assets/images/screens/octavehi/s6.png'],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.octavehi.app',
      appStoreUrl: 'https://apps.apple.com/in/app/octavehi/id1592076532',
      featured: true,
    ),
    Project(
      title: 'Employee Management API',
      role: 'Sole developer',
      responsibilities: [
        'Split the solution into API, Application, Core and Infrastructure projects',
        'Wrote separate commands and queries with MediatR',
        'Built the repositories, entity configuration and EF Core migrations',
      ],
      metrics: [('5', 'endpoints'), ('4', 'projects in the solution')],
      category: 'Backend · ASP.NET Core',
      tagline: 'Sample Web API for employees and departments, built with CQRS on .NET 8.',
      description:
          'A sample ASP.NET Core Web API that keeps commands and queries apart. Controllers call orchestrators, MediatR sends each command or query to its own handler, and repositories read and write SQL Server through Entity Framework Core. AutoMapper maps between models, commands and entities, and Swagger documents the endpoints. The code is public on GitHub.',
      features: [
        'Add employees with address and salary',
        'Employee list, details and a paged list with name filter',
        'Add departments',
        'EF Core migrations for SQL Server',
      ],
      tech: ['ASP.NET Core', '.NET 8', 'C#', 'CQRS', 'MediatR', 'EF Core', 'SQL Server', 'AutoMapper', 'Swagger'],
      platforms: [ProjectPlatform.api],
      accent: Color(0xFF512BD4),
      image: 'assets/images/employee_api.jpg',
      screenshotNote: 'Code and endpoints from the public repository.',
      githubUrl: '$github/ASP.NetCQRSProject',
    ),
    Project(
      title: 'Delivery Driver App',
      role: 'Flutter developer, team of three',
      responsibilities: [
        'Reworked the delivery flow into guided steps, including cash-on-delivery',
        'Built in-app turn-by-turn navigation with OSRM as the fallback router',
        'Added server-side search, pagination and the availability switch',
        'Built the reject / report-issue sheets and signature page, and fixed permission handling',
        'Wrote the technical documentation',
      ],
      metrics: [('Odoo 18', 'backend'), ('2', 'routing engines')],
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
      accent: Color(0xFF7A4B66),
      icon: 'assets/images/screens/delivery/icon.png',
      screenshots: [
        'assets/images/screens/delivery/s2.png',
        'assets/images/screens/delivery/s7.png',
        'assets/images/screens/delivery/s6.png',
        'assets/images/screens/delivery/s5.png',
      ],
      featured: true,
    ),
    Project(
      title: 'Fastpeer AI',
      role: 'Flutter developer',
      responsibilities: [
        'Built the voice conversation flow: speech in, AI reply, spoken answer',
        'Integrated the OpenAI, text-to-speech and D-ID avatar services',
        'Kept the UI responsive while avatar video renders, using streaming and caching',
        'Shipped to Google Play and the App Store',
      ],
      metrics: [('3', 'AI services per turn'), ('2', 'stores')],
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
      accent: Color(0xFFE9701A),
      icon: 'assets/images/screens/fastpeer_ai/icon.png',
      screenshots: [
        'assets/images/screens/fastpeer_ai/a1.jpg',
        'assets/images/screens/fastpeer_ai/a2.jpg',
        'assets/images/screens/fastpeer_ai/s4.png',
        'assets/images/screens/fastpeer_ai/s5.png',
        'assets/images/screens/fastpeer_ai/a3.jpg',
        'assets/images/screens/fastpeer_ai/s1.png',
      ],
      screenshotNote: 'The App Store now lists this app as PeerOne AI.',
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.fastpeer.ai',
      appStoreUrl: 'https://apps.apple.com/gb/app/fastpeer-ai/id6742652329',
    ),
    Project(
      title: 'Fastpeer Business AI',
      role: 'Flutter developer',
      responsibilities: [
        'Adapted the shared Fastpeer core for business assistant flows',
        'Kept features in step between the two products',
        'Handled parallel Play Store and App Store releases',
      ],
      metrics: [('1', 'shared core'), ('4', 'store listings with Fastpeer AI')],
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
      accent: Color(0xFFD9682A),
      icon: 'assets/images/screens/fastpeer_business/icon.png',
      screenshots: [
        'assets/images/screens/fastpeer_business/s6.png',
        'assets/images/screens/fastpeer_business/b1.jpg',
        'assets/images/screens/fastpeer_business/s3.png',
        'assets/images/screens/fastpeer_business/b2.jpg',
        'assets/images/screens/fastpeer_business/s4.png',
        'assets/images/screens/fastpeer_business/s1.png',
      ],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.fastpeerbusiness',
      appStoreUrl: 'https://apps.apple.com/in/app/fastpeer-business/id6742652520',
    ),
    Project(
      title: 'Aspirant League',
      role: 'Lead Flutter developer',
      responsibilities: [
        'Built and maintained the app across Android, iOS and tablets',
        'Built the learning games with Flame and live multiplayer over WebSocket',
        'Built assessments, creative writing, skill builder, practice papers and mock-test checkout',
        'Added the voice revision tutor and the teacher module',
        'Ran releases on both stores, plus Shorebird patches between them',
      ],
      metrics: [('4', 'learning games'), ('35', 'test files'), ('2', 'stores')],
      category: 'EdTech',
      tagline: '11+ exam prep for children: games, papers, assessments and a voice revision tutor.',
      description:
          'Learning app for children preparing for 11+ school entrance exams, live on Google Play and the App Store. Practice comes in several forms: maths, vocabulary, times-table and puzzle games with levels and leaderboards, some of them live multiplayer over WebSocket; timed assessments and creative writing; a skill builder that renders LaTeX maths; practice papers in a built-in PDF viewer; mock-test booking and checkout; a book club; flash cards; and a revision tutor that speaks and listens. Teachers get their own module for attendance and registration. Tablet layouts, deep links and Shorebird over-the-air updates round it off.',
      features: [
        'Four learning games with levels, leaderboards & WebSocket multiplayer',
        'Timed assessments, creative writing & skill builder with LaTeX maths',
        'Practice papers with PDF viewer; mock-test booking & checkout',
        'Voice revision tutor, flash cards & book club',
        'Teacher module: attendance & registration',
        'Tablet layouts, deep links & Shorebird OTA',
      ],
      tech: ['Flutter', 'Flame', 'WebSocket', 'Firebase Auth', 'FCM', 'LaTeX', 'TTS / Speech', 'Shorebird'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: Color(0xFF3B6FD8),
      icon: 'assets/images/screens/aspirant_league/icon.png',
      screenshots: [
        'assets/images/screens/aspirant_league/n1.jpg',
        'assets/images/screens/aspirant_league/n2.jpg',
        'assets/images/screens/aspirant_league/n3.jpg',
        'assets/images/screens/aspirant_league/n4.jpg',
        'assets/images/screens/aspirant_league/n5.jpg',
        'assets/images/screens/aspirant_league/n6.jpg',
      ],
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.aspirantleague.app',
      appStoreUrl: 'https://apps.apple.com/in/app/aspirant-league/id6838343091',
    ),
    Project(
      title: 'PIMS HQ',
      role: 'Flutter Web developer',
      responsibilities: [
        'Built responsive dashboards and invoicing modules in Flutter Web',
        'Rendered layouts from API responses instead of hard-coded screens',
        'Kept data, domain and presentation layers separate',
      ],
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
      accent: Color(0xFF47617A),
      image: 'assets/images/pims_project.jpg',
      webUrl: 'https://www.pimshq.com/',
    ),
    Project(
      title: 'Apartment Maintenance Mobile App',
      role: 'Sole Flutter developer',
      responsibilities: [
        'Built the owner, technician and admin experiences in one codebase',
        'Synced the technician work timer with Odoo web',
        'Built property and address approvals, reschedules and FCM notifications',
        'Set up four build flavors and added Odoo 20 support',
      ],
      metrics: [('3', 'roles'), ('13', 'ticket stages'), ('4', 'build flavors')],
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
      accent: Color(0xFF6B4058),
      icon: 'assets/images/screens/apartment/icon.png',
      screenshots: [
        'assets/images/screens/apartment/s1.jpg',
        'assets/images/screens/apartment/s2.jpg',
        'assets/images/screens/apartment/s3.jpg',
        'assets/images/screens/apartment/s4.jpg',
        'assets/images/screens/apartment/s5.jpg',
      ],
      odooUrl: 'https://apps.odoo.com/apps/modules/19.0/apartment_maintenance_mobile_app',
      videoUrl: 'https://youtu.be/e6cndLYYNoY',
      videoTitle: 'Apartment Maintenance Ticket Management in Odoo 19 | Full demo',
      featured: true,
    ),
    Project(
      title: 'LeadTracker Pro',
      role: 'Sole Flutter developer',
      responsibilities: [
        'Designed the Clean Architecture base and built both role experiences',
        'Built lead assignment scoring with road ETA from Google Directions',
        'Built background tracking with offline buffering and the live team map',
        'Worked across the app and its companion Odoo addon',
      ],
      metrics: [('27', 'Flutter test files'), ('41', 'Odoo tests'), ('~40', 'RPC methods')],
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
      accent: Color(0xFF4C8FBF),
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
      role: 'Lead Flutter developer',
      responsibilities: [
        'Built the admin and driver apps in one codebase, from login to live map',
        'Wrote the adaptive foreground GPS service with backoff and route batching',
        'Built shifts, breaks, task dispatch and the 50 m arrival check',
        'Added offline cache, three languages and dark mode',
      ],
      metrics: [('101', 'test files'), ('50 m', 'arrival check'), ('3', 'languages')],
      flagship: true,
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
      accent: Color(0xFFE0A030),
      icon: 'assets/images/screens/fleet/icon.png',
      screenshots: [
        'assets/images/screens/fleet/f1.jpg',
        'assets/images/screens/fleet/f2.jpg',
        'assets/images/screens/fleet/f3.jpg',
        'assets/images/screens/fleet/f4.jpg',
        'assets/images/screens/fleet/f5.jpg',
        'assets/images/screens/fleet/f6.jpg',
        'assets/images/screens/fleet/s1.png',
        'assets/images/screens/fleet/s6.png',
      ],
      screenshotNote: 'Admin and driver screens in light and dark theme, with demo data.',
      odooUrl: 'https://apps.odoo.com/apps/modules/20.0/pragmatic_fleet_management_mobile_app',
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
      role: 'Sole developer',
      responsibilities: [
        'Designed the product, the data model and the Firebase backend',
        'Built geohash radius search on Firestore and Google Maps',
        'Built the rent manager with Razorpay, in-app chat and visit check-in',
        'Built the admin console, which also runs on Flutter Web',
      ],
      metrics: [('3', 'user roles'), ('1–10 km', 'radius search')],
      category: 'PropTech · Firebase',
      tagline: 'Map-first room and rental finder with an admin moderation console.',
      description:
          'Three-sided rental marketplace on Firebase: seekers search approved listings within a 1 to 10 km radius using geohash queries on Firestore and contact owners by call or WhatsApp; owners list properties with photo upload to Storage and GPS capture; admins approve listings and block users from a dashboard that also runs on Flutter Web. Once a tenant moves in, a rent manager tracks tenancies and monthly payments through Razorpay. In-app chat, reviews, likes, geofenced visit check-in, user reports and paid listing plans complete the marketplace. Google Sign-In, GoRouter navigation, BLoC state and GetIt / Injectable dependency injection.',
      features: [
        'Seeker, owner & admin roles',
        'Geohash radius search (1–10 km) on Firestore',
        'Listings with photo upload & GPS capture',
        'Rent manager: tenancies & monthly payments (Razorpay)',
        'In-app chat, reviews & geofenced visit check-in',
        'Admin approvals, user blocking & reports (Flutter Web too)',
        'GoRouter, BLoC, GetIt / Injectable DI',
      ],
      tech: ['Flutter', 'Firebase', 'Google Maps', 'BLoC', 'GoRouter', 'Razorpay'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios, ProjectPlatform.web],
      accent: Color(0xFF2C4A7C),
      icon: 'assets/images/screens/room_radar/icon.png',
      screenshots: [
        'assets/images/screens/room_radar/s1.jpg',
        'assets/images/screens/room_radar/s3.jpg',
        'assets/images/screens/room_radar/s4.jpg',
        'assets/images/screens/room_radar/s2.jpg',
      ],
    ),
    Project(
      title: 'Fitness Tracker Mobile App',
      role: 'Flutter developer, team project',
      responsibilities: [
        'Contributed the mobile app source alongside the Odoo module team',
        'Built the member dashboard, coach comments and tap-to-call for trainers',
        'Added weight-unit conversion and date filters',
        'Fixed Odoo 20 compatibility and wrote demo seed scripts',
      ],
      metrics: [('16', 'workout types'), ('17', 'test files')],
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
      accent: Color(0xFF6FB52C),
      icon: 'assets/images/screens/fitness/icon.png',
      screenshots: [
        'assets/images/screens/fitness/s1.jpg',
        'assets/images/screens/fitness/s2.jpg',
        'assets/images/screens/fitness/s3.jpg',
        'assets/images/screens/fitness/s4.jpg',
        'assets/images/screens/fitness/s5.jpg',
        'assets/images/screens/fitness/s6.jpg',
      ],
      odooUrl: 'https://apps.odoo.com/apps/modules/19.0/pragmatic_fitness_mobile_app',
      videoUrl: 'https://youtu.be/2aM7HNb9rZ0',
      videoTitle: 'Odoo Fitness Tracker Mobile App Demo | Workout Plans, Diet & Client Progress',
      featured: true,
    ),
    Project(
      title: 'Spa & Salon All-in-One',
      role: 'Flutter developer, Odoo 20 upgrade',
      responsibilities: [
        'Took over an existing app and moved it to Odoo 20',
        'Updated the data layer across 14 files for the new Odoo version',
        'Wrote seed scripts that fill a demo database for testing and client demos',
      ],
      category: 'Lifestyle · Odoo 20',
      tagline: 'Spa and salon operations app, migrated to Odoo 20.',
      description:
          'Pragtech mobile app for spa and salon businesses running on Odoo. The app was first built by a colleague; I took it over for the Odoo 20 upgrade, updating the data layer across 14 files and writing seed scripts that fill a demo database so the team can test and present it with realistic data.',
      features: [
        'Service catalogue with prices and durations; several services per booking',
        'Specialist choice per service, limited to staff who offer it',
        'Free time slots worked out from staff hours, service length and existing bookings',
        'My Bookings by status, from booked to paid, with cancellation',
        'Booking reminders and push notifications',
        'Odoo 20 compatibility and seed scripts for a demo database',
      ],
      tech: ['Flutter', 'Odoo', 'JSON-RPC'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: Color(0xFF96481A),
      icon: 'assets/images/screens/spa_salon/icon.png',
      screenshots: [
        'assets/images/screens/spa_salon/s1.jpg',
        'assets/images/screens/spa_salon/s2.jpg',
        'assets/images/screens/spa_salon/s3.jpg',
        'assets/images/screens/spa_salon/s4.jpg',
        'assets/images/screens/spa_salon/s5.jpg',
        'assets/images/screens/spa_salon/s6.jpg',
      ],
    ),
    Project(
      title: 'Pragtech Healthcare Management',
      role: 'Lead Flutter developer',
      responsibilities: [
        'Designed the feature-based MVVM architecture and the role-based shells',
        'Built the patient, doctor, reception, nursing, lab and pharmacy flows',
        'Wrote the two companion Odoo addons in Python: diagnostics and prescription invoicing, and FCM push',
        'Built white-label branding and Arabic right-to-left support',
        'Wrote unit tests on fake repositories and role tests against a live server',
      ],
      metrics: [('6', 'roles, one codebase'), ('~70', 'screens'), ('59', 'unit-test files')],
      flagship: true,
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
      accent: Color(0xFF3F9A4C),
      icon: 'assets/images/screens/healthcare/icon.png',
      screenshots: [
        'assets/images/screens/healthcare/h1.jpg',
        'assets/images/screens/healthcare/h2.jpg',
        'assets/images/screens/healthcare/h3.jpg',
        'assets/images/screens/healthcare/h4.jpg',
        'assets/images/screens/healthcare/h5.jpg',
        'assets/images/screens/healthcare/h6.jpg',
        'assets/images/screens/healthcare/h7.jpg',
        'assets/images/screens/healthcare/h8.jpg',
        'assets/images/screens/healthcare/h9.jpg',
      ],
      screenshotNote: 'Patient, doctor, reception, lab and pharmacy screens from the Odoo Apps Store listing, with demo data.',
      odooUrl: 'https://apps.odoo.com/apps/modules/20.0/healthcare_modules_mobile_app',
      videoUrl: 'https://youtu.be/5DOioYTEueI',
      featured: true,
      problem:
          'Hospitals running Pragtech\'s Odoo medical suite had the back office in Odoo, but patients and ward staff still worked on paper and phone.',
      solution:
          'One white-label codebase with six role-based experiences (patient, doctor, receptionist, nurse, lab technician, pharmacy) across appointments, admissions, surgeries, diagnostics, prescriptions, pharmacy billing and invoicing, plus two companion Python addons for role-targeted FCM push and a 24-hour reminder cron.',
      impact:
          '14 features, ~70 screens, 333 Dart files, 16 repositories and 59 unit-test files on fake repositories; en / es / ar with RTL, and branding (colours, logo, name, splash) pulled from Odoo at launch and at build time.',
    ),
    Project(
      title: 'Beauty Clinic',
      role: 'Flutter developer',
      responsibilities: [
        'Built the mobile app for all five clinic roles',
        'Built booking from doctor slots and the full visit lifecycle',
        'Built the prescription, invoice and payment flow with Odoo 20',
        'Wrote unit tests, role-flow integration tests and Python seed scripts',
      ],
      metrics: [('5', 'roles'), ('140', 'Dart files'), ('21', 'test files')],
      category: 'Clinic · Odoo 20',
      tagline: 'One clinic app for patients, doctors, reception, pharmacy and admin.',
      description:
          'A beauty clinic runs on hand-offs: a booking becomes a check-in, then a treatment, a prescription, an invoice and a payment. This app puts each step in front of the right person on Odoo 20. Patients sign up, book from real doctor slots and follow visits, prescriptions and invoices. Doctors work through the day from confirm to in-chair to complete. Reception registers walk-ins and checks people in. The pharmacist turns prescriptions into invoices, and the admin sees the whole clinic on one dashboard. Feature-based MVVM with Provider over a Dio XML-RPC client, clinic branding read from Odoo, and language and appearance settings.',
      features: [
        '5 roles: patient, doctor, receptionist, pharmacist, admin',
        'Booking from live doctor slots; walk-in registration',
        'Visit lifecycle: confirm, check in, in chair, complete',
        'Prescription → pharmacist invoice → payment',
        'Patient sign-up that rolls back cleanly on failure',
        'Clinic branding from Odoo, language & appearance options',
      ],
      tech: ['Flutter', 'Odoo 20', 'Provider', 'MVVM', 'Dio', 'XML-RPC', 'Python'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: Color(0xFF3B7FC4),
      icon: 'assets/images/screens/beauty_clinic/icon.png',
      screenshots: [
        'assets/images/screens/beauty_clinic/s1.jpg',
        'assets/images/screens/beauty_clinic/s2.jpg',
        'assets/images/screens/beauty_clinic/s6.jpg',
        'assets/images/screens/beauty_clinic/s3.jpg',
        'assets/images/screens/beauty_clinic/s4.jpg',
        'assets/images/screens/beauty_clinic/s5.jpg',
        'assets/images/screens/beauty_clinic/s7.jpg',
      ],
      featured: true,
    ),
    Project(
      title: 'ACGS Webshop',
      role: 'Flutter developer',
      metrics: [('3', 'ways to pay'), ('2', 'stores')],
      responsibilities: [
        'Built the shopping flow from catalogue to checkout on Odoo',
        'Integrated Apple Pay, Google Pay and card payments',
        'Added push messaging and the force-update check',
      ],
      category: 'E-commerce · Odoo',
      tagline: 'Shopping app for an animal-care store in the Philippines, live on Google Play and the App Store.',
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
      playStoreUrl: 'https://play.google.com/store/apps/details?id=com.acgswebshop.appv17',
      appStoreUrl: 'https://apps.apple.com/ph/app/acgs-inc/id6751483538',
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: Color(0xFFE57A1F),
      icon: 'assets/images/screens/acgs/icon.png',
      screenshots: [
        'assets/images/screens/acgs/s1.jpg',
        'assets/images/screens/acgs/s2.jpg',
        'assets/images/screens/acgs/s3.jpg',
        'assets/images/screens/acgs/s4.jpg',
        'assets/images/screens/acgs/s5.jpg',
      ],
      screenshotNote: 'Screens from the store listing.',
    ),
    Project(
      title: 'ShopEase',
      role: 'Sole developer',
      responsibilities: [
        'Designed the architecture and built the app from scratch',
        'Handled the hard cases: stale search replies, offline use and error states',
        'Wrote the automated tests',
      ],
      metrics: [('15', 'automated tests')],
      category: 'E-commerce · Public code',
      tagline: 'Product catalogue with search, offline cache and wishlist, with public source code.',
      description:
          'A small app built to production standards. Products load from the public DummyJSON API with infinite scroll and skeleton placeholders; search is debounced and ignores stale responses, so a slow reply never overwrites a newer one. The last results are cached, so the app still opens offline with a clear banner and a retry. Product pages show gallery, stock, shipping, returns and reviews. BLoC for state, Dio for networking and 15 automated tests. The source is public.',
      features: [
        'Debounced search that ignores stale responses',
        'Infinite scroll with skeleton loading',
        'Offline cache with banner & retry',
        'Wishlist, product detail & reviews',
        '15 automated tests',
      ],
      tech: ['Flutter', 'BLoC', 'Dio', 'REST', 'Offline cache'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios, ProjectPlatform.web],
      accent: Color(0xFF5148D8),
      screenshots: [
        'assets/images/screens/shopease/s1.jpg',
        'assets/images/screens/shopease/s2.jpg',
        'assets/images/screens/shopease/s4.jpg',
        'assets/images/screens/shopease/s3.jpg',
        'assets/images/screens/shopease/s5.jpg',
        'assets/images/screens/shopease/s6.jpg',
      ],
      githubUrl: '$github/GOUNICREW-Product-Listing-App',
    ),
    Project(
      title: 'twilio_voice_kit',
      role: 'Author',
      responsibilities: [
        'Designed the Dart API and wrote the Kotlin and Swift sides',
        'Solved lock-screen ringing on iOS and full-screen calls on Android',
        'Wrote the keep rules that stop release builds from crashing in the Twilio layer',
      ],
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
      accent: Color(0xFFC0304A),
      screenshots: [
        'assets/images/screens/chivalry/c2.jpg',
        'assets/images/screens/chivalry/c1.jpg',
      ],
      screenshotNote: 'Calling screens in Chivalry CRM, the app this plugin was built for.',
      inProgress: true,
    ),
    Project(
      title: 'json_form_engine',
      role: 'Author & maintainer',
      responsibilities: [
        'Designed the JSON schema and the rendering engine',
        'Built validation, conditional logic, multi-step forms and media pickers',
        'Publish releases and maintain the package on pub.dev',
      ],
      metrics: [('50+', 'field types'), ('150', 'pub points'), ('6', 'platforms')],
      category: 'Open Source · pub.dev',
      tagline: 'JSON-driven dynamic form builder for Flutter: 150 pub points, 6 platforms.',
      description:
          'Open-source (MIT) package that renders validated, conditional, multi-step forms from a JSON schema instead of hand-built widgets: 50+ field types, validation rules, conditional logic, wizard steps, theming and localisation, plus built-in image, camera and file pickers. Scores 150 pub points, supports all 6 Flutter platforms and is adopted across internal Pragtech projects. Published and maintained on pub.dev.',
      features: [
        '50+ field types with validation',
        'Conditional logic & multi-step wizards',
        'Image, camera & file pickers',
        'Theming & localisation, 6 platforms',
      ],
      tech: ['Dart', 'Flutter', 'pub.dev'],
      platforms: [ProjectPlatform.package],
      accent: Color(0xFF5560A8),
      screenshots: [
        'assets/images/screens/json_form_engine/s1.jpg',
        'assets/images/screens/json_form_engine/s2.jpg',
        'assets/images/screens/json_form_engine/s3.jpg',
        'assets/images/screens/json_form_engine/s4.jpg',
        'assets/images/screens/json_form_engine/s5.jpg',
      ],
      screenshotNote: 'The example app: every field on these screens comes from JSON.',
      pubDevUrl: pubDev,
      githubUrl: '$github/json_form_engine',
    ),
    Project(
      title: 'odoo_network_kit',
      role: 'Author & maintainer',
      responsibilities: [
        'Extracted the shared Odoo client from several apps into one library',
        'Designed the typed ORM helpers, retry and session handling',
        'Added password and API-key login, typed exceptions and attachment helpers',
      ],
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
      accent: Color(0xFF77486C),
      screenshots: [
        'assets/images/screens/odoo_network_kit/s1.jpg',
        'assets/images/screens/odoo_network_kit/s2.jpg',
        'assets/images/screens/odoo_network_kit/s3.jpg',
      ],
      screenshotNote: 'The example app running on demo data.',
      githubUrl: '$github/odoo_network_kit',
    ),
    Project(
      title: 'ScanVault',
      role: 'Sole developer',
      responsibilities: [
        'Built the on-device OCR flow with Google ML Kit',
        'Wrote and unit-tested the card and passbook parsers',
        'Added Luhn checks and masking, so a full card number is never shown',
      ],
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
      accent: Color(0xFF0E7C78),
      screenshots: [
        'assets/images/screens/scanvault/s1.jpg',
        'assets/images/screens/scanvault/s2.jpg',
        'assets/images/screens/scanvault/s3.jpg',
        'assets/images/screens/scanvault/s4.jpg',
      ],
      screenshotNote: 'Demo card and passbook with test numbers.',
      githubUrl: '$github/scanvault',
    ),
    Project(
      title: 'Tours & Travels',
      role: 'Sole developer',
      responsibilities: [
        'Set up the Clean Architecture base',
        'Built the complete authentication flow on BLoC',
        'Added remember-me, password reset and a session check at launch',
      ],
      category: 'Travel · Early stage',
      tagline: 'Travel booking app in early development; the sign-in flow is done.',
      description:
          'A travel app at the foundation stage. The Clean Architecture skeleton and the full authentication flow are in place: login with remember-me, password reset and a session check at launch, all on BLoC. Browsing and booking tours come next.',
      features: ['Login with remember-me', 'Password reset', 'Session check at launch', 'Clean Architecture + BLoC base'],
      tech: ['Flutter', 'BLoC', 'Clean Architecture'],
      platforms: [ProjectPlatform.android, ProjectPlatform.ios],
      accent: Color(0xFF136B85),
      icon: 'assets/images/screens/tours/icon.png',
      screenshots: [
        'assets/images/screens/tours/s1.jpg',
        'assets/images/screens/tours/s2.jpg',
      ],
      inProgress: true,
    ),
  ];

  /// Engagement types shown as chips on the "Hire me" section.
  static const List<String> engagementTypes = [
    'Full-time',
    'Part-time',
    'Contract',
    'Freelance project',
    'Remote, hybrid or on-site',
    'Ready to join',
  ];

  /// The end-to-end strip on the "Hire me" section.
  static const List<(String, String)> process = [
    ('Plan', 'Requirements, scope and architecture'),
    ('Develop', 'UI, state, APIs and native code'),
    ('Test', 'Unit, widget and real-device checks'),
    ('Deploy', 'Play Store, App Store and web'),
    ('Support', 'Fixes, updates and new features'),
  ];

  static const String howIWork =
      'A short architecture note before code, weekly demos on real devices, tests on the critical path and a release '
      'checklist for every store submission. Based in Pune (IST): remote, hybrid or on site, with daily overlap for EU hours and US mornings.';

  /// Everything I take on in Flutter.
  static final List<Service> services = [
    Service(
      title: 'New app development',
      description: 'Android and iOS apps from one Flutter codebase, from a new idea to a finished product.',
      icon: Icons.phone_iphone_rounded,
      bullets: ['MVPs, full products and new features', 'Clean Architecture or MVVM with BLoC, Provider, Riverpod or GetX', 'Role-based apps for several kinds of user'],
    ),
    Service(
      title: 'UI from Figma',
      description: 'Your designs turned into screens that feel right on every device.',
      icon: Icons.palette_outlined,
      bullets: ['Responsive phone and tablet layouts', 'Dark mode, animations and custom widgets', 'Several languages, including right-to-left Arabic'],
    ),
    Service(
      title: 'Flutter Web',
      description: 'Dashboards, admin consoles and websites from the same code as the app.',
      icon: Icons.language_rounded,
      bullets: ['Responsive from phone to wide monitor', 'Admin panels, reports and invoicing screens', 'Hosting on Firebase or GitHub Pages'],
    ),
    Service(
      title: 'API and backend integration',
      description: 'The app connected to your server, with login, live data and safe error handling.',
      icon: Icons.cable_rounded,
      bullets: ['REST, JSON-RPC, XML-RPC and WebSocket', 'Token and session login with secure storage', 'Offline cache, sync queues and retries'],
    ),
    Service(
      title: 'Firebase and notifications',
      description: 'Login, data, push messages and crash reports on Firebase.',
      icon: Icons.notifications_active_outlined,
      bullets: ['Auth, Firestore, Realtime Database and Storage', 'Push notifications with FCM and APNs', 'Crashlytics and analytics'],
    ),
    Service(
      title: 'Odoo ERP mobile apps',
      description: 'Companion apps for Odoo 14 to 20, with roles, offline work and custom addons.',
      icon: Icons.hub_outlined,
      bullets: ['CRM, helpdesk, fleet, healthcare and webshop apps', 'Custom addons and endpoints in Python', 'Odoo Apps Store publishing'],
    ),
    Service(
      title: 'Native Android and iOS code',
      description: 'Device features that need Kotlin or Swift behind the Flutter screens.',
      icon: Icons.memory_rounded,
      bullets: ['Calls with Twilio, CallKit and PushKit', 'Bluetooth and IoT devices', 'Platform channels, custom plugins and packages'],
    ),
    Service(
      title: 'Payments, maps and location',
      description: 'Checkout, live maps and tracking built into the app.',
      icon: Icons.map_outlined,
      bullets: ['Apple Pay, Google Pay, cards and Razorpay', 'Google Maps, routes and turn-by-turn navigation', 'Background GPS, geofences and live tracking'],
    ),
    Service(
      title: 'AI, voice and scanning',
      description: 'Practical AI features inside a mobile app.',
      icon: Icons.auto_awesome_outlined,
      bullets: ['OpenAI chat, summaries and assistants', 'Speech to text, text to speech and talking avatars', 'On-device text scanning with ML Kit'],
    ),
    Service(
      title: 'Testing and performance',
      description: 'Problems found before your users find them.',
      icon: Icons.fact_check_outlined,
      bullets: ['Unit, widget and integration tests', 'Checks on real Android and iOS devices', 'DevTools profiling, memory and crash debugging'],
    ),
    Service(
      title: 'Play Store and App Store release',
      description: 'The full release on both stores, from a signed build to a live listing.',
      icon: Icons.rocket_launch_outlined,
      bullets: ['Signing, flavors, TestFlight and Play Console', 'Store listings, policy forms and rejection fixes', 'CI/CD and Shorebird over-the-air updates'],
    ),
    Service(
      title: 'Upgrades, fixes and support',
      description: 'Help with an app that is already live, including one another developer built.',
      icon: Icons.build_outlined,
      bullets: ['Bug fixes, crashes and slow screens', 'Flutter, SDK and package upgrades', 'Unfinished apps completed, monthly maintenance'],
    ),
  ];

  /// Real client or colleague quotes only; the block is hidden while this is empty.
  static const List<Testimonial> testimonials = [];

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
        detail: '$odoo apps live',
        color: AppColors.pink,
        icon: Icons.storefront_rounded,
        projectFilter: 'Odoo Store',
      ),
      PublishedChannel(
        label: 'pub.dev',
        detail: '150 pub points',
        color: AppColors.accent,
        icon: FontAwesomeIcons.dartLang.data,
        url: pubDev,
      ),
    ];
  }

  static const Education education = Education(
    degree: 'B.E. Electronics & Communication Engineering',
    institution: 'Rajiv Gandhi Proudyogiki Vishwavidyalaya (RGPV), Bhopal',
    year: '2020',
    logo: 'assets/images/rgpv_logo_small.png',
  );
}
