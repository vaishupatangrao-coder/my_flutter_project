import '../models/tech_model.dart';

List<TechModel> buildTechCatalog() {
  return [
    TechModel(
      id: 'flutter',
      title: 'Flutter',
      description:
          'Flutter is a cross platform framework that uses Dart and widgets. (फ्ल्टर एक क्रॉस-प्लॅटफॉर्म फ्रेमवर्क आहे जे डार्ट आणि विजेट्स वापरते.)',
      categoryKey: 'mobile',
      pages: _buildFlutterPages(),
    ),
    TechModel(
      id: 'dart',
      title: 'Dart',
      description:
          'Dart is the language behind Flutter for fast apps, servers, and tools. (डार्ट ही फ्ल्टरच्या मागे असलेली प्रोग्रामिंग लँग्वेज आहे.)',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'Dart',
        typeSystem: 'Sound null safe static typing',
        helloWorldSnippet: '''
void main() {
  print('Hello, World!');
}
''',
        packageManager: 'pub via Dart and Flutter tooling',
        buildTool: 'dart run and dart compile',
        concurrencyModel:
            'single isolate event loop with async-await and isolates',
        testingTool: 'package:test and flutter_test',
        popularFrameworks: const ['Flutter', 'Dart Frog', 'Shelf', 'Serverpod'],
        commonUseCases: const [
          'Flutter apps',
          'CLI tools',
          'Server apps',
          'Web apps',
        ],
      ),
    ),
    TechModel(
      id: 'python',
      title: 'Python',
      description: 'Python is used in automation, web, data, and AI projects.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'Python',
        typeSystem: 'Dynamic typing with strong runtime checks',
        helloWorldSnippet: "print('Hello, World!')",
        packageManager: 'pip and virtual environments',
        buildTool: 'poetry or setuptools',
        concurrencyModel: 'asyncio for I/O and multiprocessing for CPU tasks',
        testingTool: 'pytest',
        popularFrameworks: const [
          'Django',
          'FastAPI',
          'Flask',
          'Pandas',
          'PyTorch',
        ],
        commonUseCases: const [
          'REST APIs',
          'Automation scripts',
          'Data analysis',
          'Machine learning',
        ],
      ),
    ),
    TechModel(
      id: 'javascript',
      title: 'JavaScript',
      description:
          'JavaScript powers interactive websites, APIs, and full stack apps.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'JavaScript',
        typeSystem: 'Dynamic typing with prototype based objects',
        helloWorldSnippet: "console.log('Hello, World!');",
        packageManager: 'npm, pnpm, or yarn',
        buildTool: 'Vite, webpack, or Node.js scripts',
        concurrencyModel: 'event loop with promises, async-await, and workers',
        testingTool: 'Jest or Vitest',
        popularFrameworks: const [
          'React',
          'Next.js',
          'Node.js',
          'Express.js',
          'Vue',
        ],
        commonUseCases: const [
          'Web apps',
          'APIs',
          'Real time apps',
          'Automation',
        ],
      ),
    ),
    TechModel(
      id: 'typescript',
      title: 'TypeScript',
      description:
          'TypeScript adds static typing to JavaScript for safer large projects.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'TypeScript',
        typeSystem: 'Static typing on top of JavaScript',
        helloWorldSnippet: "console.log('Hello, World!');",
        packageManager: 'npm, pnpm, or yarn',
        buildTool: 'tsc, Vite, webpack, or esbuild',
        concurrencyModel: 'event loop with promises, async-await, and workers',
        testingTool: 'Vitest or Jest',
        popularFrameworks: const [
          'Angular',
          'NestJS',
          'Next.js',
          'React',
          'Express.js',
        ],
        commonUseCases: const [
          'Large web apps',
          'APIs',
          'Shared frontend/backend code',
          'Developer tooling',
        ],
      ),
    ),
    TechModel(
      id: 'java',
      title: 'Java',
      description:
          'Java is widely used for enterprise systems, backend APIs, and Android legacy apps.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'Java',
        typeSystem: 'Static typing compiled to JVM bytecode',
        helloWorldSnippet: '''
class Main {
  public static void main(String[] args) {
    System.out.println("Hello, World!");
  }
}
''',
        packageManager: 'Maven or Gradle',
        buildTool: 'Gradle or Maven',
        concurrencyModel: 'threads, executors, and reactive options',
        testingTool: 'JUnit',
        popularFrameworks: const [
          'Spring Boot',
          'Hibernate',
          'Micronaut',
          'Quarkus',
        ],
        commonUseCases: const [
          'Enterprise apps',
          'APIs',
          'Android legacy apps',
          'Banking systems',
        ],
      ),
    ),
    TechModel(
      id: 'c',
      title: 'C',
      description:
          'C is a foundational systems programming language used close to hardware.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'C',
        typeSystem: 'Static typing with manual memory management',
        helloWorldSnippet: '''
#include <stdio.h>

int main() {
  printf("Hello, World!\\n");
  return 0;
}
''',
        packageManager: 'system compiler and package manager of the platform',
        buildTool: 'gcc, clang, or make',
        concurrencyModel: 'threads, processes, and low level synchronization',
        testingTool: 'CTest or Unity test framework',
        popularFrameworks: const ['POSIX', 'GTK', 'SDL', 'FreeRTOS'],
        commonUseCases: const [
          'Operating systems',
          'Embedded software',
          'Drivers',
          'Performance critical libraries',
        ],
      ),
    ),
    TechModel(
      id: 'cpp',
      title: 'C++',
      description:
          'C++ is used in game engines, desktop software, and high performance systems.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'C++',
        typeSystem: 'Static typing with RAII, templates, and manual control',
        helloWorldSnippet: '''
#include <iostream>

int main() {
  std::cout << "Hello, World!" << std::endl;
  return 0;
}
''',
        packageManager: 'vcpkg or Conan',
        buildTool: 'CMake and a platform compiler',
        concurrencyModel: 'threads, async tasks, and low level synchronization',
        testingTool: 'GoogleTest',
        popularFrameworks: const ['Qt', 'Boost', 'Unreal Engine', 'OpenCV'],
        commonUseCases: const [
          'Game development',
          'Desktop apps',
          'Embedded systems',
          'High performance backends',
        ],
      ),
    ),
    TechModel(
      id: 'csharp',
      title: 'C#',
      description:
          'C# is a modern .NET language used for APIs, desktop apps, and games.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'C#',
        typeSystem: 'Static typing on the .NET runtime',
        helloWorldSnippet: '''
Console.WriteLine("Hello, World!");
''',
        packageManager: 'NuGet',
        buildTool: 'dotnet CLI and MSBuild',
        concurrencyModel: 'async-await, tasks, and thread pool APIs',
        testingTool: 'xUnit or NUnit',
        popularFrameworks: const [
          'ASP.NET Core',
          'Entity Framework',
          'Blazor',
          'Unity',
        ],
        commonUseCases: const [
          'Web APIs',
          'Desktop apps',
          'Cloud services',
          'Game development',
        ],
      ),
    ),
    TechModel(
      id: 'kotlin',
      title: 'Kotlin',
      description:
          'Kotlin is a concise modern language for Android, backend, and multiplatform apps.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'Kotlin',
        typeSystem: 'Static typing with strong null safety',
        helloWorldSnippet: '''
fun main() {
    println("Hello, World!")
}
''',
        packageManager: 'Gradle and Maven repositories',
        buildTool: 'Gradle',
        concurrencyModel:
            'coroutines for async work and structured concurrency',
        testingTool: 'JUnit',
        popularFrameworks: const [
          'Android SDK',
          'Ktor',
          'Spring Boot',
          'Jetpack Compose',
        ],
        commonUseCases: const [
          'Android apps',
          'Backend services',
          'Multiplatform apps',
          'Automation',
        ],
      ),
    ),
    TechModel(
      id: 'swift',
      title: 'Swift',
      description:
          'Swift is Apple\'s language for iPhone, iPad, macOS, and server side apps.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'Swift',
        typeSystem: 'Static typing with protocol oriented design',
        helloWorldSnippet: '''
print("Hello, World!")
''',
        packageManager: 'Swift Package Manager',
        buildTool: 'swift build or Xcode',
        concurrencyModel: 'async-await, actors, and structured concurrency',
        testingTool: 'XCTest',
        popularFrameworks: const ['SwiftUI', 'UIKit', 'Vapor', 'Combine'],
        commonUseCases: const [
          'iOS apps',
          'macOS apps',
          'Apple ecosystem tools',
          'Server apps',
        ],
      ),
    ),
    TechModel(
      id: 'go',
      title: 'Go',
      description:
          'Go is a simple compiled language popular for cloud services and backend APIs.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'Go',
        typeSystem: 'Static typing with simple syntax and interfaces',
        helloWorldSnippet: '''
package main

import "fmt"

func main() {
    fmt.Println("Hello, World!")
}
''',
        packageManager: 'Go modules',
        buildTool: 'go build and go run',
        concurrencyModel: 'goroutines and channels',
        testingTool: 'go test',
        popularFrameworks: const ['Gin', 'Echo', 'Fiber', 'Go kit'],
        commonUseCases: const [
          'Cloud services',
          'APIs',
          'CLI tools',
          'Networking systems',
        ],
      ),
    ),
    TechModel(
      id: 'php',
      title: 'PHP',
      description:
          'PHP remains widely used for web backends, CMS platforms, and APIs.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'PHP',
        typeSystem: 'Dynamic typing with optional strict types',
        helloWorldSnippet: '''
<?php
echo "Hello, World!";
''',
        packageManager: 'Composer',
        buildTool: 'Composer scripts and PHP CLI',
        concurrencyModel:
            'request based execution with queues or workers for async jobs',
        testingTool: 'PHPUnit',
        popularFrameworks: const [
          'Laravel',
          'Symfony',
          'CodeIgniter',
          'WordPress',
        ],
        commonUseCases: const [
          'Web backends',
          'CMS sites',
          'Ecommerce',
          'REST APIs',
        ],
      ),
    ),
    TechModel(
      id: 'sql',
      title: 'SQL',
      description:
          'SQL is essential for storing, querying, and reporting relational data.',
      categoryKey: 'language',
      pages: _buildLanguagePages(
        languageName: 'SQL',
        typeSystem: 'Declarative query language for relational databases',
        helloWorldSnippet: "SELECT 'Hello, World!';",
        packageManager: 'database engine tools and migration tooling',
        buildTool: 'database clients, ORMs, and migration tools',
        concurrencyModel: 'transactions, locks, and query scheduling',
        testingTool: 'database integration tests and migration tests',
        popularFrameworks: const [
          'PostgreSQL',
          'MySQL',
          'SQL Server',
          'SQLite',
        ],
        commonUseCases: const [
          'Data queries',
          'Reporting',
          'Backend persistence',
          'Analytics',
        ],
      ),
    ),
    TechModel(
      id: 'react',
      title: 'React',
      description: 'React is a component based library for frontend apps.',
      categoryKey: 'frontend',
      pages: _buildFrameworkPages(
        frameworkName: 'React',
        focus: 'component driven frontend development',
        starterCommand: 'npm create vite@latest my-app -- --template react',
        coreFeatures: const [
          'components and JSX',
          'props and composition',
          'hooks',
          'virtual DOM',
        ],
      ),
    ),
    TechModel(
      id: 'nextjs',
      title: 'Next.js',
      description:
          'Next.js helps build full stack React apps with routing and server rendering.',
      categoryKey: 'frontend',
      pages: _buildFrameworkPages(
        frameworkName: 'Next.js',
        focus: 'full stack React development with routing and rendering',
        starterCommand: 'npx create-next-app@latest my-app',
        coreFeatures: const [
          'file based routing',
          'SSR and SSG',
          'API routes',
          'React Server Components',
        ],
      ),
    ),
    TechModel(
      id: 'angular',
      title: 'Angular',
      description:
          'Angular is a full framework for large frontend applications.',
      categoryKey: 'frontend',
      pages: _buildFrameworkPages(
        frameworkName: 'Angular',
        focus: 'enterprise frontend architecture',
        starterCommand: 'npm install -g @angular/cli && ng new my-app',
        coreFeatures: const [
          'TypeScript first development',
          'dependency injection',
          'RxJS reactive patterns',
          'forms and router',
        ],
      ),
    ),
    TechModel(
      id: 'node',
      title: 'Node.js',
      description:
          'Node.js runs JavaScript on servers for APIs and real time services.',
      categoryKey: 'backend',
      pages: _buildFrameworkPages(
        frameworkName: 'Node.js',
        focus: 'backend runtime for APIs and event driven services',
        starterCommand: 'npm init -y && npm install express',
        coreFeatures: const [
          'non blocking I/O',
          'event driven architecture',
          'npm ecosystem',
          'same language in frontend and backend',
        ],
      ),
    ),
    TechModel(
      id: 'nestjs',
      title: 'NestJS',
      description:
          'NestJS is a structured TypeScript framework for scalable backend APIs.',
      categoryKey: 'backend',
      pages: _buildFrameworkPages(
        frameworkName: 'NestJS',
        focus: 'TypeScript first backend architecture',
        starterCommand: 'npm i -g @nestjs/cli && nest new my-app',
        coreFeatures: const [
          'modules and controllers',
          'dependency injection',
          'pipes and guards',
          'structured project architecture',
        ],
      ),
    ),
    TechModel(
      id: 'springboot',
      title: 'Spring Boot',
      description:
          'Spring Boot is a leading Java framework for APIs and enterprise backend services.',
      categoryKey: 'backend',
      pages: _buildFrameworkPages(
        frameworkName: 'Spring Boot',
        focus: 'production ready Java backend development',
        starterCommand:
            'spring init --dependencies=web,data-jpa,security my-app',
        coreFeatures: const [
          'auto configuration',
          'dependency injection',
          'REST APIs',
          'actuator and profiles',
        ],
      ),
    ),
    TechModel(
      id: 'testing',
      title: 'Testing',
      description:
          'Testing creates confidence by validating behavior before release.',
      categoryKey: 'testing',
      pages: _buildTestingPages(),
    ),
    TechModel(
      id: 'devops',
      title: 'DevOps',
      description:
          'DevOps improves collaboration, automation, and delivery speed.',
      categoryKey: 'devops',
      pages: _buildDevOpsPages(),
    ),
    TechModel(
      id: 'git',
      title: 'Git & GitHub',
      description:
          'Git is for version control and GitHub is for hosting code. (गिट ही व्हर्जन कंट्रोलसाठी आणि गिटहब कोड होस्टिंगसाठी आहे.)',
      categoryKey: 'tools',
      pages: _buildGitPages(),
    ),
    TechModel(
      id: 'softskills',
      title: 'Soft Skills',
      description:
          'Soft skills like communication are vital for tech careers. (संवाद कौशल्य आणि टीमवर्क तंत्रज्ञान क्षेत्रात खूप महत्त्वाचे आहे.)',
      categoryKey: 'professional',
      pages: _buildSoftSkillsPages(),
    ),
  ];
}

