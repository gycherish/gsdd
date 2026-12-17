# Design Principles

## What `design.md` Holds

`design.md` settles, before the code, what in a part is easy to get wrong and costly when wrong, and states the reason for each:

- **What users and other parts depend on**: the interface of the part, its screens, its command line, or its API, with how it is used; its contracts; the details of its messages across processes and of its persisted formats that the architecture leaves open; the ownership of its data and threads; and how its failures show to others. Once others use them, changing them changes those others too.
- **What takes thought to get right**: the key interaction flows of the part, its state machines, its concurrency, its recovery from failures, and its own algorithms. The code shows their steps; the design states why they are right, the cases they cover, and what they guarantee.

The part is built from it, and later work keeps what it states. It describes how the part works, and leaves to the code how the code is shaped, so that it holds through any rewrite of the code that keeps the part working the same way.

Choose its sections for this part, and order them from the whole part to its components. Cover each of these contents when it applies:

| Content | When |
|---------|------|
| Context: what this part builds on, and the responsibilities other parts own | The part depends on other parts |
| Interface: the screens, the command line, or the API the part provides, with its use, its contracts, its messages and formats, and their versioning | Users, other parts, threads, or processes use the part |
| Structure: the components of the part, what each owns (data, state, threads, connections), and the allowed dependency direction | The part has two or more components |
| Decisions: each choice, why, and the main alternative rejected | There were real alternatives |
| Data: what the part holds, its invariants, persisted formats, and compatibility with data already stored | The part holds or stores data |
| Runtime behavior: the key flows, state machines, concurrency, startup and shutdown, and timeouts | Behavior unfolds over time or runs concurrently |
| Algorithms: the steps of each algorithm of the part's own, the invariants it keeps, the cases it covers, and its cost in time and space | The part has an algorithm of its own |
| Failures: how each failure that matters is detected, reported, recovered from, and logged | The part does I/O, networking, or anything else that can fail at runtime |
| Where it lands: where the part's code goes, and the build or configuration changes | The architecture does not place the part |
| Risks and unverified assumptions, each with how it will be checked first | Always; write "none" when there are none |

These are contents to cover, not sections. Name the sections after the part's own concepts, and merge or split the contents to fit. Add what else the part has that other parts depend on, or that takes thought to get right.

The interface is the exception: it is a section of its own, first after the context, so that whoever uses the part can read it alone. For screens, it holds the layout, the screens, and the flows across them; for each screen, the features it serves, what users can do on it with the feedback for each action, and its states; and the visual style every screen follows: the colors, the type, the spacing, the icons, and the controls with their states, the common interactions, the accessibility requirements, and the platform guidelines it follows, with their links. The prototype shows each screen designed: HTML pages in the part's `prototype/` directory, taken from the design tool when the design is kept in one, with an `index.html` that links to every page, each page opening in a browser from the project.

Name, in each section of the design, the features that section serves.

## Principles

- **Boundary first.** Settle what each component owns and depends on before the details. Each piece of data and behavior has one owner, and each component serves its consumers through its interface.
- **Decide rather than defer.** Within what a design holds, make every choice an implementer would otherwise have to guess; the shape of the code is the implementer's. What cannot be decided yet is a risk, with how it will be resolved.
- **Contracts, not code.** A design holds no code: it states the contracts, the flows, the state machines, and the algorithms in prose, steps, tables, and diagrams. Its interface may show, in the product's language, the declarations users call, without their bodies, and the short code its users would write; the screens are shown by the prototype.
- **Smallest sufficient design.** One responsibility per component, and as few components as the requirements allow. Each layer, adapter, and extension point serves a need the requirements have. Generalize an interface when the current requirements are variations of one problem.
- **Adopt before building.** Prefer established standards, maintained libraries, and platform features that fit; when building instead, say why.
- **Say each thing once.** Refer to the document, the section, or the external standard that already says it, with what the part takes from it.

## Writing Contracts

- **Interfaces**: what each operation does; its inputs, outputs, and errors; who owns what it takes and returns, and for how long; the threads it can be called from; pre- and postconditions when they matter.
- **Messages** across process, thread, or network boundaries: name, direction, fields with their types, units, and ranges, ordering and delivery guarantees, versioning, and idempotency when they are retried.
- **State machines**: states, transitions with their triggers, and what happens on an invalid transition.
- **Data**: what the part holds, and its invariants; for persisted data, also its format, field by field with their units and ranges, its location, and its compatibility.
- **Failures**: reject invalid input early, degrade gracefully on partial failure, and state what is logged where diagnosis needs it.

## Diagrams

Add a diagram where it explains better than text: structure (three or more components), deployment (several processes or machines), sequence (three or more parties), state (lifecycles), and flowcharts (branching). Draw it as `shared/documents.md` says.

## Style

Declarative and precise: state what the part does, with its numbers and units. Prefer tables and lists to long prose.
