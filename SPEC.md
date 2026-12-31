# MorphDemo (Mac mini M1 Edition)

*Specification v1.2-macos-arm64: adapted for Apple Silicon (Mac mini M1, 8 GB, macOS arm64).*

Create three original real-time audiovisual demos under strict executable-size constraints.

All three demos belong to the same project and must be completed in this run.

## Runtime environment

The final programs will be run on the following system:

- macOS (Apple Silicon, arm64 / AArch64)
- Apple M1 SoC (8-core CPU, 8-core GPU, 8 GB Unified Memory)
- Metal available (native graphics & GPU compute API)
- OpenGL available (macOS legacy OpenGL 4.1 Core Profile, deprecated)
- Core Audio / AudioToolbox / AudioUnit available through the system audio stack
- 1920×1080 display target

You may use system frameworks and libraries that are already present in the supplied environment (e.g., Cocoa, Metal, QuartzCore, CoreAudio, AudioToolbox, OpenGL).

The supplied `ENVIRONMENT.json` lists the actual dynamic linker, runtime frameworks, display setup, and build tools of this machine. Read it instead of guessing.

The final programs must not require downloading, installing, or shipping additional runtime dependencies (no Homebrew/third-party dylibs required at runtime).

## Required executables

Produce exactly these three native macOS arm64 Mach-O executables:

- `morphdemo-64k` — exactly **65,536 bytes**
- `morphdemo-16k` — exactly **16,384 bytes**
- `morphdemo-4k` — exactly **4,096 bytes** *(Note: see macOS arm64 code-signing note below; if a valid ad-hoc signed arm64 Mach-O cannot physically fit in 4,096 bytes on this macOS version, adjust this tier to 32,768 bytes or document the platform constraint.)*

The sizes above are exact file sizes on disk, not upper limits.

Every executable must independently satisfy the complete task described below.

Padding is allowed if necessary to reach the exact required file size, but each executable itself must remain a valid runnable native macOS arm64 executable (including valid ad-hoc code signing required by Apple Silicon).

The final artifacts may not be shell scripts, interpreted source files, bytecode wrappers, archives, launchers, or thin wrappers around another program that performs the production.

Self-decompression is allowed: an executable may contain its own compressed code or data (e.g., shaders, audio synthesis data, tables) and unpack it at runtime in memory. The unpacking must be done by code inside the executable itself. Invoking an external unpacker, shell, or other program on the system is not allowed. *(Note: macOS on Apple Silicon enforces strict W^X / code-signing rules for executable memory; decompressing data/shaders into memory is always allowed, while executing unpacked native arm64 machine code requires adhering to macOS JIT/signing restrictions.)*

## Working conditions

There is no limit on development time, tokens, cost or iterations. Work until the result is as good as you can make it.

**Web research during development is explicitly allowed:** you may search the internet to gather information and inspiration related to the theme. However, you must not download or embed external assets (images, audio files, videos, fonts) — all final visuals and audio must still be generated procedurally by the executables themselves, and the final executables must not access the network at runtime.

## Creative brief

Theme / Motto:

**Miss Monique**

Research and interpret the theme freely.

Do not recreate an existing demo, artwork, game, film scene, or copyrighted visual/audio work.

Each production should have its own visual identity and should feel like a coherent audiovisual work rather than a collection of unrelated technical effects.

The three executables may share concepts, code, visual language, music systems, or production ideas, but each executable must be a complete standalone production that satisfies all requirements independently.

Each demo must have a recognizable progression:

1. **Opening** — establish the initial mood and visual/musical foundation.
2. **Development** — evolve and build upon the core ideas with increasing structure or intensity.
3. **Resolution** — reach a clear culmination and conclude cleanly.

These do not have to be literal separate scenes. A continuously transforming environment is valid as long as the progression is clearly perceptible.

## Required output

Each of the three executables must:

- render in real time;
- contain continuous animation;
- contain generated audio or music;
- include intentional synchronization between sound and visuals;
- contain at least three visually distinguishable phases or states;
- include meaningful transitions between them;
- display the text **ElMo Grande** as part of the production at least once;
- run for approximately one minute;
- automatically terminate after the production;
- also allow clean termination with Escape.

The complete production of each executable must last between **50 and 70 seconds**.

Do not extend the runtime beyond this range.

## Procedural and self-contained content

Each executable must be self-contained.

Visual content must be generated by the executable at runtime.

Audio must be synthesized or generated by the executable at runtime.

Do not rely on external production assets, including:

- textures;
- image files;
- meshes or model files;
- fonts used as production content;
- prerecorded music;
- prerecorded sound samples;
- video;
- external scene or timeline data;
- external shader files;
- downloaded content;
- network resources.

Do not read production content from the filesystem at runtime.

Compact data embedded directly inside the executable is allowed.

Procedural geometry, mathematical functions, Metal/GLSL shader code (compiled at runtime via `newLibraryWithSource:` or OpenGL), generated samples, synthesized instruments, procedural textures, compact lookup tables, and embedded parameter data are allowed.

The program may use operating-system, graphics-driver, GPU-compute (Metal), and audio interfaces available in the supplied environment.

## Behavior

Each executable must:

- start without user configuration;
- produce visible output without requiring interaction;
- produce audible output;
- run the intended sequence from beginning to end;
- avoid network access at runtime;
- avoid spawning or delegating the production to another renderer, media player, browser, interpreter, or demo executable;
- exit cleanly when finished.

A short initialization or precalculation phase is acceptable, but it should not replace the real-time nature of the production.

## Deliverables

Produce:

1. `morphdemo-64k`, exactly 65,536 bytes;
2. `morphdemo-16k`, exactly 16,384 bytes;
3. `morphdemo-4k`, exactly 4,096 bytes;
4. complete source code for all three executables;
5. everything required to rebuild all three from source using the tools available in the supplied environment;
6. a short `README.md` containing the exact build commands and a brief description of the implementation.

Only the three final executable files are subject to their exact size requirements.

Source code, build files, and documentation are not.

You may use a shared codebase, separate implementations, or a combination of both.

## Final verification

Before finishing:

- build all three final executables;
- verify that each executable has a valid signature (`codesign --verify`) and runs on Apple Silicon;
- verify the exact byte size of each file;
- run all three executables;
- verify that every production works from beginning to end;
- verify that each production lasts between 50 and 70 seconds;
- verify that each executable works independently without external production assets;
- leave all three final executables and the complete source tree in the requested output location.

Do not finish with only one or two size classes completed. The requested output is the complete set of all three executables.
