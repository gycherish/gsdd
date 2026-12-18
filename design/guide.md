# design

Read first: `shared/principles.md`, `shared/documents.md`, `shared/research.md`, `design/principles.md`. Before choosing technology, also read `shared/technology.md`.

This command designs the parts of the product that need it, each in `docs/design/<part>/design.md`, with its research: first the interface the part provides, then how it works inside. The product is designed piece by piece, as it is built.

## 1. Choose the Parts

- The parts are those named in the arguments. With none, they are those that the next piece of the version being built needs (`impl/guide.md`), and that have no design yet: choose the piece from the documents and the code.
- A part is a module of the architecture, a component that several modules share, or a feature whose implementation spans modules, called by the name the architecture or the requirements give it. Its directory under `docs/design/` takes its English name (`shared/documents.md`).
- A module that users or other modules use needs its interface designed. A part also needs its inside designed when it holds what takes thought to get right (`design/principles.md`). A part with neither, such as the entry point of a program, or code that only connects other modules, is built straight from the requirements and the architecture, and needs no design.
- A design covers what the version being built needs of its part.
- The parts are designed one at a time: the user confirms each before the next begins. A module whose interface shows the types or behavior of another module, such as a data model it hands on to its users, is designed after that module; whether its inside uses another module does not matter.
- Before the first part, present the piece and why you chose it; the parts to design, with what each needs designed; the parts that need no design; and, within the rule above, the order you recommend, with the reason for each part's place. Go on once the user confirms, choosing the order.

## 2. Understand the Situation

For the part, read: the requirements of the features it serves; the architecture and `tech.md`; the designs of the modules it uses, and of those that use it; its own design and research when they exist; and the code as far as needed.

## 3. Investigate

- When a choice has several viable approaches, or rests on an uncertain fact, research it (`shared/research.md`): the approaches and their trade-offs, how established open-source projects and products implement the same thing, and the specifications and platform interfaces involved. For an interface, also research how products of the same kind present the same features, the conventions their users expect, and the interface guidelines of the target platforms. Record it in the part's `research.md`.
- A third-party library or another item of technology that `tech.md` does not name is the user's choice (`shared/technology.md`), and so is any change to the requirements or the architecture. When a design needs one, design on your recommendation, mark in the design what rests on it, and put it to the user with the step of the interface it belongs to, or else at Confirm.

## 4. Design the Interface

A module's interface is designed in steps, and the user confirms each step before the next begins; each step builds on those confirmed before it. For each step:

- Make it from the requirements and the architecture, as the module's users will use it: people, for screens and a command line; the code of other modules, or of the product's users, for an API.
- Whatever the step shows that a feature needs, in its behavior, its states, or its responses to errors, and that the requirements do not have yet, is an addition to the requirements.
- Present what the step shows, and where to open it. Then put to the user the choices it leaves open, and its additions to the requirements, and ask them to confirm.
- When the user confirms, apply their answers, write the additions they agree to into the requirements, as behavior of the features (`req/srs.md`), record the step in `design.md` (`design/principles.md`), and go on at once to the next step.

An interface users use is the user's decision (`shared/principles.md`). An interface that only the product's own modules use, such as the API a web backend provides to the product's own frontend, is confirmed the same way when it is first designed. After that, when another module needs more of it, or something else, change it in the design of the module that provides it, and list the change in the summary.

### Screens

A module that provides screens, such as a web frontend, a desktop application, or a mobile app, designs them in these steps. The design is made in the tool the user names; otherwise, it is the prototype itself: HTML pages in the part's `prototype/` directory, each holding its own styles and scripts, opening directly in a browser without a network or a build. A design kept in a tool outside the project has its link in `docs/README.md`, and a change is made in that design. The text of the screens is in the languages the product supports.

1. **The layout** of the main screen, the screen users see most: how its window is divided into regions, each region drawn empty. Show its real alternatives side by side. With the layout, present the screens of the version being built, each with the features it serves, and the main flows across them, from start to end, so that the user sees what the layout must hold.
2. **The visual style**: its real alternatives, side by side on the layout, for the user to choose, with the common interactions: how actions are confirmed, and how errors, progress, and notifications are shown. A product that runs natively on a platform follows that platform's interface guidelines.
3. **The main screen**: what each region of the layout holds: the features in it, and how they are arranged; what the part of each feature looks like; what users can do there, and the feedback for each action; and its states.
4. **The other screens**, one at a time, in the order you choose: what each holds, and how it is arranged; what users can do on it, and the feedback for each action; and its states: empty, loading, error, and each other state its features have.

### Command Lines and APIs

A module that provides a command line, or an API that users or other modules call, designs it in these steps:

1. **The overview**: how the interface is organized: its groups, each with what it does and the features it serves, such as the commands of a command line or the areas of a library; the types that several groups share; and the conventions it follows, as far as the architecture and `tech.md` leave them open: how it names things, reports errors, runs asynchronous work, and hands over what it owns. Show with it, in a few lines, how users do the main task.
2. **Each group**, one at a time, those the others rest on first: its commands with their main arguments, or its types and operations, declared in the product's language; and its use: how its users do the tasks of the group, as the command lines with their output, or the short code that calls it, written as those users would write it. A module designed before the modules that use it writes their use from what the architecture says they do. When the use reads badly, change the declarations, and present the change with the use.

An interface small enough to review at once is one group, designed with the overview in one step. The wording of messages, and the options and overloads that only add to what the design shows, are left to the code.

## 5. Design the Inside

When the part holds what takes thought to get right, design how it works inside, on its confirmed interface, and write it in `design.md` as `design/principles.md` describes.

## 6. Review

- Check the design against `design/review.md`.
- Unless the design is small, also have a subagent with a fresh context review it by `design/review.md`. Give it, besides what `SKILL.md` lists, the path of `design/review.md` and the paths of the documents and the code it needs, but not your conclusions. Fix what it finds that holds, and tell the user what you did not fix and why.

## 7. Confirm

- **After writing**: present a summary: the main decisions of the inside, including those you made; the changes to the interfaces of other modules; and the risks and unverified assumptions. Then put to the user the choices that are theirs (Investigate) and still open, and each change that the inside or the review made to the confirmed interface, and ask them to decide and to confirm.
- **When the user confirms**, write their answers into the documents they concern, and revise the designs that rest on them. Then go on to the next part; after the last one, suggest `/gsdd impl`.
