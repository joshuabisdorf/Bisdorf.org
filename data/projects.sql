-- Edit this file if you want the build-time project database to be the source of truth.

DROP TABLE IF EXISTS project_resources;
DROP TABLE IF EXISTS project_technologies;
DROP TABLE IF EXISTS projects;

CREATE TABLE projects (
  id TEXT PRIMARY KEY NOT NULL,
  title TEXT NOT NULL,
  organization TEXT NOT NULL,
  classification TEXT NOT NULL,
  season TEXT,
  summary TEXT NOT NULL,
  detail_slug TEXT NOT NULL,
  detail_path TEXT NOT NULL UNIQUE,
  detail_mode TEXT NOT NULL,
  featured INTEGER DEFAULT 0,
  image_src TEXT,
  image_alt TEXT,
  image_label TEXT,
  image_accent TEXT,
  body_markdown TEXT
);

CREATE TABLE project_technologies (
  project_id TEXT NOT NULL,
  technology TEXT NOT NULL,
  position INTEGER NOT NULL,
  PRIMARY KEY (project_id, position),
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

CREATE TABLE project_resources (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  project_id TEXT NOT NULL,
  label TEXT NOT NULL,
  href TEXT,
  kind TEXT NOT NULL,
  note TEXT,
  position INTEGER NOT NULL,
  UNIQUE (project_id, position),
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('a-new-heap', 'A New Heap', 'University of Michigan', 'Data Structures and Algorithms', 'Winter 2023', 'Heap-focused data structure project involving priority behavior and implementation tradeoffs.', 'data-structures-and-algorithms', '/projects/umich/data-structures-and-algorithms/a-new-heap', 'static', 0, '/images/project-card-thumbnails/umich-eecs-data-structures-and-algorithms-project02a-a-new-heap.webp', NULL, NULL, NULL, '## Overview

Heap-focused data structure project involving priority behavior and implementation tradeoffs.

## Context

This project is listed under EECS 281 — Data Structures and Algorithms.

## Technical focus

Primary technologies and concepts include C++, Priority Queues, Binary Heaps, Pairing Heaps, Streaming Algorithms, and Simulation.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a-new-heap', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a-new-heap', 'Priority Queues', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a-new-heap', 'Binary Heaps', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a-new-heap', 'Pairing Heaps', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a-new-heap', 'Streaming Algorithms', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a-new-heap', 'Simulation', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('a-new-heap', 'Project specification', 'https://eecs281staff.github.io/p2-a-new-heap/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('a-new-heap', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-data-structures-and-algorithms-project02a-a-new-heap', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('a2-go', 'A2-GO!', 'University of Michigan', 'Extended Reality for Social Impact', 'Winter 2025', 'Location-based augmented reality game built with Unity.', 'extended-reality-for-social-impact', '/projects/umich/extended-reality-for-social-impact/a2-go', 'static', 0, '/images/project-card-thumbnails/umich-eecs-extended-reality-project02-a2-go.webp', NULL, NULL, NULL, '## Overview

Location-based augmented reality game built with Unity.

## Context

This project is listed under EECS 440 — Extended Reality for Social Impact.

## Technical focus

Primary technologies and concepts include Unity, C#, Augmented Reality, Location-Based Gameplay, Mobile Interaction, and Game Design.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a2-go', 'Unity', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a2-go', 'C#', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a2-go', 'Augmented Reality', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a2-go', 'Location-Based Gameplay', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a2-go', 'Mobile Interaction', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('a2-go', 'Game Design', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('a2-go', 'Course website', 'https://eecs440.com/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('a2-go', 'Course portfolio', 'https://public.websites.umich.edu/~bisdorfj/EECS_440/project_2.html', 'website', NULL, 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('advanced-lc2k-assembler', 'Advanced LC2K Assembler', 'University of Michigan', 'Computer Organization', 'Fall 2024', 'More advanced assembler work for LC2K, expanding beyond the first assembler.', 'computer-organization', '/projects/umich/computer-organization/advanced-lc2k-assembler', 'static', 0, '/images/project-card-thumbnails/umich-eecs-computer-organization-project02a-advanced-lc2k-assembler.webp', NULL, NULL, NULL, '## Overview

More advanced assembler work for LC2K, expanding beyond the first assembler.

## Context

This project is listed under EECS 370 — Computer Organization.

## Technical focus

Primary technologies and concepts include C, LC2K Assembly, Assemblers, Object Files, Symbol Tables, and Relocation Metadata.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('advanced-lc2k-assembler', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('advanced-lc2k-assembler', 'LC2K Assembly', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('advanced-lc2k-assembler', 'Assemblers', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('advanced-lc2k-assembler', 'Object Files', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('advanced-lc2k-assembler', 'Symbol Tables', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('advanced-lc2k-assembler', 'Relocation Metadata', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('advanced-lc2k-assembler', 'Project specification', 'https://eecs370.github.io/project_2_spec/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('advanced-lc2k-assembler', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-organization-project02a-advanced-lc2k-assembler', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('application-security-exploits', 'Application Security Exploits', 'University of Michigan', 'Computer Security', 'Fall 2024', 'Application-level security project involving vulnerabilities, exploitation, and mitigation concepts.', 'computer-security', '/projects/umich/computer-security/application-security-exploits', 'static', 0, '/images/project-card-thumbnails/umich-eecs-computer-security-project04-application-security-exploits.webp', NULL, NULL, NULL, '## Overview

Application-level security project involving vulnerabilities, exploitation, and mitigation concepts.

## Context

This project is listed under EECS 388 — Computer Security.

## Technical focus

Primary technologies and concepts include C, Python, Shell, Application Security, Memory Safety, Buffer Overflows, and Exploit Development.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('application-security-exploits', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('application-security-exploits', 'Python', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('application-security-exploits', 'Shell', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('application-security-exploits', 'Application Security', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('application-security-exploits', 'Memory Safety', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('application-security-exploits', 'Buffer Overflows', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('application-security-exploits', 'Exploit Development', 6);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('application-security-exploits', 'Project specification', 'https://eecs388.org/projects/appsec.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('application-security-exploits', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-security-project04-application-security-exploits', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('back-to-the-ship', 'Back to the Ship!', 'University of Michigan', 'Data Structures and Algorithms', 'Winter 2023', 'Algorithmic search/pathfinding-style project.', 'data-structures-and-algorithms', '/projects/umich/data-structures-and-algorithms/back-to-the-ship', 'static', 0, '/images/project-card-thumbnails/umich-eecs-data-structures-and-algorithms-project01-back-to-the-ship.webp', NULL, NULL, NULL, '## Overview

Algorithmic search/pathfinding-style project.

## Context

This project is listed under EECS 281 — Data Structures and Algorithms.

## Technical focus

Primary technologies and concepts include C++, Breadth-First Search, Depth-First Search, Graph Traversal, Path Reconstruction, and Command-Line Interfaces.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('back-to-the-ship', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('back-to-the-ship', 'Breadth-First Search', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('back-to-the-ship', 'Depth-First Search', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('back-to-the-ship', 'Graph Traversal', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('back-to-the-ship', 'Path Reconstruction', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('back-to-the-ship', 'Command-Line Interfaces', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('back-to-the-ship', 'Project specification', 'https://eecs281staff.github.io/p1-back-to-the-ship/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('back-to-the-ship', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-data-structures-and-algorithms-project01-back-to-the-ship', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('bisdorf-org', 'Bisdorf.org', 'Personal', 'Open Source', 'Summer 2026', 'Personal portfolio website for presenting experience, education, projects, resume, and contact information.', 'open-source', '/projects/personal/open-source/bisdorf-org', 'static', 0, NULL, NULL, NULL, NULL, '## Overview

Personal portfolio website for presenting experience, education, projects, resume, and contact information.

## Context

This project is listed under Personal — Open Source.

## Technical focus

Primary technologies and concepts include Astro, TypeScript, CSS, Cloudflare Pages, Cloudflare DNS, and Node.js.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('bisdorf-org', 'Astro', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('bisdorf-org', 'TypeScript', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('bisdorf-org', 'CSS', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('bisdorf-org', 'Cloudflare Pages', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('bisdorf-org', 'Cloudflare DNS', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('bisdorf-org', 'Node.js', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('bisdorf-org', 'GitHub', 6);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('bisdorf-org', 'Live website', 'https://www.bisdorf.org/', 'website', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('bisdorf-org', 'GitHub repository', 'https://github.com/joshuabisdorf/bisdorf-org', 'repository', NULL, 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('cache-simulator', 'Cache Simulator', 'University of Michigan', 'Computer Organization', 'Fall 2024', 'Cache behavior simulator for computer organization concepts.', 'computer-organization', '/projects/umich/computer-organization/cache-simulator', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-organization-project04-cache-simulator.webp', NULL, NULL, NULL, '## Overview

Cache behavior simulator for computer organization concepts.

## Context

This project is listed under EECS 370 — Computer Organization.

## Technical focus

Primary technologies and concepts include C, Computer Architecture, Cache Simulation, Memory Hierarchy, and Address Tracing.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cache-simulator', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cache-simulator', 'Computer Architecture', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cache-simulator', 'Cache Simulation', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cache-simulator', 'Memory Hierarchy', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cache-simulator', 'Address Tracing', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('cache-simulator', 'Project specification', 'https://eecs370.github.io/project_4_spec/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('cache-simulator', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-organization-project04-cache-simulator', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('combinational-calculator', 'Combinational Calculator', 'University of Michigan', 'Logic Design', 'Fall 2024', 'Combinational logic calculator built from digital logic components.', 'logic-design', '/projects/umich/logic-design/combinational-calculator', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-logic-design-project04-combinational-calculator.webp', NULL, NULL, NULL, '## Overview

Combinational logic calculator built from digital logic components.

## Context

This project is listed under EECS 270 — Logic Design.

## Technical focus

Primary technologies and concepts include Verilog, Digital Logic, Combinational Circuits, Arithmetic Circuits, and Testbenches.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('combinational-calculator', 'Verilog', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('combinational-calculator', 'Digital Logic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('combinational-calculator', 'Combinational Circuits', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('combinational-calculator', 'Arithmetic Circuits', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('combinational-calculator', 'Testbenches', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('combinational-calculator', 'Project specification', 'https://www.eecs270.org/p3_combinational_calculator.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('combinational-calculator', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-logic-design-project04-combinational-calculator', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('cryptography-attacks', 'Cryptography Attacks', 'University of Michigan', 'Computer Security', 'Fall 2024', 'Applied cryptography project for EECS 388.', 'computer-security', '/projects/umich/computer-security/cryptography-attacks', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-security-project01-cryptography-attacks.webp', NULL, NULL, NULL, '## Overview

Applied cryptography project for EECS 388.

## Context

This project is listed under EECS 388 — Computer Security.

## Technical focus

Primary technologies and concepts include Python, Applied Cryptography, Hashing, Public-Key Cryptography, and Security Analysis.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cryptography-attacks', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cryptography-attacks', 'Applied Cryptography', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cryptography-attacks', 'Hashing', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cryptography-attacks', 'Public-Key Cryptography', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cryptography-attacks', 'Security Analysis', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('cryptography-attacks', 'Project specification', 'https://eecs388.org/projects/crypto.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('cryptography-attacks', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-security-project01-cryptography-attacks', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('cse-simulator-vr-game', 'CSE Simulator VR Game', 'University of Michigan', 'Extended Reality for Social Impact', 'Winter 2025', 'Virtual reality simulator game built with Unreal Engine.', 'extended-reality-for-social-impact', '/projects/umich/extended-reality-for-social-impact/cse-simulator-vr-game', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-extended-reality-project01-cse-simulator.webp', NULL, NULL, NULL, '## Overview

Virtual reality simulator game built with Unreal Engine.

## Context

This project is listed under EECS 440 — Extended Reality for Social Impact.

## Technical focus

Primary technologies and concepts include Unreal Engine, Blueprints, Virtual Reality, XR Prototyping, and Game Design.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cse-simulator-vr-game', 'Unreal Engine', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cse-simulator-vr-game', 'Blueprints', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cse-simulator-vr-game', 'Virtual Reality', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cse-simulator-vr-game', 'XR Prototyping', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('cse-simulator-vr-game', 'Game Design', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('cse-simulator-vr-game', 'Course website', 'https://eecs440.com/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('cse-simulator-vr-game', 'Course portfolio', 'https://public.websites.umich.edu/~bisdorfj/EECS_440/project_1.html', 'website', NULL, 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('dancear', 'DanceAR', 'University of Michigan', 'Extended Reality for Social Impact', 'Winter 2025', 'Extended reality dance accessibility and learning project.', 'extended-reality-for-social-impact', '/projects/umich/extended-reality-for-social-impact/dancear', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-extended-reality-project03-dancear.webp', NULL, NULL, NULL, '## Overview

Extended reality dance accessibility and learning project.

## Context

This project is listed under EECS 440 — Extended Reality for Social Impact.

## Technical focus

Primary technologies and concepts include JavaScript, Web, Extended Reality, and Accessibility.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('dancear', 'JavaScript', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('dancear', 'Web', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('dancear', 'Extended Reality', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('dancear', 'Accessibility', 3);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('dancear', 'Course website', 'https://eecs440.com/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('dancear', 'Project website', 'https://dance-ar-440.netlify.app/', 'website', NULL, 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('debugging-automation', 'Debugging Automation', 'University of Michigan', 'Software Engineering', 'Winter 2025', 'Software engineering project focused on automating debugging workflows.', 'software-engineering', '/projects/umich/software-engineering/debugging-automation', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-software-engineering-homework05-debugging-automation.webp', NULL, NULL, NULL, '## Overview

Software engineering project focused on automating debugging workflows.

## Context

This project is listed under EECS 481 — Software Engineering.

## Technical focus

Primary technologies and concepts include Python, Shell, Delta Debugging, Fault Localization, Coverage Analysis, and Automation.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('debugging-automation', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('debugging-automation', 'Shell', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('debugging-automation', 'Delta Debugging', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('debugging-automation', 'Fault Localization', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('debugging-automation', 'Coverage Analysis', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('debugging-automation', 'Automation', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('debugging-automation', 'Project specification', 'https://eecs481.org/hw5.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('debugging-automation', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-software-engineering-homework05-debugging-automation', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Decrypting Blockchain: The Art of the Steal', 'University of Michigan', 'Cryptography', 'Winter 2025', 'Research project analyzing blockchain security, privacy, Monero traceability, and cryptocurrency scams.', 'cryptography', '/projects/umich/cryptography/decrypting-blockchain-the-art-of-the-steal', 'static', 0, '/images/project-card-thumbnails/umich-eecs-cryptography-project-decrypting-blockchain.webp', NULL, NULL, NULL, '## Overview

Research project analyzing blockchain security, privacy, Monero traceability, and cryptocurrency scams.

## Context

This project is listed under EECS 475 — Cryptography.

## Technical focus

Primary technologies and concepts include Cryptography, Blockchain, Elliptic Curve Cryptography, Hash Functions, Bitcoin, and Monero.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Cryptography', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Blockchain', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Elliptic Curve Cryptography', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Hash Functions', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Bitcoin', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Monero', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Privacy Analysis', 6);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'View final report', '/project-artifacts/eecs-475/decrypting-blockchain-the-art-of-the-steal/Decrypting-Blockchain_The-Art-Of-The-Steal_Final-Report.pdf', 'artifact', 'PDF research report covering blockchain fundamentals, Monero privacy, tracing limitations, and cryptocurrency scam analysis.', 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'View final presentation', '/project-artifacts/eecs-475/decrypting-blockchain-the-art-of-the-steal/Decrypting-Blockchain_The-Art-Of-The-Steal_Final-Presentation.pdf', 'artifact', 'PDF slide deck for the EECS 475 final presentation.', 1);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Watch on YouTube', 'https://youtu.be/l5QoU5vnb30', 'video', 'Final project video hosted on YouTube.', 2);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('defect-detection', 'Defect Detection', 'University of Michigan', 'Software Engineering', 'Winter 2025', 'Software engineering project focused on finding defects in code.', 'software-engineering', '/projects/umich/software-engineering/defect-detection', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-software-engineering-homework04-defect-detection.webp', NULL, NULL, NULL, '## Overview

Software engineering project focused on finding defects in code.

## Context

This project is listed under EECS 481 — Software Engineering.

## Technical focus

Primary technologies and concepts include C, C++, Static Analysis, Infer, Cppcheck, and Defect Detection.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('defect-detection', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('defect-detection', 'C++', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('defect-detection', 'Static Analysis', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('defect-detection', 'Infer', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('defect-detection', 'Cppcheck', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('defect-detection', 'Defect Detection', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('defect-detection', 'Project specification', 'https://eecs481.org/hw4.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('defect-detection', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-software-engineering-homework04-defect-detection', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('detecting-dirty-dish-culprits', 'Detecting Dirty Dish Culprits', 'University of Michigan', 'Computer Vision', 'Fall 2024', 'Computer vision system that flags timestamps where people likely leave dirty dishes without washing them.', 'computer-vision', '/projects/umich/computer-vision/detecting-dirty-dish-culprits', 'static', 0, '/images/project-card-thumbnails/umich-eecs-computer-vision-project01-detecting-dirty-dish-culprits.webp', NULL, NULL, NULL, '## Overview

Computer vision system that flags timestamps where people likely leave dirty dishes without washing them.

## Context

This project is listed under EECS 442 — Computer Vision.

## Technical focus

The project is categorized as Computer Vision and Machine Learning.

Primary technologies and concepts include Python, YOLOv8, Roboflow, OpenCV, Computer Vision, and Object Detection.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('detecting-dirty-dish-culprits', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('detecting-dirty-dish-culprits', 'YOLOv8', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('detecting-dirty-dish-culprits', 'Roboflow', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('detecting-dirty-dish-culprits', 'OpenCV', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('detecting-dirty-dish-culprits', 'Computer Vision', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('detecting-dirty-dish-culprits', 'Object Detection', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('detecting-dirty-dish-culprits', 'Action Classification', 6);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('detecting-dirty-dish-culprits', 'View final report', '/project-artifacts/eecs-442/detecting-dirty-dish-culprits/Detecting-Dirty-Dish-Culprits_Final-Report.pdf', 'artifact', 'PDF report describing the motivation, method, experiments, and conclusions.', 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('detecting-dirty-dish-culprits', 'View final presentation', '/project-artifacts/eecs-442/detecting-dirty-dish-culprits/Detecting-Dirty-Dish-Culprits_Final-Presentation.pdf', 'artifact', 'PDF slide deck summarizing the project approach and results.', 1);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('detecting-dirty-dish-culprits', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-vision-project01-detecting-dirty-dish-culprits', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 2);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('digital-forensics', 'Digital Forensics', 'University of Michigan', 'Computer Security', 'Fall 2024', 'Digital forensics project involving investigation and evidence analysis.', 'computer-security', '/projects/umich/computer-security/digital-forensics', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-security-project05-digital-forensics.webp', NULL, NULL, NULL, '## Overview

Digital forensics project involving investigation and evidence analysis.

## Context

This project is listed under EECS 388 — Computer Security.

## Technical focus

The project is categorized as Cybersecurity.

Primary technologies and concepts include Python, Shell, Digital Forensics, File Analysis, Evidence Recovery, and Security Analysis.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('digital-forensics', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('digital-forensics', 'Shell', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('digital-forensics', 'Digital Forensics', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('digital-forensics', 'File Analysis', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('digital-forensics', 'Evidence Recovery', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('digital-forensics', 'Security Analysis', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('digital-forensics', 'Project specification', 'https://eecs388.org/projects/forensics.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('digital-forensics', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-security-project05-digital-forensics', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('euchre', 'Euchre', 'University of Michigan', 'Programming and Data Structures', 'Fall 2022', 'Card game simulation project involving object-oriented design and game logic.', 'programming-and-data-structures', '/projects/umich/programming-and-data-structures/euchre', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-programming-and-data-structures-project03-euchre.webp', NULL, NULL, NULL, '## Overview

Card game simulation project involving object-oriented design and game logic.

## Context

This project is listed under EECS 280 — Programming and Data Structures.

## Technical focus

Primary technologies and concepts include C++, Object-Oriented Programming, Game Logic, Polymorphism, and Testing.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('euchre', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('euchre', 'Object-Oriented Programming', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('euchre', 'Game Logic', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('euchre', 'Polymorphism', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('euchre', 'Testing', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('euchre', 'Project specification', 'https://eecs280staff.github.io/euchre/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('euchre', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-programming-and-data-structures-project03-euchre', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('image-processing', 'Image Processing', 'University of Michigan', 'Programming and Data Structures', 'Fall 2022', 'Image manipulation and processing project.', 'programming-and-data-structures', '/projects/umich/programming-and-data-structures/image-processing', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-programming-and-data-structures-project02-computer-vision.webp', NULL, NULL, NULL, '## Overview

Image manipulation and processing project.

## Context

This project is listed under EECS 280 — Programming and Data Structures.

## Technical focus

The project is categorized as Computer Vision and Data.

Primary technologies and concepts include C++, Image Processing, PPM Images, Matrix Manipulation, and Command-Line Interfaces.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('image-processing', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('image-processing', 'Image Processing', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('image-processing', 'PPM Images', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('image-processing', 'Matrix Manipulation', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('image-processing', 'Command-Line Interfaces', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('image-processing', 'Project specification', 'https://eecs280staff.github.io/image-processing/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('image-processing', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-programming-and-data-structures-project02-computer-vision', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('instruction-level-lc2k-simulator', 'Instruction-Level LC2K Simulator', 'University of Michigan', 'Computer Organization', 'Fall 2024', 'Simulator for executing LC2K instructions at the instruction level.', 'computer-organization', '/projects/umich/computer-organization/instruction-level-lc2k-simulator', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-organization-project01s-instruction-level-lc2k-simulator.webp', NULL, NULL, NULL, '## Overview

Simulator for executing LC2K instructions at the instruction level.

## Context

This project is listed under EECS 370 — Computer Organization.

## Technical focus

The project is categorized as Computer Architecture.

Primary technologies and concepts include C, LC2K Assembly, Instruction Simulation, Machine Code, and Computer Architecture.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('instruction-level-lc2k-simulator', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('instruction-level-lc2k-simulator', 'LC2K Assembly', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('instruction-level-lc2k-simulator', 'Instruction Simulation', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('instruction-level-lc2k-simulator', 'Machine Code', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('instruction-level-lc2k-simulator', 'Computer Architecture', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('instruction-level-lc2k-simulator', 'Project specification', 'https://eecs370.github.io/project_1_spec/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('instruction-level-lc2k-simulator', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-organization-project01s-instruction-level-lc2k-simulator', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('lc2k-assembler', 'LC2K Assembler', 'University of Michigan', 'Computer Organization', 'Fall 2024', 'Assembler that translates LC2K assembly into machine code.', 'computer-organization', '/projects/umich/computer-organization/lc2k-assembler', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-organization-project01a-lc2k-assembler.webp', NULL, NULL, NULL, '## Overview

Assembler that translates LC2K assembly into machine code.

## Context

This project is listed under EECS 370 — Computer Organization.

## Technical focus

The project is categorized as Computer Architecture.

Primary technologies and concepts include C, LC2K Assembly, Assemblers, Machine Code, and Symbol Resolution.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-assembler', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-assembler', 'LC2K Assembly', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-assembler', 'Assemblers', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-assembler', 'Machine Code', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-assembler', 'Symbol Resolution', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('lc2k-assembler', 'Project specification', 'https://eecs370.github.io/project_1_spec/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('lc2k-assembler', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-organization-project01a-lc2k-assembler', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('lc2k-linker', 'LC2K Linker', 'University of Michigan', 'Computer Organization', 'Fall 2024', 'Linker for combining LC2K object files.', 'computer-organization', '/projects/umich/computer-organization/lc2k-linker', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-organization-project02l-lc2k-linker.webp', NULL, NULL, NULL, '## Overview

Linker for combining LC2K object files.

## Context

This project is listed under EECS 370 — Computer Organization.

## Technical focus

The project is categorized as Computer Architecture.

Primary technologies and concepts include C, LC2K Assembly, Linkers, Object Files, Symbol Resolution, and Relocation Metadata.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-linker', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-linker', 'LC2K Assembly', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-linker', 'Linkers', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-linker', 'Object Files', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-linker', 'Symbol Resolution', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-linker', 'Relocation Metadata', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('lc2k-linker', 'Project specification', 'https://eecs370.github.io/project_2_spec/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('lc2k-linker', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-organization-project02l-lc2k-linker', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('lc2k-pipeline', 'LC2K Pipeline', 'University of Michigan', 'Computer Organization', 'Fall 2024', 'Pipeline simulator for LC2K processor behavior.', 'computer-organization', '/projects/umich/computer-organization/lc2k-pipeline', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-organization-project03-lc2k-pipeline.webp', NULL, NULL, NULL, '## Overview

Pipeline simulator for LC2K processor behavior.

## Context

This project is listed under EECS 370 — Computer Organization.

## Technical focus

The project is categorized as Computer Architecture.

Primary technologies and concepts include C, LC2K Assembly, Pipeline Simulation, Data Hazards, Forwarding, and Branch Prediction.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-pipeline', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-pipeline', 'LC2K Assembly', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-pipeline', 'Pipeline Simulation', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-pipeline', 'Data Hazards', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-pipeline', 'Forwarding', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-pipeline', 'Branch Prediction', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('lc2k-pipeline', 'Project specification', 'https://eecs370.github.io/project_3_spec/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('lc2k-pipeline', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-organization-project03-lc2k-pipeline', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('lc2k-recursive-function', 'LC2K Recursive Function', 'University of Michigan', 'Computer Organization', 'Fall 2024', 'Recursive function implemented at the LC2K assembly level.', 'computer-organization', '/projects/umich/computer-organization/lc2k-recursive-function', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-organization-project02r-lc2k-recursive-function.webp', NULL, NULL, NULL, '## Overview

Recursive function implemented at the LC2K assembly level.

## Context

This project is listed under EECS 370 — Computer Organization.

## Technical focus

The project is categorized as Computer Architecture.

Primary technologies and concepts include LC2K Assembly, Recursion, Stack Frames, Calling Conventions, and Low-Level Programming.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-recursive-function', 'LC2K Assembly', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-recursive-function', 'Recursion', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-recursive-function', 'Stack Frames', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-recursive-function', 'Calling Conventions', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('lc2k-recursive-function', 'Low-Level Programming', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('lc2k-recursive-function', 'Project specification', 'https://eecs370.github.io/project_2_spec/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('lc2k-recursive-function', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-organization-project02r-lc2k-recursive-function', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('machine-learning-classifier', 'Machine Learning Classifier', 'University of Michigan', 'Programming and Data Structures', 'Fall 2022', 'Introductory machine learning classifier project.', 'programming-and-data-structures', '/projects/umich/programming-and-data-structures/machine-learning-classifier', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-programming-and-data-structures-project05-machine-learning.webp', NULL, NULL, NULL, '## Overview

Introductory machine learning classifier project.

## Context

This project is listed under EECS 280 — Programming and Data Structures.

## Technical focus

The project is categorized as Machine Learning and Data.

Primary technologies and concepts include C++, Machine Learning, Naive Bayes, Text Classification, and Data Processing.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('machine-learning-classifier', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('machine-learning-classifier', 'Machine Learning', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('machine-learning-classifier', 'Naive Bayes', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('machine-learning-classifier', 'Text Classification', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('machine-learning-classifier', 'Data Processing', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('machine-learning-classifier', 'Project specification', 'https://eecs280staff.github.io/ml-classifier/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('machine-learning-classifier', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-programming-and-data-structures-project05-machine-learning', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('multiplication-in-assembly', 'Multiplication in Assembly', 'University of Michigan', 'Computer Organization', 'Fall 2024', 'Multiplication routine implemented in LC2K assembly.', 'computer-organization', '/projects/umich/computer-organization/multiplication-in-assembly', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-organization-project01m-lc2k-pipeline-simulator.webp', NULL, NULL, NULL, '## Overview

Multiplication routine implemented in LC2K assembly.

## Context

This project is listed under EECS 370 — Computer Organization.

## Technical focus

The project is categorized as Computer Architecture.

Primary technologies and concepts include LC2K Assembly, Bitwise Arithmetic, Low-Level Programming, Computer Organization, and Control Flow.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('multiplication-in-assembly', 'LC2K Assembly', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('multiplication-in-assembly', 'Bitwise Arithmetic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('multiplication-in-assembly', 'Low-Level Programming', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('multiplication-in-assembly', 'Computer Organization', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('multiplication-in-assembly', 'Control Flow', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('multiplication-in-assembly', 'Project specification', 'https://eecs370.github.io/project_1_spec/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('multiplication-in-assembly', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-organization-project01m-lc2k-pipeline-simulator', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('mutation-testing', 'Mutation Testing', 'University of Michigan', 'Software Engineering', 'Winter 2025', 'Software testing project focused on mutation testing and test-suite quality.', 'software-engineering', '/projects/umich/software-engineering/mutation-testing', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-software-engineering-homework03-mutation-testing.webp', NULL, NULL, NULL, '## Overview

Software testing project focused on mutation testing and test-suite quality.

## Context

This project is listed under EECS 481 — Software Engineering.

## Technical focus

The project is categorized as Software Engineering.

Primary technologies and concepts include Python, Mutation Testing, Python AST, AST Transformations, Test Quality, and Automation.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('mutation-testing', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('mutation-testing', 'Mutation Testing', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('mutation-testing', 'Python AST', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('mutation-testing', 'AST Transformations', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('mutation-testing', 'Test Quality', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('mutation-testing', 'Automation', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('mutation-testing', 'Project specification', 'https://eecs481.org/hw3.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('mutation-testing', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-software-engineering-homework03-mutation-testing', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('network-security', 'Network Security', 'University of Michigan', 'Computer Security', 'Fall 2024', 'Network security project involving networking attacks, defenses, or protocols.', 'computer-security', '/projects/umich/computer-security/network-security', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-security-project03-network-security.webp', NULL, NULL, NULL, '## Overview

Network security project involving networking attacks, defenses, or protocols.

## Context

This project is listed under EECS 388 — Computer Security.

## Technical focus

The project is categorized as Cybersecurity.

Primary technologies and concepts include Python, Network Security, Protocol Analysis, Packet Handling, Attacks, and Defenses.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('network-security', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('network-security', 'Network Security', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('network-security', 'Protocol Analysis', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('network-security', 'Packet Handling', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('network-security', 'Attacks', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('network-security', 'Defenses', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('network-security', 'Project specification', 'https://eecs388.org/projects/networking.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('network-security', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-security-project03-network-security', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('office-hours-queue-web-app', 'Office Hours Queue', 'University of Michigan', 'Programming and Data Structures', 'Fall 2022', 'Office-hours queue web server project involving linked lists, iterators, JSON, and REST-style request handling.', 'programming-and-data-structures', '/projects/umich/programming-and-data-structures/office-hours-queue-web-app', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-programming-and-data-structures-project04-web.webp', NULL, NULL, NULL, '## Overview

Office-hours queue web server project involving linked lists, iterators, JSON, and REST-style request handling.

## Context

This project is listed under EECS 280 — Programming and Data Structures.

## Technical focus

The project is categorized as Web and Software Engineering.

Primary technologies and concepts include C++, Linked Lists, Iterators, Dynamic Memory, REST APIs, and JSON.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('office-hours-queue-web-app', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('office-hours-queue-web-app', 'Linked Lists', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('office-hours-queue-web-app', 'Iterators', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('office-hours-queue-web-app', 'Dynamic Memory', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('office-hours-queue-web-app', 'REST APIs', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('office-hours-queue-web-app', 'JSON', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('office-hours-queue-web-app', 'Project specification', 'https://eecs280staff.github.io/p4-web/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('office-hours-queue-web-app', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-programming-and-data-structures-project04-web', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('open-source-contribution', 'Open Source Contribution', 'University of Michigan', 'Software Engineering', 'Winter 2025', 'Open-source contribution project involving Signal Desktop.', 'software-engineering', '/projects/umich/software-engineering/open-source-contribution', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-software-engineering-homework06-open-source-contribution.webp', NULL, NULL, NULL, '## Overview

Open-source contribution project involving Signal Desktop.

## Context

This project is listed under EECS 481 — Software Engineering.

## Technical focus

The project is categorized as Software Engineering and Web.

Primary technologies and concepts include TypeScript, JavaScript, Electron, Open Source, Code Review, and GitHub.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('open-source-contribution', 'TypeScript', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('open-source-contribution', 'JavaScript', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('open-source-contribution', 'Electron', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('open-source-contribution', 'Open Source', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('open-source-contribution', 'Code Review', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('open-source-contribution', 'GitHub', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('open-source-contribution', 'Project specification', 'https://eecs481.org/hw6.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('open-source-contribution', 'GitHub repository', 'https://github.com/signalapp/signal-desktop', 'repository', NULL, 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('pokemon', 'Pokemon', 'University of Michigan', 'Data Structures and Algorithms', 'Winter 2023', 'Algorithms project involving graph search and optimization concepts.', 'data-structures-and-algorithms', '/projects/umich/data-structures-and-algorithms/pokemon', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-data-structures-and-algorithms-project04-pokemon.webp', NULL, NULL, NULL, '## Overview

Algorithms project involving graph search and optimization concepts.

## Context

This project is listed under EECS 281 — Data Structures and Algorithms.

## Technical focus

The project is categorized as Algorithms.

Primary technologies and concepts include C++, Graph Algorithms, Minimum Spanning Trees, Traveling Salesperson, Branch and Bound, and Optimization.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('pokemon', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('pokemon', 'Graph Algorithms', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('pokemon', 'Minimum Spanning Trees', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('pokemon', 'Traveling Salesperson', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('pokemon', 'Branch and Bound', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('pokemon', 'Optimization', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('pokemon', 'Project specification', 'https://eecs281staff.github.io/p4-pokemon/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('pokemon', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-data-structures-and-algorithms-project04-pokemon', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('priority-queues', 'Priority Queues', 'University of Michigan', 'Data Structures and Algorithms', 'Winter 2023', 'Priority queue implementation and comparison project.', 'data-structures-and-algorithms', '/projects/umich/data-structures-and-algorithms/priority-queues', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-data-structures-and-algorithms-project02b-priority-queues.webp', NULL, NULL, NULL, '## Overview

Priority queue implementation and comparison project.

## Context

This project is listed under EECS 281 — Data Structures and Algorithms.

## Technical focus

The project is categorized as Algorithms.

Primary technologies and concepts include C++, Priority Queues, Binary Heaps, Pairing Heaps, Data Structures, and Performance Analysis.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('priority-queues', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('priority-queues', 'Priority Queues', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('priority-queues', 'Binary Heaps', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('priority-queues', 'Pairing Heaps', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('priority-queues', 'Data Structures', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('priority-queues', 'Performance Analysis', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('priority-queues', 'Project specification', 'https://eecs281staff.github.io/p2b-priority-queues/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('priority-queues', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-data-structures-and-algorithms-project02b-priority-queues', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('renee', 'Renee', 'University of Michigan', 'Logic Design', 'Fall 2024', 'Digital logic design project from the Robbie/Renee sequence.', 'logic-design', '/projects/umich/logic-design/renee', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-logic-design-project03b-renee.webp', NULL, NULL, NULL, '## Overview

Digital logic design project from the Robbie/Renee sequence.

## Context

This project is listed under EECS 270 — Logic Design.

## Technical focus

Primary technologies and concepts include Verilog, Digital Logic, Finite State Machines, Datapath Design, and Testbenches.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('renee', 'Verilog', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('renee', 'Digital Logic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('renee', 'Finite State Machines', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('renee', 'Datapath Design', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('renee', 'Testbenches', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('renee', 'Project specification', 'https://www.eecs270.org/p2_renee.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('renee', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-logic-design-project03b-renee', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('ring-oscillator', 'Ring Oscillator', 'University of Michigan', 'Logic Design', 'Fall 2024', 'Digital logic timing and delay project involving a ring oscillator.', 'logic-design', '/projects/umich/logic-design/ring-oscillator', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-logic-design-project02-timing-and-delay.webp', NULL, NULL, NULL, '## Overview

Digital logic timing and delay project involving a ring oscillator.

## Context

This project is listed under EECS 270 — Logic Design.

## Technical focus

The project is categorized as Digital Logic.

Primary technologies and concepts include Verilog, Digital Logic, Ring Oscillators, Timing Analysis, and Circuit Delay.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('ring-oscillator', 'Verilog', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('ring-oscillator', 'Digital Logic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('ring-oscillator', 'Ring Oscillators', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('ring-oscillator', 'Timing Analysis', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('ring-oscillator', 'Circuit Delay', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('ring-oscillator', 'Project specification', 'https://www.eecs270.org/p4_timing_and_delay.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('ring-oscillator', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-logic-design-project02-timing-and-delay', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('robbie', 'Robbie', 'University of Michigan', 'Logic Design', 'Fall 2024', 'Digital logic design project from the Robbie/Renee sequence.', 'logic-design', '/projects/umich/logic-design/robbie', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-logic-design-project03a-robbie.webp', NULL, NULL, NULL, '## Overview

Digital logic design project from the Robbie/Renee sequence.

## Context

This project is listed under EECS 270 — Logic Design.

## Technical focus

Primary technologies and concepts include Verilog, Digital Logic, Finite State Machines, Datapath Design, and Testbenches.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('robbie', 'Verilog', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('robbie', 'Digital Logic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('robbie', 'Finite State Machines', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('robbie', 'Datapath Design', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('robbie', 'Testbenches', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('robbie', 'Project specification', 'https://www.eecs270.org/p2_robbie.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('robbie', 'GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-logic-design-project03a-robbie', 'repository', NULL, 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('selector', 'Selector', 'University of Michigan', 'Logic Design', 'Fall 2024', 'Selector/multiplexer-style digital logic project.', 'logic-design', '/projects/umich/logic-design/selector', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-logic-design-project01-selector.webp', NULL, NULL, NULL, '## Overview

Selector/multiplexer-style digital logic project.

## Context

This project is listed under EECS 270 — Logic Design.

## Technical focus

The project is categorized as Digital Logic.

Primary technologies and concepts include Verilog, Digital Logic, Multiplexers, Combinational Circuits, and Testbenches.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('selector', 'Verilog', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('selector', 'Digital Logic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('selector', 'Multiplexers', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('selector', 'Combinational Circuits', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('selector', 'Testbenches', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('selector', 'Project specification', 'https://www.eecs270.org/p1_selector.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('selector', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-logic-design-project01-selector', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('sequential-calculator', 'Sequential Calculator', 'University of Michigan', 'Logic Design', 'Fall 2024', 'Sequential logic calculator project.', 'logic-design', '/projects/umich/logic-design/sequential-calculator', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-logic-design-project07-sequential-calculator.webp', NULL, NULL, NULL, '## Overview

Sequential logic calculator project.

## Context

This project is listed under EECS 270 — Logic Design.

## Technical focus

The project is categorized as Digital Logic.

Primary technologies and concepts include Verilog, Digital Logic, Sequential Circuits, Finite State Machines, Arithmetic Circuits, and Testbenches.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sequential-calculator', 'Verilog', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sequential-calculator', 'Digital Logic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sequential-calculator', 'Sequential Circuits', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sequential-calculator', 'Finite State Machines', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sequential-calculator', 'Arithmetic Circuits', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sequential-calculator', 'Testbenches', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('sequential-calculator', 'Project specification', 'https://www.eecs270.org/p7_sequential_calculator.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('sequential-calculator', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-logic-design-project07-sequential-calculator', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('sillyql', 'SillyQL', 'University of Michigan', 'Data Structures and Algorithms', 'Winter 2023', 'Simplified SQL/database-style project.', 'data-structures-and-algorithms', '/projects/umich/data-structures-and-algorithms/sillyql', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-data-structures-and-algorithms-project03-sillyql.webp', NULL, NULL, NULL, '## Overview

Simplified SQL/database-style project.

## Context

This project is listed under EECS 281 — Data Structures and Algorithms.

## Technical focus

The project is categorized as Algorithms and Data.

Primary technologies and concepts include C++, Databases, Hash Tables, Binary Search Trees, Query Processing, and Table Joins.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sillyql', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sillyql', 'Databases', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sillyql', 'Hash Tables', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sillyql', 'Binary Search Trees', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sillyql', 'Query Processing', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('sillyql', 'Table Joins', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('sillyql', 'Project specification', 'https://eecs281staff.github.io/p3-sillyql/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('sillyql', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-data-structures-and-algorithms-project03-sillyql', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('solar-powered-emergency-beacon', 'Solar Powered Emergency Beacon', 'University of Michigan', 'Solar Energy and Wireless Systems', 'Winter 2023', 'Arduino-based solar emergency beacon prototype with GPS, Bluetooth transmission, LCD output, and power testing.', 'solar-energy-and-wireless-systems', '/projects/umich/solar-energy-and-wireless-systems/solar-powered-emergency-beacon', 'static', 0, '/images/project-card-thumbnails/umich-engr-solar-power-project-solar-powered-emergency-beacon.webp', NULL, NULL, NULL, '## Overview

Arduino-based solar emergency beacon prototype with GPS, Bluetooth transmission, LCD output, and power testing.

## Context

This project is listed under ENGR 100 — Solar Energy and Wireless Systems.

## Technical focus

The project is categorized as Embedded Systems.

Primary technologies and concepts include Arduino, C++, GPS, Bluetooth, Solar Power, and Circuit Design.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('solar-powered-emergency-beacon', 'Arduino', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('solar-powered-emergency-beacon', 'C++', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('solar-powered-emergency-beacon', 'GPS', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('solar-powered-emergency-beacon', 'Bluetooth', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('solar-powered-emergency-beacon', 'Solar Power', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('solar-powered-emergency-beacon', 'Circuit Design', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('solar-powered-emergency-beacon', 'Embedded Systems', 6);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('solar-powered-emergency-beacon', 'View final report', '/project-artifacts/engr-100/solar-powered-emergency-beacon/The-Solderers_Final-Report.pdf', 'artifact', 'PDF report describing the prototype, tests, requirements validation, tradeoffs, and recommendation.', 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('solar-powered-emergency-beacon', 'View final presentation', '/project-artifacts/engr-100/solar-powered-emergency-beacon/The-Solderers_Final-Presentation.pdf', 'artifact', 'PDF slide deck summarizing the prototype and business analysis.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('statistics-engine', 'Statistics Engine', 'University of Michigan', 'Programming and Data Structures', 'Fall 2022', 'Introductory statistics/data-processing project.', 'programming-and-data-structures', '/projects/umich/programming-and-data-structures/statistics-engine', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-programming-and-data-structures-project01-statistics.webp', NULL, NULL, NULL, '## Overview

Introductory statistics/data-processing project.

## Context

This project is listed under EECS 280 — Programming and Data Structures.

## Technical focus

The project is categorized as Data.

Primary technologies and concepts include C++, Statistics, CSV Parsing, Data Processing, and Unit Testing.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-engine', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-engine', 'Statistics', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-engine', 'CSV Parsing', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-engine', 'Data Processing', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-engine', 'Unit Testing', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('statistics-engine', 'Project specification', 'https://eecs280staff.github.io/stats/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('statistics-engine', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-programming-and-data-structures-project01-statistics', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('statistics-toolkit', 'Statistics Toolkit', 'University of Michigan', 'Data Structures and Algorithms', 'Winter 2023', 'Statistics warmup/project for data structures and algorithms.', 'data-structures-and-algorithms', '/projects/umich/data-structures-and-algorithms/statistics-toolkit', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-data-structures-and-algorithms-project00-statistics.webp', NULL, NULL, NULL, '## Overview

Statistics warmup/project for data structures and algorithms.

## Context

This project is listed under EECS 281 — Data Structures and Algorithms.

## Technical focus

The project is categorized as Algorithms and Data.

Primary technologies and concepts include C++, Statistics, Data Processing, Algorithm Analysis, and Command-Line Interfaces.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-toolkit', 'C++', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-toolkit', 'Statistics', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-toolkit', 'Data Processing', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-toolkit', 'Algorithm Analysis', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('statistics-toolkit', 'Command-Line Interfaces', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('statistics-toolkit', 'Project specification', 'https://eecs281staff.github.io/p0-statistics/', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('statistics-toolkit', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-data-structures-and-algorithms-project00-statistics', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('test-automation', 'Test Automation', 'University of Michigan', 'Software Engineering', 'Winter 2025', 'Software engineering project focused on automated testing.', 'software-engineering', '/projects/umich/software-engineering/test-automation', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-software-engineering-homework02-test-automation.webp', NULL, NULL, NULL, '## Overview

Software engineering project focused on automated testing.

## Context

This project is listed under EECS 481 — Software Engineering.

## Technical focus

The project is categorized as Software Engineering.

Primary technologies and concepts include Java, JUnit, Randoop, Test Automation, Regression Testing, and Coverage Analysis.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-automation', 'Java', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-automation', 'JUnit', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-automation', 'Randoop', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-automation', 'Test Automation', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-automation', 'Regression Testing', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-automation', 'Coverage Analysis', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('test-automation', 'Project specification', 'https://eecs481.org/hw2.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('test-automation', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-software-engineering-homework02-test-automation', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('test-coverage', 'Test Coverage', 'University of Michigan', 'Software Engineering', 'Winter 2025', 'Software engineering project focused on measuring and improving test coverage.', 'software-engineering', '/projects/umich/software-engineering/test-coverage', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-software-engineering-homework01-test-coverage.webp', NULL, NULL, NULL, '## Overview

Software engineering project focused on measuring and improving test coverage.

## Context

This project is listed under EECS 481 — Software Engineering.

## Technical focus

The project is categorized as Software Engineering.

Primary technologies and concepts include Python, C, Java, Test Coverage, Branch Coverage, and Coverage Tools.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-coverage', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-coverage', 'C', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-coverage', 'Java', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-coverage', 'Test Coverage', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-coverage', 'Branch Coverage', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('test-coverage', 'Coverage Tools', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('test-coverage', 'Project specification', 'https://eecs481.org/hw1.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('test-coverage', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-software-engineering-homework01-test-coverage', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('traffic-light-controller', 'Traffic Light Controller', 'University of Michigan', 'Logic Design', 'Fall 2024', 'Finite-state-machine-style traffic light controller project.', 'logic-design', '/projects/umich/logic-design/traffic-light-controller', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-logic-design-project06-traffic-light-controller.webp', NULL, NULL, NULL, '## Overview

Finite-state-machine-style traffic light controller project.

## Context

This project is listed under EECS 270 — Logic Design.

## Technical focus

The project is categorized as Digital Logic.

Primary technologies and concepts include Verilog, Digital Logic, Finite State Machines, Control Logic, and Testbenches.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('traffic-light-controller', 'Verilog', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('traffic-light-controller', 'Digital Logic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('traffic-light-controller', 'Finite State Machines', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('traffic-light-controller', 'Control Logic', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('traffic-light-controller', 'Testbenches', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('traffic-light-controller', 'Project specification', 'https://www.eecs270.org/p6_tlc.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('traffic-light-controller', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-logic-design-project06-traffic-light-controller', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('up-down-counter', 'Up-Down Counter', 'University of Michigan', 'Logic Design', 'Fall 2024', 'Sequential counter circuit that counts up and down.', 'logic-design', '/projects/umich/logic-design/up-down-counter', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-logic-design-project05-up-down-counter.webp', NULL, NULL, NULL, '## Overview

Sequential counter circuit that counts up and down.

## Context

This project is listed under EECS 270 — Logic Design.

## Technical focus

The project is categorized as Digital Logic.

Primary technologies and concepts include Verilog, Digital Logic, Counters, Sequential Circuits, Clocked Logic, and Testbenches.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('up-down-counter', 'Verilog', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('up-down-counter', 'Digital Logic', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('up-down-counter', 'Counters', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('up-down-counter', 'Sequential Circuits', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('up-down-counter', 'Clocked Logic', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('up-down-counter', 'Testbenches', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('up-down-counter', 'Project specification', 'https://www.eecs270.org/p5_up_down_counter.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('up-down-counter', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-logic-design-project05-up-down-counter', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('web-security', 'Web Security', 'University of Michigan', 'Computer Security', 'Fall 2024', 'Web security project involving common web vulnerabilities and defenses.', 'computer-security', '/projects/umich/computer-security/web-security', 'dynamic', 0, '/images/project-card-thumbnails/umich-eecs-computer-security-project02-web-security.webp', NULL, NULL, NULL, '## Overview

Web security project involving common web vulnerabilities and defenses.

## Context

This project is listed under EECS 388 — Computer Security.

## Technical focus

Primary technologies and concepts include JavaScript, Python, SQL, Web Security, Cross-Site Scripting, and SQL Injection.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('web-security', 'JavaScript', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('web-security', 'Python', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('web-security', 'SQL', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('web-security', 'Web Security', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('web-security', 'Cross-Site Scripting', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('web-security', 'SQL Injection', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('web-security', 'Project specification', 'https://eecs388.org/projects/web.html', 'specification', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('web-security', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/umich-eecs-computer-security-project02-web-security', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 1);



INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('secure-ai-gateway', 'Secure AI Gateway', 'Personal', 'Open Source', 'Summer 2026', 'Security-focused OpenAI-compatible LLM gateway with centralized policy enforcement, distributed controls, observability, and hardened deployment and release verification.', 'open-source', '/projects/personal/open-source/secure-ai-gateway', 'dynamic', 1, '/images/project-card-thumbnails/secure-ai-gateway.webp', 'Secure AI Gateway project thumbnail with shield and gateway motif', 'Secure AI Gateway', '#7aa2f7', '## Overview

Security-focused control plane and OpenAI-compatible proxy for LLM applications.

## Context

This project is listed under Personal — Open Source.

## Technical focus

Primary technologies and concepts include Python, FastAPI, PostgreSQL, Redis, Docker, Kubernetes, Terraform, OpenTelemetry, Prometheus, policy enforcement, and software supply-chain security.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'FastAPI', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'PostgreSQL', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'Redis', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'Docker', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'Kubernetes', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'Terraform', 6);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'OpenTelemetry', 7);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('secure-ai-gateway', 'Prometheus', 8);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('secure-ai-gateway', 'GitHub repository', 'https://github.com/joshuabisdorf/secure-ai-gateway', 'repository', NULL, 0);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('secure-ai-gateway', 'v1.0.1 release notes', 'https://github.com/joshuabisdorf/secure-ai-gateway/releases/tag/v1.0.1', 'resource', NULL, 1);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('secure-ai-gateway', 'Architecture review', 'https://github.com/joshuabisdorf/secure-ai-gateway/blob/v1.0.1/docs/architecture.md', 'resource', NULL, 2);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('secure-ai-gateway', 'v1.0.0 historical release', 'https://github.com/joshuabisdorf/secure-ai-gateway/releases/tag/v1.0.0', 'resource', 'Initial stable release, retained for comparison.', 3);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('virtualization-vmm', 'Virtual Machine Monitor', 'University of Texas at Austin', 'Virtualization', 'Fall 2026', 'Unicorn-backed x86-64 virtual machine monitor with guest RAM, MMIO devices, boot loading, fault handling, and paravirtualized logging.', 'virtualization', '/projects/mscso/virtualization/virtualization-vmm', 'dynamic', 0, '/images/project-card-thumbnails/utexas-mscso-virtualization-project01-virtual-machine-monitor.webp', 'Virtual Machine Monitor project thumbnail', 'Virtual Machine Monitor', '#8ab4ff', '## Overview: A low-level virtualization project implementing a virtual machine monitor and its supporting guest, runner, emulator, and test components.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-vmm', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-vmm', 'Virtualization', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-vmm', 'Emulation', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-vmm', 'Operating Systems', 3);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('virtualization-vmm', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/utexas-mscso-virtualization-project01-virtual-machine-monitor', 'repository', 'Private coursework repository; access is restricted and cannot be provided.', 0);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('virtualization-containers', 'Container Runtime', 'University of Texas at Austin', 'Virtualization', 'Fall 2026', 'Minimal Linux container runtime combining namespaces, root filesystem construction, veth networking, capability dropping, seccomp, and PID 1 lifecycle management.', 'virtualization', '/projects/mscso/virtualization/virtualization-containers', 'dynamic', 0, '/images/project-card-thumbnails/utexas-mscso-virtualization-project02-container-runtime.webp', 'Container Runtime project thumbnail', 'Container Runtime', '#8ab4ff', '## Overview: A systems project exploring container runtime behavior through isolated processes, runtime support, networking, root filesystem setup, and automated tests.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-containers', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-containers', 'Linux Containers', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-containers', 'Namespaces', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-containers', 'Shell', 3);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('virtualization-containers', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/utexas-mscso-virtualization-project02-container-runtime', 'repository', 'Private coursework repository; access is restricted and cannot be provided.', 0);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('virtualization-unikernel', 'Unikernel Runtime', 'University of Texas at Austin', 'Virtualization', 'Fall 2026', 'Unikraft application and QEMU deployment tool that packages the shared runner into a unikernel and manages readiness, state, logs, and benchmarks.', 'virtualization', '/projects/mscso/virtualization/virtualization-unikernel', 'dynamic', 0, '/images/project-card-thumbnails/utexas-mscso-virtualization-project03-unikernel-runtime.webp', 'Unikernel Runtime project thumbnail', 'Unikernel Runtime', '#8ab4ff', '## Overview: A unikernel project covering application configuration, library operating system integration, deployment, and runtime observation.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-unikernel', 'C', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-unikernel', 'Unikraft', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-unikernel', 'Python', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-unikernel', 'Library Operating Systems', 3);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('virtualization-unikernel', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/utexas-mscso-virtualization-project03-unikernel-runtime', 'repository', 'Private coursework repository; access is restricted and cannot be provided.', 0);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('virtualization-serverless', 'Serverless Platform', 'University of Texas at Austin', 'Virtualization', 'Fall 2026', 'Python serverless control plane that persists functions, health-checks TCP runners, schedules concurrent invocations, exposes metrics, and autoscaling backends.', 'virtualization', '/projects/mscso/virtualization/virtualization-serverless', 'dynamic', 0, '/images/project-card-thumbnails/utexas-mscso-virtualization-project04-serverless-platform.webp', 'Serverless Platform project thumbnail', 'Serverless Platform', '#8ab4ff', '## Overview: A serverless systems project focused on function execution, platform orchestration, containerized setup, and repeatable integration tests.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-serverless', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-serverless', 'Docker', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-serverless', 'C', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-serverless', 'Serverless Computing', 3);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('virtualization-serverless', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/utexas-mscso-virtualization-project04-serverless-platform', 'repository', 'Private coursework repository; access is restricted and cannot be provided.', 0);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('deep-learning-homework01', 'WeatherWise: Nearest-Neighbor Forecasting', 'University of Texas at Austin', 'Deep Learning', 'Fall 2026', 'PyTorch foundations project combining TorchScript-compatible tensor operations, nearest-neighbor classification, and Austin temperature forecasting.', 'deep-learning', '/projects/mscso/deep-learning/deep-learning-homework01', 'dynamic', 0, '/images/project-card-thumbnails/utexas-mscso-deep-learning-homework01-pytorch-basics-nearest-neighbor-weather-forecasting.webp', 'Deep Learning Homework 1 project thumbnail', 'PyTorch Basics, Nearest Neighbor, and Weather Forecasting', '#8ab4ff', '## Overview: A first deep learning homework covering PyTorch tensor operations, a nearest neighbor classifier, and a simple weather forecasting model.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework01', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework01', 'PyTorch', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework01', 'Tensor Operations', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework01', 'Nearest Neighbor Classification', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework01', 'Weather Forecasting', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('deep-learning-homework01', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/utexas-mscso-deep-learning-homework01-pytorch-basics-nearest-neighbor-weather-forecasting', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 0);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('deep-learning-homework02', 'SuperTuxKart Image Classification', 'University of Texas at Austin', 'Deep Learning', 'Fall 2026', 'Progressive PyTorch image-classification study on six SuperTuxKart object classes, from a linear baseline through deep and residual MLPs.', 'deep-learning', '/projects/mscso/deep-learning/deep-learning-homework02', 'dynamic', 0, '/images/project-card-thumbnails/utexas-mscso-deep-learning-homework02-supertuxkart-image-classification.webp', 'Deep Learning Homework 2 project thumbnail', 'SuperTuxKart Image Classification', '#8ab4ff', '## Overview: A deep learning homework focused on training progressively stronger neural networks to classify objects in the SuperTuxKart image dataset.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework02', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework02', 'PyTorch', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework02', 'Multilayer Perceptrons', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework02', 'Residual Connections', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework02', 'TensorBoard', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('deep-learning-homework02', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/utexas-mscso-deep-learning-homework02-supertuxkart-image-classification', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 0);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('deep-learning-homework03', 'Convolutional Vision and Road Detection', 'University of Texas at Austin', 'Deep Learning', 'Fall 2026', 'Multi-task SuperTuxKart vision system combining CNN classification with lane-boundary segmentation and per-pixel depth estimation.', 'deep-learning', '/projects/mscso/deep-learning/deep-learning-homework03', 'dynamic', 0, '/images/project-card-thumbnails/utexas-mscso-deep-learning-homework03-convolutional-vision-road-detection.webp', 'Deep Learning Homework 3 project thumbnail', 'Convolutional Vision and Road Detection', '#8ab4ff', '## Overview: A convolutional vision homework that extends image classification into semantic segmentation, depth estimation, and lane-boundary road detection.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework03', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework03', 'PyTorch', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework03', 'Convolutional Neural Networks', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework03', 'Semantic Segmentation', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework03', 'Depth Estimation', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework03', 'Road Detection', 5);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('deep-learning-homework03', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/utexas-mscso-deep-learning-homework03-convolutional-vision-road-detection', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 0);

INSERT INTO projects (id, title, organization, classification, season, summary, detail_slug, detail_path, detail_mode, featured, image_src, image_alt, image_label, image_accent, body_markdown) VALUES ('deep-learning-homework04', 'Transformer and CNN Driving Planners', 'University of Texas at Austin', 'Deep Learning', 'Fall 2026', 'Three SuperTuxKart waypoint planners comparing lane-geometry MLPs, learned-query Transformers, and end-to-end residual CNN prediction.', 'deep-learning', '/projects/mscso/deep-learning/deep-learning-homework04', 'dynamic', 0, '/images/project-card-thumbnails/utexas-mscso-deep-learning-homework04-supertuxkart-transformer-cnn-planners.webp', 'Deep Learning Homework 4 project thumbnail', 'Transformer and CNN Driving Planners', '#8ab4ff', '## Overview: A learned-driving homework that predicts vehicle waypoints from lane boundaries and images using MLP, Transformer, and CNN planners.');
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework04', 'Python', 0);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework04', 'PyTorch', 1);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework04', 'Transformers', 2);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework04', 'Convolutional Neural Networks', 3);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework04', 'Waypoint Prediction', 4);
INSERT INTO project_resources (project_id, label, href, kind, note, position) VALUES ('deep-learning-homework04', 'School-restricted GitHub repository', 'https://github.com/joshuabisdorf/utexas-mscso-deep-learning-homework04-supertuxkart-transformer-cnn-planners', 'repository', 'Private coursework repository; access is restricted. Contact me for more details.', 0);

INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-vmm', 'Unicorn Engine', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-vmm', 'x86-64', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-vmm', 'MMIO', 6);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-vmm', 'Paravirtualization', 7);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-containers', 'User and PID Namespaces', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-containers', 'pivot_root', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-containers', 'seccomp', 6);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-containers', 'veth Networking', 7);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-unikernel', 'QEMU', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-unikernel', 'TCP Health Checks', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-serverless', 'HTTP APIs', 4);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-serverless', 'Concurrency Control', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-serverless', 'Health Checks', 6);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('virtualization-serverless', 'Autoscaling', 7);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework02', 'Deep Neural Networks', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework02', 'Image Classification', 6);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework03', 'U-Net', 6);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework03', 'mIoU', 7);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework04', 'Cross-Attention', 5);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework04', 'Waypoint Regression', 6);
INSERT INTO project_technologies (project_id, technology, position) VALUES ('deep-learning-homework04', 'Computer Vision', 7);
