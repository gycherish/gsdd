---
name: gsdd
description: Design documents for a new project. Researches the product, and writes its requirements, its architecture, and the design of its modules, each module's interface first, before the code; implements from them, and keeps them true as the code changes.
argument-hint: "[req | arch | design | impl] [arguments]"
disable-model-invocation: true
---

# gsdd

## Settings

A project has four settings: where its documents are (`shared/documents.md`), and the languages of its documents, of its code comments, and of its commit messages. The section that gsdd writes in the project's instruction file states them (`shared/instructions.md`). Before a command does its work, it makes the project a git repository with `git init` when it is not one yet; then it settles the settings that the section does not state, and writes them there at once, by `shared/instructions.md`: a setting that the user has stated, or that the existing documents show, is taken; the others are asked, with Simplified Chinese recommended for each language.

## Language

Think, reply to the user, and write every document, headings included, in the language of the documents; write the code comments and the commit messages in their own languages (Settings). Until the settings are settled, use Simplified Chinese, unless the user asks for another language. This holds for every message to the user, the short notes between tool calls as well as the replies, whatever language the request, the gsdd files, or the tool output are written in. Code identifiers, paths, commands, and quoted text stay as they are.

## Paths

The gsdd directory is the directory of this file. Paths of gsdd files, in this file and in every gsdd file, are relative to that directory. Paths starting with `docs/` are in the project's documents directory: `docs/`, or `.agents/docs/` when the documents are private (`shared/documents.md`).

## Subagents

The subagents that the guides call for are part of what the user asked for by running gsdd: dispatch them. A subagent does not see this file. Give each, with its work: the absolute paths of the gsdd directory and of the documents directory; the rule of Paths; the languages to use; and the instruction to do its work itself, dispatching no subagents of its own. Under an agent without subagents, their work is done in the main conversation.

## Commands

The arguments are the text the user wrote after the name of this skill.

- No arguments: report where the documents stand (below).
- The first word is a command name: that command, with the remaining words as its arguments.
- Anything else: `req`, with the whole text as the request.

| Command | For |
|---------|-----|
| `req` | Researching the product, writing its requirements, and choosing the features of each version; every request that adds or changes features |
| `arch` | Dividing the system into modules, choosing the technology, and designing the architecture of the version being built |
| `design` | Designing, for the modules and features that need it, the interface they provide, then how they are implemented |
| `impl` | Implementing the product from its documents |

Read `<command>/guide.md` and follow it; read another command's guide only when a guide asks for it. For the rest of the conversation, when the user asks for another command, by name or by describing it, read its guide and follow it. After a context summary, read again this file, the guide of the command in progress, and the files it lists.

## Order

The documents are first written in the order `req` → `arch` → `design`. When the user confirms the result of a command, go on at once to the next command:

- In the first pass, the next in this order.
- After a change, the first later command whose documents the change affects; say why.
- After `design`, or when a change affects no later command, suggest `/gsdd impl` instead: `impl` starts only when the user asks for it.

The product is then built piece by piece, each piece a path that runs end to end (`impl/guide.md`): `design` writes the designs that the next piece needs, and `impl` builds it. Each command can also be run on its own.

## Where Things Stand

With no arguments, read `docs/README.md` and the documents it lists, and report: the documents that exist; the version being built and its features; the parts that have a design; and the command to run next. In a project without `docs/product/requirements.md`, suggest describing the product to build with `/gsdd <what to build>`.
