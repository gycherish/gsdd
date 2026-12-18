# arch

Read first: `shared/principles.md`, `shared/documents.md`, `shared/research.md`, `shared/technology.md`, `arch/architecture.md`, `arch/modules.md`, `req/srs.md`.

This command divides the system into its processes and modules, chooses the technology, and designs the architecture of the version being built; and changes them when the requirements need it. It writes `docs/architecture/`.

## 1. Understand the Situation

- Read the requirements: the features of the version being built.
- Read the documents of `docs/architecture/` that exist, and the designs and the code as far as needed.

## 2. Divide the System

- Divide the system into its processes and modules as `arch/modules.md` describes, for the features of the version being built.
- Present the division before the rest of the architecture: each process and module with what it is responsible for, the modules that depend on it, why it is a module, and the interface it provides, with whether users use it; the modules each feature area lands in; and the components that several modules share. For a change, present only what it changes in the division. Ask the user to confirm, and go on once they do.

## 3. Choose the Technology

- For the first architecture, research the technology the whole project will use, as `shared/technology.md` describes: the language and its version, the build system, the package management, the third-party libraries the architecture relies on, and the code conventions.
- For a change, research only the items it needs that `tech.md` does not have.

## 4. Design the Architecture

- Design the rest by `arch/architecture.md`, on the confirmed division and on the technology you recommend. When the technology changes the division, present the change at Confirm.
- What users will see that a choice of the architecture brings, in behavior or in quality, and that the requirements do not have yet, is put to the user at Confirm. Once they agree, write it into the requirements, and into the designs it affects.
- The conventions that the interfaces users use share, such as how they report errors or run asynchronous work, are the user's: put each to the user at Confirm, each option with a few lines of the use it gives. One that an item of technology settles is put once, with that item.

## 5. Review

Have a subagent with a fresh context review the architecture by the Review section of `arch/architecture.md`. Give it, besides what `SKILL.md` lists, the paths of that file and of `arch/modules.md`, the paths of the documents and the code, and, while `tech.md` does not exist yet, the technology you recommend, but not your conclusions. Fix what it finds that holds, and tell the user what you did not fix and why.

## 6. Confirm

- **After writing**: present a summary: what changed in the division since the user confirmed it; the main decisions, including those you made; and the risks and unverified assumptions. Then put to the user the decisions that are theirs: the technology (`shared/technology.md`), the conventions that the interfaces users use share, and what users will see that the architecture brings. Ask the user to decide and to confirm.
- **When the user confirms**, write the technology into `tech.md`, and revise the architecture where a choice differs from your recommendation; when the revision changes more than the names of the technology, present it, and go on once the user confirms it. For a project in C++, create the skeleton, or bring it in line with the choices (`shared/cpp.md`). Then go on to the next command (`SKILL.md`).