List<TechPageModel> _buildFlutterPages() {
  return const [
    TechPageModel(
      title: '1) Dart Basics Before Flutter',
      summary:
          'Before Flutter widgets, understand Dart language basics because Flutter code is pure Dart.',
      points: [
        'Learn var, final, const, classes, and functions first.',
        'Understand null safety and async-await to avoid common app crashes.',
        'Practice small Dart examples before building UI screens.',
      ],
    ),
    TechPageModel(
      title: '2) Flutter Architecture',
      summary:
          'Flutter renders everything with widgets and its own high performance engine.',
      points: [
        'Widget tree drives the full UI.',
        'Hot reload speeds up iteration.',
        'Material and Cupertino libraries are available.',
      ],
    ),
    TechPageModel(
      title: '3) Core Widgets',
      summary:
          'Core widgets are the base of every Flutter screen and component.',
      points: [
        'StatelessWidget and StatefulWidget.',
        'Scaffold, AppBar, SafeArea, and MaterialApp.',
        'BuildContext for theme, locale, and navigation access.',
      ],
    ),
    TechPageModel(
      title: '4) Layout Widgets and Uses',
      summary: 'Layout widgets control position, size, spacing, and alignment.',
      points: [
        'Container for styling and spacing.',
        'Row and Column for axis based layout.',
        'Expanded, Flexible, Spacer, and SizedBox.',
        'Stack and Positioned for overlays.',
        'Wrap for dynamic line breaks.',
      ],
    ),
    TechPageModel(
      title: '5) List and Scroll Widgets',
      summary:
          'Scrolling widgets are required in nearly every real app screen.',
      points: [
        'ListView and ListView.builder.',
        'GridView for card grids.',
        'SingleChildScrollView for one long child.',
        'CustomScrollView with slivers for advanced pages.',
        'PageView for tutorial style paging.',
      ],
    ),
    TechPageModel(
      title: '6) Input and Form Widgets',
      summary: 'Input widgets collect and validate user data.',
      points: [
        'TextField and TextFormField.',
        'Form with validation methods.',
        'DropdownButton, Checkbox, Radio, Switch, Slider.',
        'Buttons: ElevatedButton, TextButton, OutlinedButton.',
      ],
    ),
    TechPageModel(
      title: '7) Navigation Widgets',
      summary:
          'Navigation widgets handle screen transitions and app flow structure.',
      points: [
        'Navigator push/pop and MaterialPageRoute.',
        'BottomNavigationBar and NavigationRail.',
        'Drawer and TabBar for grouped sections.',
        'Named routes or GoRouter for scale.',
      ],
    ),
    TechPageModel(
      title: '8) State and Async Widgets',
      summary: 'State widgets keep UI reactive and data consistent.',
      points: [
        'setState for local state.',
        'FutureBuilder and StreamBuilder for async UI.',
        'ValueListenableBuilder for light reactive updates.',
        'Provider, Riverpod, and Bloc for larger apps.',
      ],
    ),
    TechPageModel(
      title: '9) Animation Widgets',
      summary: 'Use animation widgets for meaningful, smooth transitions.',
      points: [
        'AnimatedContainer and AnimatedOpacity.',
        'AnimatedSwitcher for content transitions.',
        'Hero for shared element transitions.',
        'AnimationController for explicit control.',
      ],
    ),
  ];
}

