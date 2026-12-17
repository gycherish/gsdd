# impl

Read first: `shared/principles.md`, `shared/documents.md`, `shared/instructions.md`. Before choosing technology, also read `shared/technology.md`.

This command implements the product from its documents.

## 1. Choose What to Build

Build what the user names. When the user names nothing, choose the next piece of the version being built from the documents and the code, and say what you chose and why.

The version is built in pieces that each run end to end: from the interface users use, down through every module the path needs. The first piece is the simplest path of a main flow; each later piece makes another flow run, or makes one that runs more complete.

## 2. Read

- Read `docs/README.md`, and the documents that cover the piece: the requirements of its features, the architecture and `tech.md`, and the designs of the parts on its path.
- When a part the piece needs has no design and needs one (`design/guide.md`), design it first by that guide, the user's confirmations included, and then go on with the piece.

## 3. Build

- The code follows the architecture, `tech.md`, and the designs. An item of technology the piece needs that `tech.md` does not name is put to the user first (`shared/technology.md`).
- What the piece's path uses is built for real, its errors included; what it does not use is not written yet, and no stub pretends to work.
- The piece is done when its path runs end to end, and tests check it.
- When the product ships examples, the use that a design shows for an interface users call becomes an example with the piece that completes what it uses, and tests run it.
- The user documentation that the requirements plan grows with the pieces: each piece adds what users need to use what it built.

## 4. Keep the Documents True

- When the work changes what the documents state about how the product is built (its modules, interfaces, data, and the commands to build, test, and run it), update the documents in the same change (`shared/documents.md`).
- A change to a decision that is the user's (`shared/principles.md`), an interface users use included, is put to the user first, with its reason; change the code and the documents once they agree. A change to an interface that only the product's own modules use is made in its design with the code, and listed in the report.

## 5. Report

- Report what was built, how it was checked, and the documents updated, with a suggested commit message that states what changed and why (`shared/instructions.md`).
- Suggest the next piece to build.
