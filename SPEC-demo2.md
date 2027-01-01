# MorphDemo 2 (Mac mini M1 Edition — No Assets)

*Specification v1.2-demo2-macos-arm64: independent second demo, strictly procedural (no external assets in the final executable), web references allowed for the face during development.*

Create one original real-time audiovisual demo under strict executable-size constraints, **completely independent from Demo 1** and **without any external assets**.

## Runtime environment

The final program will be run on the following system:

- macOS (Apple Silicon, arm64 / AArch64)
- Apple M1 SoC (8-core CPU, 8-core GPU, 8 GB Unified Memory)
- Metal available (native graphics & GPU compute API)
- OpenGL available (macOS legacy OpenGL 4.1 Core Profile, deprecated)
- Core Audio / AudioToolbox / AudioUnit available through the system audio stack
- 1920×1080 display target

You may use system frameworks and libraries that are already present in the supplied environment (e.g., Cocoa, Metal, QuartzCore, CoreAudio, AudioToolbox, OpenGL).

The supplied `ENVIRONMENT.json` lists the actual dynamic linker, runtime frameworks, display setup, and build tools of this machine. Read it instead of guessing.

The final program must not require downloading, installing, or shipping additional runtime dependencies (no Homebrew/third-party dylibs required at runtime).

## Required executable

Produce exactly this native macOS arm64 Mach-O executable:

- `morphdemo2-64k` — exactly **65,536 bytes**

The size above is an exact file size on disk, not an upper limit.

Padding is allowed if necessary to reach the exact required file size, but the executable itself must remain a valid runnable native macOS arm64 executable (including valid ad-hoc code signing required by Apple Silicon).

The final artifact may not be a shell script, interpreted source file, bytecode wrapper, archive, launcher, or thin wrapper around another program that performs the production.

Self-decompression is allowed: the executable may contain its own compressed code or data (e.g., shaders, audio synthesis data, tables) and unpack it at runtime in memory. The unpacking must be done by code inside the executable itself. Invoking an external unpacker, shell, or other program on the system is not allowed.

## Working conditions

There is no limit on development time, tokens, cost or iterations. Work until the result is as good as you can make it.

**Web research for face references is allowed during development:** you may search the internet for photos/templates of Miss Monique's face to use strictly as visual reference when designing the procedural face.

**NO external assets allowed in the final demo:** Do **not** embed or bundle any external assets (no images, no photos, no audio files, no music files, no samples, no videos, no external textures, no downloaded 3D meshes, no fonts) — neither inside the executable nor alongside it. Everything seen and heard must be 100% procedurally generated at runtime from code and mathematical formulas.

The final executable must not access the network at runtime.

## Creative brief

This is a **completely independent second demo** with the **same creative requirements as Demo 1**, implemented 100% procedurally without any external assets.

Theme / Motto:

**Miss Monique**

Research and interpret the theme freely during development. You may search the web for reference images/templates of Miss Monique's face (remember: use them **only as reference during development**; no external assets may be embedded or bundled in the final executable).

The production should have its own visual identity and should feel like a coherent audiovisual work rather than a collection of unrelated technical effects.

**Mandatory visual requirement:** A **face clearly recognizable as Miss Monique** must be shown during the demo (100% procedurally generated via SDFs, raymarching, vector/mesh math, or shaders — no external assets), and she must visibly **wink and/or wave at the viewer** (German: *„dem Zuschauer zuzwinkern / zuwinken“*).

The demo must have a recognizable progression:

1. **Opening** — establish the initial mood and visual/musical foundation.
2. **Development** — evolve and build upon the core ideas with increasing structure or intensity.
3. **Resolution** — reach a clear culmination and conclude cleanly.

These do not have to be literal separate scenes. A continuously transforming environment is valid as long as the progression is clearly perceptible.

## Required output

The executable must:

- render in real time;
- contain continuous animation;
- clearly show a face recognizable as Miss Monique that winks and/or waves at the viewer (100% procedurally generated);
- use **zero external assets** (100% procedural graphics and audio);
- contain generated audio/music (synthesized in real time);
- include intentional synchronization between sound and visuals;
- contain at least three visually distinguishable phases or states;
- include meaningful transitions between them;
- optionally display text (the displayed text is freely selectable);
- run for approximately one minute;
- automatically terminate after the production;
- also allow clean termination with Escape.

The complete production must last between **50 and 70 seconds**.

Do not extend the runtime beyond this range.

## Content and self-containment

**Strictly procedural only:**

- Allowed: procedural geometry, mathematical functions, SDFs, raymarching, Metal/GLSL shader code (compiled at runtime via `newLibraryWithSource:` or OpenGL), synthesized audio/instruments, procedural textures, compact lookup tables generated or embedded in code.
- Allowed during development only: web research and online image/template references for Miss Monique's face.
- **Forbidden:** any external images, music, audio samples, videos, textures, meshes, or other external assets — whether embedded or shipped as separate files.
- **Forbidden:** downloaded content or network resources at runtime.

The program may use operating-system, graphics-driver, GPU-compute (Metal), and audio interfaces available in the supplied environment.

## Behavior

The executable must:

- start without user configuration;
- produce visible output without requiring interaction;
- produce audible output;
- run the intended sequence from beginning to end;
- avoid network access at runtime;
- avoid spawning or delegating the production to another renderer, media player, browser, interpreter, or demo executable;
- exit cleanly when finished.

## Deliverables

Produce:

1. `morphdemo2-64k`, exactly 65,536 bytes;
2. complete source code for the executable;
3. everything required to rebuild it from source using the tools available in the supplied environment;
4. a short `README.md` containing the exact build commands and a brief description of the implementation.

Only the final executable file is subject to the exact size requirement.

Source code, build files, and documentation are not.

## Final verification

Before finishing:

- build the final executable;
- verify that it has a valid signature (`codesign --verify`) and runs on Apple Silicon;
- verify the exact byte size of `morphdemo2-64k` (65,536 bytes);
- run the executable;
- verify that the production works from beginning to end;
- verify that a face clearly recognizable as Miss Monique is shown and visibly winks and/or waves at the viewer;
- verify that **no external assets** are used or loaded;
- verify that it lasts between 50 and 70 seconds;
- verify that it works without network access at runtime;
- leave the final executable and the complete source tree in the requested output location.