List<TechPageModel> _buildLanguagePages({
  required String languageName,
  required String typeSystem,
  required String helloWorldSnippet,
  required String packageManager,
  required String buildTool,
  required String concurrencyModel,
  required String testingTool,
  required List<String> popularFrameworks,
  required List<String> commonUseCases,
}) {
  return [
    TechPageModel(
      title: '1) $languageName Overview',
      summary: '$languageName fundamentals and project fit.',
      points: [
        'Type system: $typeSystem.',
        'Use cases: ${commonUseCases.join(', ')}.',
        'Strong ecosystem for production workloads.',
      ],
    ),
    TechPageModel(
      title: '2) Setup and First Program',
      summary: 'Standard setup and first execution flow.',
      points: [
        'Install stable version and verify CLI.',
        'Create project template and run it.',
        'Enable linting and formatting.',
      ],
      codeExample: helloWorldSnippet,
    ),
    const TechPageModel(
      title: '3) Syntax and Functions',
      summary: 'Core syntax and function writing best practices.',
      points: [
        'Learn variables, loops, and conditionals.',
        'Prefer small reusable functions.',
        'Use clean names and clear return contracts.',
      ],
    ),
    const TechPageModel(
      title: '4) OOP and Modular Design',
      summary: 'Organize code for maintainability and team collaboration.',
      points: [
        'Split projects by feature or domain.',
        'Use interfaces and abstractions where useful.',
        'Keep side effects isolated.',
      ],
    ),
    const TechPageModel(
      title: '5) Data Handling and Errors',
      summary: 'Reliable data processing and safe error handling.',
      points: [
        'Validate incoming API and form input.',
        'Use explicit error paths and logs.',
        'Avoid deep nesting with guard clauses.',
      ],
    ),
    TechPageModel(
      title: '6) Async and Concurrency',
      summary: 'Correct concurrency model usage for scalable applications.',
      points: [
        'Model: $concurrencyModel.',
        'Avoid blocking operations in request path.',
        'Use timeouts and retries where needed.',
      ],
    ),
    TechPageModel(
      title: '7) Ecosystem and Tooling',
      summary: 'Build and package workflow for team projects.',
      points: [
        'Package manager: $packageManager.',
        'Build tool: $buildTool.',
        'Popular frameworks: ${popularFrameworks.join(', ')}.',
      ],
    ),
    TechPageModel(
      title: '8) Testing and Quality',
      summary: 'Quality checks that protect releases.',
      points: [
        'Testing stack: $testingTool.',
        'Add unit plus integration coverage.',
        'Run tests in CI for each PR.',
      ],
    ),
    const TechPageModel(
      title: '9) Project and Interview Roadmap',
      summary: 'Use a practical roadmap to become job ready.',
      points: [
        'Build one API project and one utility project.',
        'Document architecture decisions in README.',
        'Revise fundamentals every week.',
      ],
    ),
  ];
}

