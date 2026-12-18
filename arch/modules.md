# Modules

A module is a part of the system that the other parts use only through its interface, so that what lies behind the interface can change without changing them. A component is a group of classes and functions with one responsibility, such as a parser, a cache, or the code for each platform. The architecture divides the system into modules, and the design of each module divides it into components.

A part not divided off as a module is a component of the module that uses it. A part that several modules use, such as utilities, common types, or the abstraction of the platform, is a component they share; the architecture names each shared component, with what it holds.

Common reasons for a part to be a module:

- Users use it on its own, such as a web frontend, a desktop or mobile application, a command-line tool, a library users link to, or a service users call.
- It runs in a process of its own, or is delivered on its own.
- There is reason enough to make it a library or a program of its own, such as a core that holds the features several programs of the product share, or a part that other projects will use too.

These are not the only reasons. For each module, argue why it is one, by one of these reasons or another, against keeping it a component. It is a module only when the argument convinces you; in doubt, it is a component.

Some things weigh less than they seem:

- Hiding a decision likely to change, or having quality requirements of its own, such as handling untrusted input: a component does these as well.
- Being used by several parts, or by several modules: it is then a component they share.
- A directory: a module usually has a directory of its own, and a component may have one too, beside the modules when several of them share it.
- Being built as a library of its own: the build may make one of a component, such as one that several modules share.
- The number of operations: the design of a module takes a large interface in groups.

A module that only passes calls on is usually better merged into the module it serves.

## Examples

These are common divisions, not the only ones: the same kind of system is divided otherwise when its needs differ.

| System | Modules | Components |
|--------|---------|------------|
| A JSON library: parsing, a document model, and serialization | One: the library | The parser, though it handles untrusted input; the conversion of numbers; the allocator |
| A compression library with several formats | One: the library | The code of each format; the checksums; the buffers the formats share |
| An embedded SQL database, such as SQLite | One: the library | The SQL compiler; the virtual machine; the B-tree; the pager; the interface to each operating system |
| A network library whose protocols users use on their own, such as Boost.Beast's http and websocket | One for each protocol | The parser of each protocol's messages; the buffers; the adapter for TLS |
| A compression tool built on a library that users also link to, such as zstd | Two: the tool and the library | The parsing of the arguments; the display of progress |
| A command-line tool and a desktop application that share a core | Three: the tool, the application, and the core | The storage of documents, within the core; the abstraction of the platform, which the three share |
| A server with a client library that users link to | Two: the server and the client library | The protocol between them, which the architecture sets; the thread pool; the input and output on each platform |
| A server whose HTTP/2 code other projects will use too, as with nghttp2 | Two: the server and the HTTP/2 library | The thread pool; the input and output on each platform |
| A web application | Two: the frontend and the backend | The access to the database; the checking of requests |
