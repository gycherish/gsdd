# Documents

gsdd's documents live in the project's `docs/` directory, or in `.agents/docs/` when they are private (Private Documents, below):

```
docs/
├── README.md                index of the documents
├── product/
│   ├── requirements.md      the software requirements specification
│   └── research.md          research on comparable products and the domain
├── architecture/
│   ├── architecture.md      the architecture, in the arc42 structure
│   ├── tech.md              the technology, the code conventions, and the commands
│   └── research.md          research on the technology and the architecture
└── design/
    └── <part>/              one directory per module or feature that has a design
        ├── design.md
        ├── research.md
        └── prototype/       HTML pages that show the screens, for a module that provides them
```

- `README.md` lists every document on a line of its own, with what it holds and the work it serves, so that whoever works on a part of the product knows which documents to read first. Update it whenever a document is added or removed.
- `requirements.md` is written by `req/srs.md`; `architecture.md` by `arch/architecture.md`; and `design.md` and the prototype by `design/principles.md`.
- `tech.md`: the technology the user chose and its constraints, the code conventions, and the commands to build, test, and run (`shared/technology.md`).
- Each `research.md`: the evidence behind the decisions of the documents next to it (`shared/research.md`). It exists once there is something to record.
- The project's instruction file holds a section that tells the AI working on the code how to use these documents (`shared/instructions.md`).

## Private Documents

A project's documents are in `docs/`, committed with the project, or private: kept to the user, out of the project's repository. The project's settings state which (`SKILL.md`). Private documents need `AGENTS.md`, the project's instruction file (`shared/instructions.md`), to be kept to the user as well, so the project's repository must not track it (`git ls-files` does not list it). When it does, the documents are in `docs/`, without asking; say why when the user asked for private documents.

- Private documents are in `.agents/docs/` at the project root, which holds the tree above. It is a git repository of its own, made with `git init` when the directory is created. Changes of the documents that the user has confirmed are committed there freely, without asking.
- The documents directory and `AGENTS.md` are kept out of the project's repository by the project's local exclude file, the file that `git rev-parse --git-path info/exclude` names (`.git/info/exclude` in most clones), with the lines `/.agents/docs/` and `/AGENTS.md`. These lines hold only in the user's clone, and are never committed. Before its work, each command adds those that are missing. gsdd writes no other ignore rules, except those of a skeleton (`shared/cpp.md`).

## Writing

- **Current facts.** Every document states what the product is now: what it does, how it is built, and the reason for each current choice. A document is changed in place, only where the request or a change in the documents it builds on affects it, and keeps the rest, so that the documents read as a description of the product as it is. The history is in git, and the reasons for a change go in its commit message.
- **What the code cannot tell.** Write intent, decisions and their reasons, contracts, constraints, and conventions. What reading the code shows is left to the code.
- **What is there.** A document states what the product does and uses. What it does not do or use is written only as a constraint that the work must keep, with its reason, or as the alternative that a decision rejected.
- **Self-contained.** `requirements.md`, `architecture.md`, and `tech.md` state in their own text every fact, reason, and source they rest on. Among the project's documents, each refers only to those of them it builds on: `requirements.md` to none; `architecture.md` to `requirements.md`; and `tech.md` to `requirements.md` and `architecture.md`. They may cite public sources outside the project, with what they take from each stated in the text. The other documents may refer to any document.
- **One file per document**, at the path the tree above shows; the prototype is the pages of its directory. The requirements and the architecture follow their outlines (`req/srs.md`, `arch/architecture.md`); the other documents choose their sections, headings, and order to fit the content.
- **Paths.** Every directory and file in `docs/`, `README.md` aside, is named in lowercase English words joined by hyphens, whatever language the documents are written in.
- **Punctuation.** Dashes (`—`, `——`) are not used: a clause is joined by a comma, a colon, a semicolon, or parentheses, or made a sentence of its own.
- **Diagrams.** Plain Mermaid, next to the text they explain: node IDs of letters, digits, and underscores, and labels without parentheses, brackets, quotes, or slashes.
- **Secrets.** Keys, passwords, credentials, and internal addresses are never written.
- **Commit messages.** After changing documents, tell the user which files changed, and give a suggested commit message that states what changed and why; when the commit also changes code, its message describes the code alone, and does not mention the documents (`shared/instructions.md`). Commit messages follow Conventional Commits.

## Names

`requirements.md` names the features, and `architecture.md` the processes and the modules; every document calls them by those names. A feature or a module is named this way:

- The name says what the part acts on, then what it does, the action written as a noun: its lasting behavior or responsibility, without versions or dates. A feature that the product itself names, and its users know by that name, keeps that name when it stands for one behavior.
- Each word has a clear meaning, in whichever language the name is written. `management`, in any language, says nothing of what a part does, and is never used.
- A feature that no clear action fits holds several features, and is split by what changes together. A module whose actions are many is named instead after what it owns or hides, and the kind of thing that is, such as `compression-library` or `sync-service`; whether to split it is weighed as `arch/modules.md` describes.
- A reader who knows the product, but not its documents, can tell from the name which part it is, and tell it apart from the others: a word that could mean several parts is qualified by what it applies to.
- Names are unique across the project.
- An English name is two or three lowercase English words joined by hyphens. Every module has one. A feature named in another language gets one when it has a directory of its own under `docs/design/`, written next to its name in `requirements.md`. The directory takes the English name.
- Files, types, and functions are named after what they declare, not after the module they belong to; the directories and the namespaces are the architecture's to decide.
- Renaming, splitting, merging, or removing a part updates every reference to it in the documents at once.