List<TechPageModel> _buildFrameworkPages({
  required String frameworkName,
  required String focus,
  required String starterCommand,
  required List<String> coreFeatures,
}) {
  return [
    TechPageModel(
      title: '1) $frameworkName Overview',
      summary: '$frameworkName focus: $focus.',
      points: const [
        'Pick frameworks based on team and project constraints.',
        'Keep architecture consistent from start.',
        'Document conventions early.',
      ],
    ),
    TechPageModel(
      title: '2) Setup and CLI',
      summary: 'Create project with the official starter flow.',
      points: const [
        'Initialize app and scripts.',
        'Configure lint and format tools.',
        'Create env setup for local/stage/prod.',
      ],
      codeExample: starterCommand,
    ),
    TechPageModel(
      title: '3) Core Building Blocks',
      summary: 'Understand the primitives before advanced patterns.',
      points: [
        'Core features: ${coreFeatures.join(', ')}.',
        'Keep files and responsibilities small.',
        'Extract reusable modules early.',
      ],
    ),
    const TechPageModel(
      title: '4) State and Data Flow',
      summary: 'Define data ownership and update flow clearly.',
      points: [
        'Keep source of truth explicit.',
        'Avoid uncontrolled shared state.',
        'Separate API layer from UI layer.',
      ],
    ),
    const TechPageModel(
      title: '5) Routing and Composition',
      summary: 'Compose features by route and module boundaries.',
      points: [
        'Use lazy loading where possible.',
        'Validate route params.',
        'Group shared layout logic.',
      ],
    ),
    const TechPageModel(
      title: '6) Performance and Debugging',
      summary: 'Measure and optimize where user impact is high.',
      points: [
        'Track bundle and render performance.',
        'Use memoization and caching appropriately.',
        'Profile and fix hot paths first.',
      ],
    ),
    const TechPageModel(
      title: '7) Testing Strategy',
      summary: 'Prevent regressions with layered test coverage.',
      points: [
        'Unit test business logic.',
        'Integration test API and modules.',
        'E2E test critical user journeys.',
      ],
    ),
    const TechPageModel(
      title: '8) Release and Scaling',
      summary: 'Deploy safely and scale with observability.',
      points: [
        'Automate build and release pipeline.',
        'Add monitoring and error tracking.',
        'Use staged rollouts for risky changes.',
      ],
    ),
  ];
}

