# N-API Native Bindings (template)

This disabled template scaffold exposes a getpid demo, not Reactor bindings. Its Kotlin wrapper was removed. It was transliterated from the libc-kotlin pattern
(`native/node-libc/` in [libc-kotlin](https://github.com/KotlinMania/libc-kotlin)) and
generalized: the addon compiles into a reusable `.node` binary that both
targets load.

## Architecture

```
src/js/node-ffi/
├── src/
│   └── ffi_bindings.cpp   — module init + hello-world getpid export
└── dist/
    ├── binding.gyp        — declarative native build settings (one target, ffi_native)
    ├── package.json       — npm package (@kotlinmania/template-native-bindings)
    └── index.js           — loader (Release → Debug fallback)
```

The template ships exactly one exported function (`getpid()`) so that the
Gradle wiring — build, copy into the Kotlin test runtime, `@JsModule` import,
call from a test — is verifiable end-to-end without carrying a library API
surface. Real ports split the registrations into per-header modules the way
libc-kotlin does (`stdio_bindings.cpp`, `unistd_bindings.cpp`, etc.).

## Building

The Gradle `buildNodeFfi` task reads `binding.gyp` through the Java
`NodeFfiBuilder` helper. It installs the declared N-API headers with package
scripts disabled, then compiles the C/C++ sources with the native compiler.

From the project root:

```bash
./gradlew buildNodeFfi -Pproject.ffi.napi=true
```

This produces `src/js/node-ffi/dist/build/Release/ffi_native.node`. The helper uses
Gradle's pinned Node executable and matching, checksum-verified release headers.
Downloaded headers and compilation scratch files stay under this project's
`build/` directory. Offline mode uses already verified headers and fails when
they are unavailable. No separate build-generator runtime is required.

## Output filenames

The Java builder retains the existing convention of stripping a `lib` prefix from
`target_name`, so `target_name = "libc_native"` in libc-kotlin's binding.gyp
produces `c_native.node`, not `libc_native.node`. The template's default
target is `ffi_native` — no stripping, the emitted file is `ffi_native.node`.
If you rename the target to start with "lib" (e.g. `libpng_native`), update
`dist/index.js` to match the stripped filename.

## Usage from Kotlin

The original template used the following example. Its Kotlin wrapper was removed from Reactor; this is not a Reactor binding:

```kotlin
@JsModule("@kotlinmania/template-native-bindings")
public external interface TemplateNativeBindings {
    public fun getpid(): Int
}
```

The Gradle task stages an addon for Node tests. Align the template package and loader with project.ffi.name before use.

## Renames for a real port

To generalize this directory for a crate (e.g. a `png` port with
`project.ffi.name=Png`):

1. `` → `native/node-png/`
2. `binding.gyp`: `target_name` → `png_native`
3. `dist/package.json`: `name` → `@kotlinmania/png-native-bindings`
4. `dist/index.js`: both filename references → `png_native.node`
5. `src/ffi_bindings.cpp`: rename + replace the `getpid` registration; the
   `NODE_API_MODULE(<target>, Init)` first argument must match binding.gyp's
   `target_name`
6. Kotlin: provide a port-specific bridge when needed; the template wrapper is absent here.
7. `../../../build.gradle.kts`: task names carry the capitalized lib name
   (`buildNodeFfi` → `buildNodePng`); they derive from `project.ffi.name`,
   so a single property change cascades.
