# arch

Read first: `shared/principles.md`, `shared/documents.md`, `shared/research.md`, `shared/technology.md`, `arch/architecture.md`, `req/srs.md`.

This command chooses the technology and designs the architecture of the version being built, and changes them when the requirements or the user interface need it. It writes `docs/architecture/`.

## 1. Understand the Situation

- Read the requirements: the features of the version being built.
- Read the documents of `docs/ui/`, when the product has a user interface.
- Read the documents of `docs/architecture/` that exist, and the code as far as needed.

## 2. Choose the Technology

- For the first architecture, research the technology the whole project will use, as `shared/technology.md` describes: the language and its version, the build system, the package management, the third-party libraries the architecture relies on, and the code conventions.
- For a change, research only the items it needs that `tech.md` does not have.

## 3. Design the Architecture

- Design it by `arch/architecture.md`, from the whole system down to its modules, for the features of the version being built, on the technology you recommend.
- What users will see that a choice of the architecture brings, in behavior or in quality, and that the requirements do not have yet, is put to the user at Confirm. Once they agree, write it into the requirements, and, when the product has a user interface, into its design and `docs/ui/` (`ui/guide.md`).

## 4. Review

Have a subagent with a fresh context review the architecture by the Review section of `arch/architecture.md`. Give it, besides what `SKILL.md` lists, the path of that file, the paths of the documents and the code, and, while `tech.md` does not exist yet, the technology you recommend, but not your conclusions. Fix what it finds that holds, and tell the user what you did not fix and why.

## 5. Confirm

- **After writing**: present a summary: the processes and modules, and where each feature area lands; the main decisions, including those you made; and the risks and unverified assumptions. Then put to the user the decisions that are theirs: the technology (`shared/technology.md`), and what users will see that the architecture brings. Ask the user to decide and to confirm.
- **When the user confirms**, write the technology into `tech.md`, and revise the architecture where a choice differs from your recommendation; when the revision changes more than the names of the technology, present it, and go on once the user confirms it. For a project in C++, create the skeleton, or bring it in line with the choices (`shared/cpp.md`). Then go on to the next command (`SKILL.md`).