List<TechPageModel> _buildTestingPages() {
  return const [
    TechPageModel(
      title: '1) Testing Foundations',
      summary: 'Testing raises confidence and reduces production bugs.',
      points: [
        'Unit, integration, and end to end test levels.',
        'Test pyramid for balanced speed and confidence.',
        'Automate checks to reduce manual dependency.',
      ],
    ),
    TechPageModel(
      title: '2) Test Planning',
      summary: 'Plan tests based on risk and business impact.',
      points: [
        'Identify critical paths first.',
        'Define acceptance criteria up front.',
        'Include negative and edge scenarios.',
      ],
    ),
    TechPageModel(
      title: '3) Unit Tests',
      summary: 'Validate core logic quickly and repeatedly.',
      points: [
        'Keep tests deterministic and isolated.',
        'Mock expensive external dependencies.',
        'Use descriptive test names.',
      ],
    ),
    TechPageModel(
      title: '4) Integration Tests',
      summary: 'Verify service interactions and contracts.',
      points: [
        'Test API and database boundaries.',
        'Cover auth and permission flows.',
        'Validate serialization and mapping.',
      ],
    ),
    TechPageModel(
      title: '5) UI or Widget Tests',
      summary: 'Protect key screens from behavior regressions.',
      points: [
        'Test loading, empty, and error states.',
        'Validate user interactions and navigation.',
        'Use stable selectors.',
      ],
    ),
    TechPageModel(
      title: '6) CI Automation',
      summary: 'Run quality checks automatically for each change.',
      points: [
        'Run lint, tests, and build in CI.',
        'Fail fast on regressions.',
        'Generate reports for visibility.',
      ],
    ),
    TechPageModel(
      title: '7) Regression Practice',
      summary: 'Convert real bugs into permanent regression tests.',
      points: [
        'Reproduce bug with minimal steps.',
        'Write failing test first.',
        'Keep bug id traceable in test case.',
      ],
    ),
    TechPageModel(
      title: '8) Testing Maturity',
      summary: 'Continuously improve reliability and release confidence.',
      points: [
        'Remove flaky tests quickly.',
        'Review test quality, not only coverage number.',
        'Track quality metrics every sprint.',
      ],
    ),
  ];
}

