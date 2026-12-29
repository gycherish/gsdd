# gsdd

gsdd writes the design documents of a new project, packaged as a single [Agent Skill](https://agentskills.io) for [Claude Code](https://claude.com/claude-code) and the other agents that support skills. Say what you want to build, and it researches the product, then writes its requirements, its architecture, and the design of the modules that need one, each module's interface first, its screens, command line, or API, stopping for your decisions on the way. The code is then built from these documents, and they are kept true as the code changes.

It rests on these principles:

- **The documents are complete, and stand on their own.** The requirements, the architecture, and the technology state what the designs and the code need, so that these are built without guessing. Together they describe the whole product: the requirements say what it does, apart from its interface; the architecture and the technology, how it is built. Each states its reasons itself, and refers only to those of them it builds on, so that reading them needs neither the research nor the designs: the requirements stand on their own, and the architecture refers only to the requirements. The requirements follow Karl Wiegers' software requirements specification template, and the architecture follows [arc42](https://arc42.org).
- **Research before deciding.** The features come from the products of the same kind and from what their users need, not from guesses. The technology and the designs come from current practice and primary sources.
- **You decide what binds the product**: its form and the features of each version, the features that would change the architecture's shape included, the technology, the interfaces users use, screens and their visual style, command lines, and APIs, with the conventions they share, and any later change to the requirements, the architecture, or those interfaces. Everything else is decided for you, and listed for you to check.
- **Documents state current facts.** They describe the product as it is now, and are edited in place; git keeps the history, and the reasons for a change go in its commit message.
- **The work itself is free.** How the work is split, implemented, tested, debugged, and reviewed is left to the AI and you.

gsdd started from [cc-sdd](https://github.com/gotalab/cc-sdd) 3.1.0.

## How It Works

```
req ─(you decide)→ arch ─(you decide)→ design ⇄ impl, piece by piece
```

- `req` researches the products of the same kind and what their users need, telling you the findings of each question as it is answered. It then shows you the whole feature set, merged from the products and the research, and stops for you to decide the product's form and the features of the first version (the MVP), along with the features left out of it that would change the architecture's shape if added later. Once you decide, it writes the requirements, with the features of the MVP specified in full, and stops again for you to confirm them.
- `arch` first divides the system into processes and modules, each with why it is a module, and stops for you to confirm the division. It then researches the technology, and designs the rest of the architecture for the features of the version being built, reaching each quality goal with established patterns. It stops for you to choose the technology, and the conventions that the interfaces users use share. For a project in C++, its recommendations weigh the research with the technology you prefer, as `shared/cpp.md` states it; edit that file to state your own.
- `design` designs the parts that the next piece to build needs, one at a time, in the order you choose from its recommendation, and skips the simple parts: the product is designed piece by piece, as it is built. For each module, it designs the interface first. A module with screens goes from the layout of the main screen, its regions still empty, through the visual style and what the main screen holds, to each other screen, with an HTML prototype you can open in a browser, or in a design tool you name. A command line or an API goes from an overview of its groups to each group in turn, shown as declarations and as the commands or the code its users would write. It stops for you to confirm each step, then designs how the part works inside when that takes thought, and stops for you once more. It changes the earlier documents only with your agreement.
- `impl` builds what you name, or the next piece of the version, a path that runs end to end with no stubs, from the documents, designing first the parts it needs that have no design, and updates the documents when the work changes how the product is built, asking you first when the change touches a decision of yours.

Each step goes on to the next once you confirm it, up to the design of the first piece. `impl` starts only when you run it.

A project in C++ starts from a skeleton, `shared/cpp-skeleton/`: the build files, the format, lint, and editor settings, the line endings and the ignore rules for git, and the license, with no product code yet. gsdd creates it as soon as it knows the project is in C++, from your first request or once you choose C++ for the architecture, so that it can be the project's first commit. Edit it, with `shared/cpp.md`, to state your own.

A later request that adds or changes features starts again at `req`, and goes on only to the steps whose documents it affects.

## Install

Add gsdd to a project as a git submodule:

```bash
git submodule add https://github.com/gycherish/gsdd.git .claude/skills/gsdd
```

Whoever clones the project then needs `git clone --recurse-submodules`, or `git submodule update --init` after cloning. To update gsdd later:

```bash
git submodule update --remote .claude/skills/gsdd
git add .claude/skills/gsdd
git commit -m "chore: update gsdd"
```

To use gsdd in all your projects instead, clone it into your personal skills directory:

```bash
git clone https://github.com/gycherish/gsdd.git ~/.claude/skills/gsdd
```

For an agent other than Claude Code, use `.agents/skills/gsdd` in place of `.claude/skills/gsdd`, and `~/.agents/skills/gsdd` in place of `~/.claude/skills/gsdd`: most other agents read skills from there.

## Use

```
/gsdd <what you want to build>    a new product, or a feature to add or change, in your own words
/gsdd <command> [arguments]
/gsdd                             where the documents stand, and what to run next
```

| Command | What it does |
|---|---|
| `req` | Researches the product, writes the requirements, and plans the features of each version; `/gsdd <what you want>` runs it |
| `arch` | Divides the system into modules, chooses the technology, and designs the architecture of the version being built |
| `design` | Designs, for the modules and features that need it, the interface they provide, then how they are built |
| `impl` | Builds the product from its documents |

In Codex, type `$gsdd` in place of `/gsdd`; other agents name a skill in their own way.

gsdd starts from an empty project; starting from existing code is not supported.

## Documents

gsdd writes its documents under `docs/` in your project, to be committed with the code, or keeps them to yourself (below). They are plain documents that stand on their own, so the project can go on without gsdd.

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

gsdd also writes one section of the project's instruction file, `AGENTS.md`, which states the project's settings, and tells the AI working on the code which documents to read, to update them with the code, to keep any mention of them out of the code and its commit messages, and to ask you before changing the features, the technology, or the interfaces users use.

The settings are settled before any other work on the project: whether the documents go in `docs/`, committed with the code, or are kept to yourself, out of the project's repository; and the languages of the documents, of the code comments, and of the commit messages, Simplified Chinese recommended for each. gsdd takes those your first request states, asks for the others, and writes the section at once. To change a language later, edit its line in the section.

Documents kept to yourself go in `.agents/docs/`, a git repository of its own, and `AGENTS.md` is kept to yourself with them: gsdd keeps both out of the project's repository with lines in `.git/info/exclude`, which hold in your clone only and are never committed. In a project that commits its `AGENTS.md`, the documents cannot be kept to yourself, and go in `docs/`. gsdd writes no other ignore rules, apart from those of the C++ skeleton.

## Notes

- **Typed commands only.** gsdd never starts on its own: run it by typing its name, `/gsdd` in Claude Code.
- **Tested with Claude Code and Codex.** gsdd follows the Agent Skills standard, and other agents that support skills can run it; its rules are tested with Claude Code and Codex only.
- **No commits, and no pushes.** gsdd runs `git init` in a project that is not a git repository yet, but does not commit to it: it lists the files it changed and suggests a commit message; you review and commit.
- **Research costs tokens.** Broad research runs in parallel subagents, and the architecture and the larger designs are reviewed by subagents with a fresh context.

## Modifying gsdd

```
SKILL.md                 entry point: settings, language, paths, subagents, the commands, and their order
agents/openai.yaml       for Codex: gsdd runs only when named
<command>/guide.md       what the command does, starting with a "Read first" list of the files it needs
req/srs.md               the outline of the requirements
arch/architecture.md     the outline of the architecture, and how it is reviewed
arch/modules.md          how the system is divided into modules and components, with examples
design/principles.md     what a design covers
design/review.md         how a design is reviewed
shared/                  rules that several commands share: principles, documents, research, technology, and the section of the instruction file
shared/cpp.md            the technology preferred for a project in C++, and its skeleton
shared/cpp-skeleton/     the files of that skeleton
```

When you change it:

- **Keep each rule in one place.** `SKILL.md` holds only what every command needs before its guide, and the routing. A rule for one command goes in its guide; a rule that several commands share goes in `shared/`, and each guide that needs it lists the file in its "Read first" line.
- **Paths are relative to the gsdd directory**, except those starting with `docs/`, which are in the project's documents directory: `docs/`, or `.agents/docs/` for private documents.
- **A subagent does not see `SKILL.md`.** The Subagents section of `SKILL.md` lists what every subagent is given; a guide that hands work to one adds only what that work needs.
- **Test every change.** The guides are prompts, and only running them shows what they do. Install your copy at `.claude/skills/gsdd` in an empty project, run a command, for example `claude -p "/gsdd <a product idea>"`, or `codex exec '$gsdd <a product idea>'` with the copy at `.agents/skills/gsdd`, and compare the results before and after the change.

## License

gsdd is modified from cc-sdd and keeps its MIT license and copyright notice: see [LICENSE](LICENSE).
