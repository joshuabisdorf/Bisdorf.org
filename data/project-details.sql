-- Project detail page copy and sections.
-- This file stores custom content that used to live in hand-written Astro project pages.

DROP TABLE IF EXISTS project_embedded_videos;
DROP TABLE IF EXISTS project_extra_sections;
DROP TABLE IF EXISTS project_extra_details;
DROP TABLE IF EXISTS project_highlights;
DROP TABLE IF EXISTS project_page_copy;

CREATE TABLE project_page_copy (
  project_id TEXT PRIMARY KEY NOT NULL,
  overview TEXT,
  what_built TEXT,
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

CREATE TABLE project_highlights (
  project_id TEXT NOT NULL,
  body TEXT NOT NULL,
  position INTEGER NOT NULL,
  PRIMARY KEY (project_id, position),
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

CREATE TABLE project_extra_details (
  project_id TEXT NOT NULL,
  label TEXT NOT NULL,
  value TEXT NOT NULL,
  position INTEGER NOT NULL,
  PRIMARY KEY (project_id, position),
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

CREATE TABLE project_extra_sections (
  project_id TEXT NOT NULL,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  position INTEGER NOT NULL,
  PRIMARY KEY (project_id, position),
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

CREATE TABLE project_embedded_videos (
  project_id TEXT NOT NULL,
  title TEXT NOT NULL,
  src TEXT NOT NULL,
  position INTEGER NOT NULL,
  PRIMARY KEY (project_id, position),
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('a-new-heap', 'A New Heap was a two-part data structures project centered on priority queues. The first part used priority queues in a stream-driven simulation, while the second part focused on implementing and reasoning about custom priority queue structures.', 'I implemented a simulation that processed deployment data as a stream, maintained the correct priority ordering for each side of each simulated planet, and produced optional summaries depending on runtime flags. The project also included custom priority queue work, emphasizing how implementation choices affect correctness and performance.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('a-new-heap', 'Built a priority-queue-driven simulation around streamed deployment data.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('a-new-heap', 'Supported multiple output modes, including battle summaries, running medians, general evaluations, and watcher-style analysis.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('a-new-heap', 'Implemented and compared custom priority queue structures for ordering and retrieval tradeoffs.', 2);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('a2-go', 'A2-GO! was an extended reality project built in EECS 440. The project explored how physical location, movement, and digital interaction can combine into an augmented reality game experience.', 'I built a location-based augmented reality game concept in Unity, focusing on how players could move through physical space while interacting with digital game elements. The project emphasized XR prototyping, spatial interaction design, and communicating the design through a course portfolio.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('a2-go', 'Built a Unity-based augmented reality project around location-aware interaction.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('a2-go', 'Connected physical movement and place-based context with digital gameplay concepts.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('a2-go', 'Documented the project through a course portfolio created for EECS 440.', 2);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('advanced-lc2k-assembler', 'Advanced LC2K Assembler was a computer organization project focused on producing object-file output for the later linking stage. The project connected assembly translation with symbol and relocation metadata.', 'I built the assembler portion of the LC2K assembly and linking workflow. The project translated LC2K assembly into a structured object-file format while preserving the metadata needed by the linker and enforcing assembler-level validation rules.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('advanced-lc2k-assembler', 'Generated intermediate object files from LC2K assembly input.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('advanced-lc2k-assembler', 'Handled text, data, symbol, and relocation sections.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('advanced-lc2k-assembler', 'Added validation around labels, opcodes, register operands, and offset fields while preserving strict output formatting.', 2);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('application-security-exploits', 'Application Security Exploits was a security project about understanding how memory-safety bugs can affect native software. The work centered on analyzing intentionally vulnerable programs in a controlled environment and learning how low-level program behavior connects to real security risk.', 'I completed a set of application-security exercises focused on vulnerability analysis, low-level debugging, and secure-systems reasoning. The public page intentionally stays high level and does not include coursework solution details.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('application-security-exploits', 'Analyzed vulnerable native programs in a controlled virtual-machine environment.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('application-security-exploits', 'Used debugger-driven investigation and architecture-level reasoning to understand control-flow weaknesses.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('application-security-exploits', 'Documented application-security concepts at a high level while keeping implementation details private.', 2);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('back-to-the-ship', 'This algorithms project focused on navigating a three-dimensional maze and reconstructing a valid route. The work emphasized search strategy selection, careful map representation, and clear output formatting.', 'I implemented a route-finding program that read map input, searched through the state space, and reported the discovered route in the requested format. The core work was representing movement across levels and switching cleanly between depth-first and breadth-first behavior.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('back-to-the-ship', 'Modeled a multi-level maze from either map-style or coordinate-list input.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('back-to-the-ship', 'Supported both stack-based depth-first search and queue-based breadth-first search routing.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('back-to-the-ship', 'Produced route output in multiple formats while handling command-line options and validation.', 2);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('bisdorf-org', 'Bisdorf.org is my personal portfolio website. I built it as a lightweight, maintainable site for sharing my background, technical projects, resume, and professional links. The site is built with Astro, uses TypeScript and CSS for structure and styling, and is deployed to a custom domain.', 'I built a custom portfolio site focused on clarity, fast static delivery, and maintainable content. The project includes the public website structure, shared layout system, project showcase, resume support, and deployment configuration behind the live domain.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('bisdorf-org', 'Built a responsive portfolio site to present experience, education, projects, resume, and contact links.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('bisdorf-org', 'Structured the site around reusable Astro layouts and static project data for maintainable content updates.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('bisdorf-org', 'Added resume rendering, direct resume download, project showcase pages, contact links, and search indexing support.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('bisdorf-org', 'Configured the site for production deployment with a custom domain.', 3);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('detecting-dirty-dish-culprits', 'This project explored whether security-camera footage from a shared kitchen could be used to identify moments when someone placed dishes in the sink or drying rack without properly washing them. Rather than detecting dishes directly, the model focused on the person in frame because the camera angle often obscured the dishes themselves.', 'The system combines object detection with a temporal post-processing step. A YOLOv8 detector classifies people in video frames as washing or walking, and a continuity detector tracks whether a detected washing interval is long enough to avoid being flagged as a likely dirty-dish drop-off.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('detecting-dirty-dish-culprits', 'Built a person-centric computer vision pipeline that outputs timestamps where someone likely leaves dirty dishes without washing them.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('detecting-dirty-dish-culprits', 'Annotated kitchen footage with washer and walker classes, then trained a YOLOv8-based detector using transfer learning.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('detecting-dirty-dish-culprits', 'Added continuity logic on top of frame-by-frame detections to flag short washing intervals for human review.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('detecting-dirty-dish-culprits', 'Evaluated the model with a 70/20/10 train-validation-test split and achieved a final mAP50 score of 0.96.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('detecting-dirty-dish-culprits', 'Collaborator', 'Kevin Yin', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('solar-powered-emergency-beacon', 'The Solderers designed and tested a proof-of-concept emergency beacon for hikers in remote areas. The prototype requested GPS data, displayed coordinates to the user, and transmitted location information to a receiving station while using a solar panel and battery for power.', 'The first prototype centered on an Arduino connected to a GPS module, Bluetooth module, LCD display, buttons, a solar charging circuit, and a rechargeable battery. Testing showed that the prototype could display coordinates, transmit data over Bluetooth, and operate from stored power, while also revealing practical limits around solar charge time, satellite-transmission requirements, and commercial feasibility.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('solar-powered-emergency-beacon', 'Built a solar-powered emergency beacon prototype around an Arduino microcontroller.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('solar-powered-emergency-beacon', 'Integrated a NEO-6M GPS module, HC-05 Bluetooth module, LCD display, solar panel, Sunny Buddy charger, and rechargeable battery.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('solar-powered-emergency-beacon', 'Tested GPS accuracy, Bluetooth transmission range, display behavior, solar output, battery charge time, and battery life.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('solar-powered-emergency-beacon', 'Analyzed design tradeoffs for future COSPAS-SARSAT integration, including power requirements, weight, cost, and weatherproofing.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('solar-powered-emergency-beacon', 'Team', 'The Solderers', 0);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('solar-powered-emergency-beacon', 'Results', 'The prototype met most first-stage requirements: it displayed GPS data, transmitted over Bluetooth beyond the target range, and ran all primary components. The final analysis concluded that the concept was technically promising as a prototype, but not yet commercially practical with the evaluated battery, solar, weight, and COSPAS-SARSAT power constraints.', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'This EECS 475 project examined how cryptographic primitives make blockchains possible, how Bitcoin and Monero make different security and privacy tradeoffs, and how non-cryptographic weaknesses can still lead to theft, fraud, and user harm.', 'The project combined technical explanation with security analysis. It started with the cryptographic foundations behind blockchain, then moved into Bitcoin transaction structure, Monero privacy systems, attempts to undermine Monero anonymity, and a case study of the Save the Kids token collapse as an example of how human incentives and weak surrounding systems can defeat otherwise strong cryptography.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Explained blockchain fundamentals through hash functions, elliptic curve cryptography, blocks, proof of work, and consensus.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Compared Bitcoin’s transparent transaction model with Monero’s privacy-focused design.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Analyzed Monero privacy mechanisms including ring signatures, RingCT, stealth addresses, and Dandelion++.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Connected cryptographic guarantees to real-world failures through pseudonymity, exchange leaks, irreversible transactions, and the Save the Kids case study.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Format', 'Research paper, presentation, and video', 0);
INSERT INTO project_embedded_videos (project_id, title, src, position) VALUES ('decrypting-blockchain-the-art-of-the-steal', 'Final project video', 'https://www.youtube.com/embed/l5QoU5vnb30', 0);


INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('secure-ai-gateway', 'Secure AI Gateway is a security-focused control plane and OpenAI-compatible proxy for LLM applications. I built it to keep security policy outside the model and to make authentication, authorization, rate limiting, usage controls, PII handling, prompt-injection controls, tool authorization, auditing, and observability enforceable at a trusted boundary.', 'I designed and implemented the gateway as a production-style security boundary around model traffic. The system combines gateway-issued API keys, PostgreSQL-backed identity and usage state, Redis-backed distributed rate limiting and one-time execution claims, model and tool authorization, PII and prompt-injection policy, metadata-only telemetry, container and Kubernetes hardening, and release verification. I also built deterministic adversarial, resilience, concurrency, performance, and supply-chain checks so the security claims are continuously testable.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('secure-ai-gateway', 'Built an OpenAI-compatible FastAPI gateway that separates authentication from model, usage, PII, prompt-injection, tool, and execution authorization decisions.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('secure-ai-gateway', 'Made PostgreSQL authoritative for client identity and persistent usage while Redis provides distributed rate-limit state and one-time execution-ticket replay protection.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('secure-ai-gateway', 'Added structured and semantic PII controls, prompt-injection audit and deny modes, least-privilege tool exposure, and execution-time re-authorization.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('secure-ai-gateway', 'Hardened the deployment with non-root containers, restricted Kubernetes Pod Security, default-deny NetworkPolicies, resource limits, probes, and disruption controls.', 3);
INSERT INTO project_highlights (project_id, body, position) VALUES ('secure-ai-gateway', 'Published v1.0.1 with updated Python and security dependencies, an immutable GHCR image, SBOM and provenance attestations, CodeQL and container scanning, and verified public image pulls.', 4);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('secure-ai-gateway', 'Release', 'v1.0.1 (October 2026)', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('secure-ai-gateway', 'Interface', 'OpenAI-compatible chat completions gateway', 1);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('secure-ai-gateway', 'Security Model', 'Model input, model output, and model-proposed tool calls are treated as untrusted. Security policy is enforced outside the model, and security-critical shared state remains authoritative across replicas. Tool execution requires a short-lived signed ticket plus an independent execution-time authorization check.', 0);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('secure-ai-gateway', 'Verification', 'The repository includes deterministic security regression tests, prompt-injection and semantic-PII benchmarks, dependency-failure injection, two-replica concurrency and failover checks, bounded performance tests, live Kubernetes policy validation, Terraform validation, CodeQL, container scanning, repository preflight, and release artifact verification.', 1);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('secure-ai-gateway', 'v1.0.1 Maintenance Release', 'The October 2026 patch release updates the Python 3.14 runtime, operating-system and locked security dependencies, and supply-chain tooling. Python documentation uses native Sphinx and reStructuredText docstrings in place of the earlier RMEIO format. No intentional breaking API or policy changes were introduced; the tagged container, immutable digest, SBOM, provenance attestations, and anonymous image pulls were verified.', 2);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('virtualization-vmm', 'I implemented a software-emulated x86-64 machine around Unicorn Engine. The monitor allocates 16 MiB of guest RAM, loads flat binaries, initializes the guest stack and boot-info pointer, maps serial and poweroff controls, and stops cleanly on unmapped-memory faults.', 'I built the VMM lifecycle in C: machine creation, guest-binary loading, boot-parameter injection, emulation, guest-to-host address translation, and teardown. I also implemented the paravirtual logging device, which validates guest buffers and exposes LOG, FLUSH, and STAT commands to the guest.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-vmm', 'Built an x86-64 guest environment with Unicorn-backed CPU emulation, mapped RAM, a defined stack, and a flat-binary boot path.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-vmm', 'Implemented MMIO serial output and a poweroff register that converts guest events into host-visible output and exit status.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-vmm', 'Implemented a VLG1 paravirtual logging device with severity levels, bounded message validation, sequence numbers, flushing, and guest-written statistics.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-vmm', 'Added fault handling and range-checked guest-physical-to-host translation so invalid guest memory stops the VM without crashing the host.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-vmm', 'Emulation engine', 'Unicorn Engine', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-vmm', 'Guest architecture', 'x86-64 without paging', 1);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-vmm', 'Validation', 'C test harness with guest programs and expected logs', 2);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('virtualization-vmm', 'System Design', 'The project separates the VMM core, guest-side logging library, host log store, MMIO devices, and a network-capable function runner. That separation makes the same runner protocol reusable across the later container, unikernel, and serverless projects.', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('virtualization-containers', 'I built a minimal Linux container runtime in C that assembles isolation, filesystem, networking, and process-restriction primitives into one launch path. The runtime creates user, PID, mount, UTS, and network namespaces before starting the requested workload.', 'The runtime maps container UID and GID zero to the invoking user, configures loopback and optional veth networking, makes the root filesystem read-only, mounts writable /tmp and /dev tmpfs filesystems, binds /dev/null and /dev/zero, mounts /proc, and pivots into the new root. It then drops capabilities, sets no-new-privileges, installs a seccomp filter, and reaps the container workload as PID 1.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-containers', 'Created user, PID, mount, UTS, and network namespaces with synchronized UID/GID maps.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-containers', 'Configured loopback and optional veth networking, including an interface address, netmask, and default route.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-containers', 'Built a read-only root filesystem with private mounts, tmpfs-backed /tmp and /dev, bound device nodes, /proc, and pivot_root.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-containers', 'Reduced post-start privileges with capability dropping, PR_SET_NO_NEW_PRIVS, and architecture-aware seccomp rules that deny dangerous syscalls.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-containers', 'Isolation primitives', 'Linux namespaces, mount isolation, pivot_root', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-containers', 'Security boundary', 'Capabilities, no-new-privileges, seccomp', 1);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-containers', 'Networking', 'Loopback and optional veth configuration', 2);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('virtualization-containers', 'Runtime Order', 'The startup order is intentional: namespace and identity setup happen before filesystem changes, /proc is mounted before pivot_root, and privilege reduction is performed only after the container has finished the operations that require setup capabilities.', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('virtualization-unikernel', 'I packaged the course function runner as a Unikraft unikernel and built the deployment tooling around its QEMU image. The project shows how the same TCP runner protocol can move from a normal POSIX process into a specialized library operating system.', 'I configured the Unikraft application and a custom libukstats component, built architecture-specific images, launched them under QEMU, forwarded host ports to the runner, waited for readiness with PING, and persisted instance state for list, stop, and benchmark commands.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-unikernel', 'Configured a Unikraft application and library operating system components around the shared function runner.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-unikernel', 'Implemented a stateful deployment CLI with build, deploy, list, stop, and benchmark workflows.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-unikernel', 'Managed QEMU instances with architecture-aware arguments, reserved host ports, console logs, and persisted JSON state.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-unikernel', 'Used readiness probes against the runner protocol instead of treating process creation alone as successful deployment.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-unikernel', 'Library OS', 'Unikraft', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-unikernel', 'Runtime', 'QEMU with x86-64 and arm64 support', 1);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-unikernel', 'Operations', 'Build, deploy, readiness, state, stop, benchmark', 2);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('virtualization-unikernel', 'Deployment Model', 'Each instance is represented by a QEMU process, a host port forwarded to the runner inside the unikernel, and a console log. The deployment tool treats PING as the readiness contract and removes dead instances from its persisted state.', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('virtualization-serverless', 'I built a Python serverless control plane that sits in front of multiple TCP function-runner backends. It exposes HTTP endpoints for deployment, invocation, health, backend inspection, metrics, and replica scaling while keeping backend failures and concurrency limits behind one API.', 'The platform persists named function deployments, probes each backend with PING and FUNCS, routes work to the least-loaded compatible backend, applies per-backend concurrency caps and invocation deadlines, retries unreachable backends, records latency and error metrics, and optionally starts or retires dynamic backends.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-serverless', 'Implemented HTTP endpoints for function registration, lookup, invocation, health checks, backend status, metrics, and scaling.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-serverless', 'Added persistent function registry storage with duplicate-deployment handling and atomic replacement of the registry file.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-serverless', 'Built health-aware scheduling that selects compatible backends by outstanding work and historical invocation count.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('virtualization-serverless', 'Added deadlines, failure classification, per-backend limits, latency metrics, and autoscaling after shed load or sustained idle time.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-serverless', 'Control plane', 'Python HTTP service with ThreadingHTTPServer', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-serverless', 'Backend protocol', 'PING, FUNCS, and RUN over line-oriented TCP', 1);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('virtualization-serverless', 'Concurrency', 'Four outstanding requests per backend by default', 2);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('virtualization-serverless', 'Platform Behavior', 'The platform distinguishes an unavailable backend from a backend that accepted a request but timed out. It can retry connection failures on another backend, while surfacing execution timeouts separately and exposing the resulting counters through /metrics.', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('deep-learning-homework01', 'I built a compact PyTorch pipeline that moves from tensor fundamentals to two small learning systems: a nearest-neighbor classifier and a temperature forecaster trained from Austin weather measurements.', 'The implementation re-creates tensor operations using only PyTorch and TorchScript-compatible expressions, preprocesses feature and label tensors for nearest-neighbor lookup, and trains a simple linear temperature model over sequential day features.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework01', 'Implemented 12+ tensor operations with PyTorch-only expressions under strict TorchScript-style constraints.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework01', 'Built nearest-neighbor data preparation, distance computation, top-k selection, and label lookup without relying on NumPy.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework01', 'Created an Austin temperature forecasting interface that converts day indices into model inputs and returns predicted temperatures.', 2);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework01', 'Framework', 'PyTorch with TorchScript-compatible operations', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework01', 'Data', 'Austin, Texas daily temperature measurements', 1);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework01', 'Execution', 'CPU-friendly; no GPU required', 2);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('deep-learning-homework01', 'From Tensors to Models', 'The homework deliberately builds the foundations in sequence: tensor manipulation first, vectorized nearest-neighbor reasoning second, and a learned forecasting interface last. That progression makes the data movement and shape discipline visible before introducing larger neural networks.', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('deep-learning-homework02', 'I trained a sequence of PyTorch image classifiers to recognize six SuperTuxKart object classes: background, kart, pickup, nitro, bomb, and projectile. The assignment turns the same 64x64 RGB input into progressively more expressive models.', 'I implemented cross-entropy classification, a linear baseline, a one-hidden-layer MLP, a deeper four-layer MLP, and a residual MLP with repeated skip additions. The training pipeline uses Adam, deterministic seeds, validation-based checkpoint selection, and TensorBoard logging for loss and accuracy.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework02', 'Built a six-class SuperTuxKart classifier over normalized 64x64 RGB images.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework02', 'Compared a flattened linear model, shallow MLP, deep MLP, and residual MLP to show the effect of capacity and skip connections.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework02', 'Added model-size limits, deterministic training, best-validation checkpointing, and GPU/MPS/CPU device selection.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework02', 'Logged per-step training loss and per-epoch training and validation accuracy with TensorBoard.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework02', 'Dataset', 'SuperTuxKart classification images with six object classes', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework02', 'Model progression', 'Linear, MLP, deep MLP, and residual MLP', 1);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework02', 'Experiment tracking', 'TensorBoard loss and accuracy logging', 2);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('deep-learning-homework02', 'Model Comparison', 'The project makes architecture progression the central experiment: the linear classifier establishes a baseline, the MLP adds nonlinearity, the deep model increases representational depth, and the residual model tests whether skip connections make deeper optimization more effective.', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('deep-learning-homework03', 'I extended SuperTuxKart vision from image classification to road understanding. The project trains one convolutional classifier and a U-Net-style detector that predicts both three-class lane-boundary masks and normalized depth for each drive image.', 'I built a normalized CNN classifier and a multi-scale encoder-decoder with convolutional blocks, max pooling, transposed convolutions, skip connections, and separate segmentation and depth heads. The detector trains with weighted cross-entropy, lane-focused Dice loss, global depth error, and lane-pixel depth error, while the validation loop tracks IoU and both depth metrics.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework03', 'Built a batch-normalized convolutional classifier with global average pooling for six SuperTuxKart image classes.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework03', 'Implemented a U-Net-style encoder-decoder with three downsampling stages, skip connections, and transposed-convolution upsampling.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework03', 'Produced separate three-class lane-boundary logits and sigmoid-normalized per-pixel depth predictions from shared features.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework03', 'Used class weighting, Dice overlap loss, brightness/contrast augmentation, cosine learning-rate scheduling, IoU, and lane-specific depth evaluation.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework03', 'Inputs', '64x64 classification images and 96x128 drive images', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework03', 'Detector outputs', 'Three-class lane mask plus normalized depth map', 1);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework03', 'Evaluation', 'mIoU, absolute depth error, and lane-boundary depth error', 2);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('deep-learning-homework03', 'From Pixels to Driving Structure', 'The detector does not stop at classifying an image. It preserves spatial detail through skip connections so the model can identify left and right lane boundaries, while the depth head estimates the geometry needed to reason about the road in front of the vehicle.', 0);

INSERT INTO project_page_copy (project_id, overview, what_built) VALUES ('deep-learning-homework04', 'I trained three learned driving planners for SuperTuxKart. Two planners receive structured lane geometry, while the third predicts the vehicle trajectory directly from the camera image, removing the need to explicitly reproject image-space lanes.', 'I implemented an MLP over lane-center and lane-width features, a two-layer Transformer decoder whose learned waypoint queries cross-attend to encoded track points, and a residual CNN with normalization, multi-scale downsampling, and adaptive pooling. A shared training pipeline uses masked Smooth L1 or L1 waypoint loss, horizontal-flip augmentation, validation metrics, and best-checkpoint selection.');
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework04', 'Built an MLP planner that predicts three future waypoints from flattened lane-center and lane-width features.', 0);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework04', 'Implemented a learned-query Transformer planner with encoded track tokens, four-head cross-attention, and two decoder layers.', 1);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework04', 'Implemented an image-driven CNN planner with residual blocks, batch normalization, adaptive pooling, and a waypoint regression head.', 2);
INSERT INTO project_highlights (project_id, body, position) VALUES ('deep-learning-homework04', 'Added mirrored-track/image augmentation, masked waypoint regression, cosine learning-rate schedules, and longitudinal/lateral validation metrics.', 3);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework04', 'Planner inputs', 'Track boundaries or 96x128 RGB drive images', 0);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework04', 'Planner outputs', 'Three future vehicle waypoints in vehicle coordinates', 1);
INSERT INTO project_extra_details (project_id, label, value, position) VALUES ('deep-learning-homework04', 'Evaluation', 'Longitudinal and lateral waypoint error', 2);
INSERT INTO project_extra_sections (project_id, title, content, position) VALUES ('deep-learning-homework04', 'Three Ways to Drive', 'The project compares structured prediction and end-to-end prediction. The MLP is a compact baseline, the Transformer treats track points as a sequence and waypoints as learned queries, and the CNN learns the complete image-to-trajectory mapping with no explicit lane reprojection stage.', 0);
