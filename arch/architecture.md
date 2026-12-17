# Architecture

`docs/architecture/architecture.md` follows arc42, the template for architecture documentation by Gernot Starke and Peter Hruschka (https://docs.arc42.org). Keep the sections the system needs, in this order and with their numbers; leave out those that do not apply; and add any section the system needs. What each section says, and how, is your judgment.

It covers the version being built, and decides what concerns the whole system: what several parts rely on, or what would be costly to change once they are built. What one part can decide alone is left to that part's design.

Each quality goal is reached with the established patterns and tactics that serve it, found in the research and in how comparable systems are built: for example, ports and adapters to keep a technology replaceable, redundancy and retries with timeouts for availability, and least privilege and validation at each trust boundary for security. Section 4 or 8 names, for each pattern, the requirement it serves. A pattern that no requirement of the version needs is left out: later features are served by keeping each decision inside one module, not by extension points built ahead.

| Section | Holds |
|---------|-------|
| 1 Introduction and goals | A short overview of the requirements, referring to `requirements.md`; the three to five quality goals that shape the architecture most, chosen from the nonfunctional requirements of `requirements.md` and referred to by their names; and the stakeholders other than the users, when there are any. |
| 2 Constraints | The technical and organizational constraints the architecture keeps, from the requirements and the user's choices, and the conventions it follows. |
| 3 Context and scope | The system as a black box: its users and the external systems it exchanges data with, and the channel and the protocol of each exchange. |
| 4 Solution strategy | The fundamental decisions: the technology the system is built on, and why each item was chosen; how the system is decomposed; and how the quality goals are reached. |
| 5 Building block view | The processes and their modules, divided as Modules (below) says, level by level as far as the whole system needs, with what Modules asks of each, and the allowed dependency direction; the modules each feature area of the version lands in; and how the code is organized, with the files that hold each module. The modules are named as `shared/documents.md` says. |
| 6 Runtime view | How the building blocks work together in the main scenarios, and at startup, shutdown, and failure. |
| 7 Deployment view | Where each process runs, and how it is installed, started, configured, and updated. |
| 8 Crosscutting concepts | The approaches every module follows: the domain model shared across modules, persistence and data formats, concurrency, error handling, logging, configuration, security, how the user interface is built, and the conventions that the interfaces users use share. |
| 9 Architecture decisions | The important decisions, each with its reason and the main alternative rejected. |
| 11 Risks and technical debt | The risks and the unverified assumptions, each with how it will be checked first. |
| 12 Glossary | The technical terms; the product's terms are in `requirements.md`. |

Section 10, the quality requirements, is left out: they are in section 5 of `requirements.md`, and sections 1, 4, and 8 refer to them there.

For each interface between processes, the architecture sets the channel and the protocol, a standard one referred to with what the system takes from it, and the conventions every operation of it follows, such as its encoding, errors, versioning, and authentication. The data formats that several processes store or read are set here in the detail an implementer needs. The operations and the messages of each interface, and the interfaces within a process, are designed with the module that provides them.

## Modules

A module is a part of the system that the other parts use only through its interface, so that what lies behind the interface can change without changing them. A part stands on its own as a module for a reason such as these:

- Users use it on its own: a web frontend, a desktop or mobile application, a command-line tool, a library users link to, or a service users call.
- Several modules depend on it, such as a data model they share.
- It owns an area of the domain: its own data and the rules over them, such as orders and payments in a shop's backend.
- It hides a decision likely to change, such as the storage engine, an external service, or the platform it runs on.
- Its quality requirements differ from those of the parts around it, such as code that handles untrusted input or holds secrets, or that must meet a time limit the rest need not.
- It runs in a process of its own, or is built or delivered on its own.

Another reason is stated as it is. A part with no such reason stays inside the module that uses it, as a component that module's design divides. A module that holds parts which would each stand on their own for a reason above is split into them; a module that only passes calls on is merged into the module it serves. The number of operations a module offers is no reason to split it: its design takes a large interface in groups.

Section 5 states, for each module: what it is responsible for; the modules that depend on it; why it stands on its own; and the interface it provides, screens, a command line, an API, or none, and whether users use it or only the product's own modules.

## Diagrams

Draw these, each in its section and next to the text it explains (`shared/documents.md`):

- **Context** (3): the system, its users, and the external systems, with the channels between them.
- **Building blocks** (5): the processes and modules, and their allowed dependencies.
- **Main flows** (6): a sequence diagram for each main scenario that involves three or more processes or services, or, in a system of one process, three or more modules: who calls whom, and for what.
- **Deployment** (7): where the processes run, when there are several processes or machines.

## Review

Review the architecture as the designers and implementers of its parts will use it, against the requirements, `tech.md`, and the code. Report at most three problems, the ones that matter most, and nothing about style. For each: what is wrong, why it matters, and what to change.

Check that:

- **Complete**: with the requirements and `tech.md`, an implementer can build the system in this shape, from its technology to its modules, without asking anything that concerns the whole system.
- **Self-contained**: among the project's documents, it refers only to `requirements.md` (`shared/documents.md`).
- **Coverage**: every feature of the version being built lands somewhere, and each main scenario of the requirements can be traced end to end through the parts. Each nonfunctional requirement is reached by the solution strategy or a crosscutting concept.
- **Modules**: each module stands on its own for a stated reason; none holds parts that would each stand on their own, and none only passes calls on.
- **Boundaries**: each piece of data and behavior has one owner, and the dependencies go one way, without cycles.
- **Size**: every process, module, layer, and pattern serves a need of the version being built.
- **Level**: it settles what the whole system needs, and leaves to the designs what one part can decide.
- **Assumptions**: each technical fact the architecture rests on is checked, or listed as a risk with how it will be checked first.
- **Diagrams**: the diagrams above are drawn, and agree with the text.

End with a verdict: ready for the designs, or not ready, with the problems that block it.
