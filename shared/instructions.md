# Project Instructions

The project's instruction file is the file at the root of the repository that the agent running gsdd loads on its own: `CLAUDE.md` for Claude Code; `AGENTS.md` for an agent that reads it; otherwise the agent's own file. It holds a section that states the project's settings (`SKILL.md`) and tells the AI working on the code how to use the documents. The section is written as soon as the settings are settled, before the first document, and each command whose changes make it inaccurate updates it. When the file does not exist, create it. For private documents, the section is in `CLAUDE.local.md` instead, and `CLAUDE.md` is left as it is (`shared/documents.md`).

The section has its own heading, and is written in the language of the documents. It speaks of the documents, by their paths in the project, and names no tool, so that it holds however the code is written. It says:

- The settings: where the documents are, and for private documents, that their changes are committed in their own repository; the language of the documents, of the code comments, and of the commit messages.
- The documents are listed, with what each holds, in `docs/README.md`.
- Before working on a part of the product, read the documents that cover it: the requirements of its features, the architecture and `docs/architecture/tech.md`, the user interface documents when it has a user interface, and its design when it has one.
- When the work changes what the documents state, update them in the same change, so that they keep stating the current facts, and give the reason in the commit message.
- Comment only what the code cannot tell by itself. Do not comment code whose names already make it clear, build scripts included.
- The code, tests included, and the messages of the commits that change it never mention the documents: neither what they state, such as the requirement or the design the code serves, nor that they changed.
- Commit messages follow Conventional Commits. When committing, use the current branch, unless the user asks for another.
- The features, the technology, and the visual style are the user's decisions: ask before changing them.

This section is the only part of the file gsdd writes; the rest belongs to the user.
