// All portfolio content lives here so the page can be updated without touching layout code.

class Profile {
  static const name = 'Atti Dinesh Kumar';
  static const role = 'Associate Lead Research Engineer';
  static const company = 'a consumer electrical company';
  static const tagline =
      'Flutter engineer building IoT, smart camera and connected-home apps for Android and iOS.';
  static const summary =
      'I have 6+ years of experience shipping production Flutter apps, from native SDK '
      'integration to CI/CD and store release. Today I build the Smart Camera Wi-Fi and IP '
      'camera apps and smart appliance experiences at brand. I work with an AI-driven '
      'development workflow every day, using coding agents and LLMs to ship faster '
      'without lowering quality.';
  static const location = 'Bengaluru, India';
  static const email = 'atti.dineshkumar9@gmail.com';

  static const github = 'https://github.com/dineshkumaratti';
  static const linkedin = 'https://linkedin.com/in/dinesh-kumar-atti';
  static const medium = 'https://medium.com/@dineshkumar.atti1';
  static const resume =
      'https://drive.google.com/file/d/1dcECNToRuWyslXfOpBmxLXg_io_YDIh-/view?usp=sharing';

  static const photo = 'assets/photos/profile.png';
}

class Stat {
  const Stat(this.value, this.label);
  final String value;
  final String label;
}

const stats = [
  Stat('6+', 'Years building with Flutter'),
  Stat('85%', 'Lower device discovery latency'),
  Stat('98%', 'Device configuration success'),
  Stat('50%', 'Shorter release cycles'),
];

class Job {
  const Job({
    required this.role,
    required this.company,
    required this.period,
    required this.points,
    this.note,
  });
  final String role;
  final String company;
  final String period;
  final String? note;
  final List<String> points;
}

const jobs = [
  Job(
    role: 'Associate Lead Research Engineer',
    company: 'a consumer electrical company',
    period: 'Jul 2025 – Present',
    note: 'Joined as Research Engineer, promoted to Associate Lead Research Engineer.',
    points: [
      'Building the Smart Camera IP camera / NVR app from the ground up with Clean Architecture, BLoC and GetIt.',
      'Integrated a native camera SDK on Android and iOS: live view, playback, recording download, two-way talk and PTZ.',
      'Built a reusable Flutter plugin for Smart Camera Wi-Fi cameras and smart refrigerator controls (modes, temperature, fan speed).',
      'Own Azure DevOps CI/CD for flavored Android and iOS builds and store releases.',
    ],
  ),
  Job(
    role: 'Associate IT Consultant (IS2)',
    company: 'ITC Infotech · Client: brand',
    period: 'Dec 2023 – Jul 2025',
    points: [
      'Led Flutter development of Smart Home App: IoT device onboarding and control across brand, brand, brand and Standard.',
      'Rebuilt device discovery on mDNS: 85% lower latency and 98% configuration success.',
      'Built shopping features: loyalty rewards, AMC plans, and rating and review bottom sheets.',
      'Cut CPU load by 25%, added certificate pinning and obfuscation, and halved release time with CI/CD.',
    ],
  ),
  Job(
    role: 'Software Engineer (Flutter)',
    company: 'Techwave Consulting · Client: UGL',
    period: 'Oct 2022 – Dec 2023',
    points: [
      'Built Integra, an asset monitoring app that gives field staff near real-time alarms and device health.',
    ],
  ),
  Job(
    role: 'Flutter Developer',
    company: 'Blueliner Software Services',
    period: 'Mar 2020 – Oct 2022',
    points: [
      'Built Surfboard Central for cable modems and Wi-Fi 6 mesh routers, and Sensor for temperature and humidity monitoring.',
    ],
  ),
];

class Project {
  const Project({
    required this.title,
    required this.kind,
    required this.description,
    required this.tags,
    this.link,
  });
  final String title;
  final String kind;
  final String description;
  final List<String> tags;
  final String? link;
}

const projects = [
  Project(
    title: 'Smart Camera IP Camera & NVR',
    kind: 'brand · Smart security',
    description:
        'Flutter app for IP cameras and NVRs with live streaming, playback, recording search, two-way talk, PTZ and QR onboarding via deep links.',
    tags: ['Flutter', 'Native SDK', 'BLoC', 'Platform Channels'],
  ),
  Project(
    title: 'Smart Camera Wi-Fi Camera',
    kind: 'brand · Flutter plugin',
    description:
        'Reusable Flutter plugin package for Wi-Fi camera setup, live view and controls, shared across brand apps.',
    tags: ['Plugin', 'Kotlin', 'Swift', 'Streaming'],
  ),
  Project(
    title: 'Smart Refrigerator',
    kind: 'brand · Connected appliance',
    description:
        'In-app controls for smart refrigerators: operating modes, temperature and fan speed.',
    tags: ['IoT', 'Flutter', 'Device control'],
  ),
  Project(
    title: 'Smart Home App',
    kind: 'ITC Infotech · Smart home & shopping',
    description:
        'One app to onboard and control brand-group devices, plus loyalty rewards, AMC plans and product reviews.',
    tags: ['mDNS', 'Firebase', 'CI/CD', 'Security'],
  ),
  Project(
    title: 'Integra',
    kind: 'Techwave · Asset monitoring',
    description:
        'Field-staff app for monitoring assets, alarms and faults in near real time on phones and tablets.',
    tags: ['Flutter', 'REST', 'Tablet'],
  ),
  Project(
    title: 'toast_message_bar',
    kind: 'Open source · pub.dev',
    description:
        'Flutter package for styled toast messages with success, failure and exception states.',
    tags: ['Dart', 'Package', 'UI'],
    link: 'https://github.com/dineshkumaratti/toast_message_bar',
  ),
];

class SkillGroup {
  const SkillGroup(this.title, this.items);
  final String title;
  final List<String> items;
}

const skillGroups = [
  SkillGroup('Mobile', ['Flutter', 'Dart', 'Android (Kotlin/Java)', 'iOS (Swift)', 'Flutter Web']),
  SkillGroup('Architecture', ['Clean Architecture', 'BLoC / Cubit', 'GetIt', 'SOLID', 'Repository pattern']),
  SkillGroup('Native & IoT', ['Platform Channels', 'Native SDKs', 'Live video', 'mDNS', 'Deep links']),
  SkillGroup('Backend & Data', ['REST', 'Token auth', 'Firebase', 'MongoDB', 'Supabase']),
  SkillGroup('Quality & Security', ['Unit & widget tests', 'Cert pinning', 'Obfuscation', 'i18n', 'Accessibility']),
  SkillGroup('Delivery', ['Azure DevOps', 'CI/CD', 'Build flavors', 'Play Store', 'App Store']),
];

class AiTool {
  const AiTool(this.name, this.use);
  final String name;
  final String use;
}

const aiTools = [
  AiTool('Claude Code', 'Agentic coding with Claude Opus and Fable: features, refactors, reviews'),
  AiTool('GitHub Copilot', 'In-editor completion and chat'),
  AiTool('ChatGPT', 'Design exploration and problem solving'),
  AiTool('Gemini', 'Research and second opinions'),
  AiTool('OpenCode', 'Open-source terminal coding agent'),
  AiTool('LM Studio', 'Running and evaluating local LLMs'),
];