List<TechPageModel> _buildDevOpsPages() {
  return const [
    TechPageModel(
      title: '1) DevOps Principles',
      summary: 'DevOps connects dev and ops for faster safe delivery.',
      points: [
        'Collaboration over silos.',
        'Automation over manual steps.',
        'Feedback loops for continuous improvement.',
      ],
    ),
    TechPageModel(
      title: '2) Source Control Workflow',
      summary: 'Reliable Git practices support predictable releases.',
      points: [
        'Use short lived branches.',
        'Review pull requests with checklist.',
        'Tag releases with semantic versioning.',
      ],
    ),
    TechPageModel(
      title: '3) CI Design',
      summary: 'CI validates every change before merge.',
      points: [
        'Pipeline stages: lint, test, build, scan.',
        'Fail fast for broken checks.',
        'Store artifacts for reproducibility.',
      ],
    ),
    TechPageModel(
      title: '4) CD Strategy',
      summary: 'Automated deployment reduces risk and downtime.',
      points: [
        'Use staging and production separately.',
        'Prefer canary or blue-green rollout.',
        'Keep rollback path tested.',
      ],
    ),
    TechPageModel(
      title: '5) Containers and Runtime',
      summary: 'Containers make environments consistent across stages.',
      points: [
        'Build small secure images.',
        'Use health checks and limits.',
        'Orchestrate with Kubernetes where needed.',
      ],
    ),
    TechPageModel(
      title: '6) Observability',
      summary: 'Metrics, logs, and traces are essential for operations.',
      points: [
        'Track SLI and SLO metrics.',
        'Set actionable alerts.',
        'Maintain incident runbooks.',
      ],
    ),
    TechPageModel(
      title: '7) Security Integration',
      summary: 'Security checks must run continuously in delivery flow.',
      points: [
        'Scan dependencies for vulnerabilities.',
        'Rotate secrets and avoid hardcoding.',
        'Apply least privilege access.',
      ],
    ),
    TechPageModel(
      title: '8) Team Roadmap',
      summary: 'Adopt DevOps step by step with measurable milestones.',
      points: [
        'Standardize workflow and CI first.',
        'Automate deployment and monitoring next.',
        'Continuously improve reliability and cost.',
      ],
    ),
  ];
}

List<TechPageModel> _buildGitPages() {
  return const [
    TechPageModel(
      title: '1) Git Basics',
      summary: 'Learn how to track changes in your project.',
      points: [
        'git init - Start tracking a project.',
        'git add - Stage changes for commit.',
        'git commit - Save a snapshot of your changes.',
        'git status - Check which files are modified.',
      ],
    ),
    TechPageModel(
      title: '2) Branching & Merging',
      summary: 'Work on features without breaking the main code.',
      points: [
        'git branch - Create or list branches.',
        'git checkout/switch - Move between branches.',
        'git merge - Combine work from different branches.',
      ],
    ),
    TechPageModel(
      title: '3) GitHub Workflow',
      summary: 'Collaborate with teams using remote repositories.',
      points: [
        'git push - Upload local changes to GitHub.',
        'git pull - Download latest changes from GitHub.',
        'Pull Requests (PRs) - Review and merge code.',
        'Issues - Track bugs and feature requests.',
      ],
    ),
  ];
}

List<TechPageModel> _buildSoftSkillsPages() {
  return const [
    TechPageModel(
      title: '1) Effective Communication',
      summary: 'Being able to explain technical ideas clearly.',
      points: [
        'Listen actively before responding.',
        'Avoid jargon when talking to non-tech folks.',
        'Write clear documentation and emails.',
      ],
    ),
    TechPageModel(
      title: '2) Problem Solving',
      summary: 'Approach challenges with a structured mindset.',
      points: [
        'Break big problems into small tasks.',
        'Don\'t just fix bugs, understand the "why".',
        'Be open to learning new tools.',
      ],
    ),
    TechPageModel(
      title: '3) Teamwork & Collaboration',
      summary: 'Working together to build better products.',
      points: [
        'Help teammates and share knowledge.',
        'Be open to constructive feedback (Code Reviews).',
        'Be reliable and meet your deadlines.',
      ],
    ),
  ];
}
