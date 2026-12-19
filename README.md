# reactor-kotlin
[![GitHub](https://img.shields.io/badge/GitHub-KotlinMania%2Freactor--kotlin-blue?logo=github)](https://github.com/KotlinMania/reactor-kotlin)
[![Kotlin Multiplatform](https://img.shields.io/badge/Kotlin-Multiplatform-7F52FF?logo=kotlin&logoColor=white)](https://kotlinlang.org/docs/multiplatform.html)
![Port status](https://img.shields.io/badge/port-work%20in%20progress-orange)
[![Upstream](https://img.shields.io/badge/upstream-reactor%2Freactor--core-blue)](https://github.com/reactor/reactor-core)
[![Manual CI](https://img.shields.io/github/actions/workflow/status/KotlinMania/reactor-kotlin/ci.yml?branch=main&label=manual%20CI)](https://github.com/KotlinMania/reactor-kotlin/actions)

A Kotlin Multiplatform port of [Reactor Core](https://github.com/reactor/reactor-core).
A [KotlinMania](https://github.com/KotlinMania) project by
[Sydney Renee (@sydneyrenee)](https://github.com/sydneyrenee) and The Solace Project.

All credit for the original project and its design belongs to its authors.

## Porting status

This is an early work-in-progress port. The repository currently contains
build scaffolding; the Reactor implementation has not yet been translated.
Platform configuration does not imply a working or tested port on those targets.

## About Reactor Core

Upstream Reactor Core is a non-blocking Reactive Streams foundation for the JVM,
with a Reactive Extensions-inspired API and event streaming support.
See the [upstream README](https://github.com/reactor/reactor-core#readme)
and [reference documentation](https://projectreactor.io/docs/core/release/reference/)
for the original project.

## Upstream concepts

Reactor Core's README introduces two Reactive Streams publishers:

- **Flux** represents a sequence of zero to many values.
- **Mono** represents a sequence of zero or one value.

Operators build asynchronous pipelines, while schedulers control where work
runs. Reactive Streams backpressure lets a subscriber signal demand to a
publisher. These describe the upstream project, not implemented APIs here.

Explore the upstream [reference guide](https://projectreactor.io/docs/core/release/reference/docs/index.html),
[API documentation](https://projectreactor.io/docs/core/release/api/), and
[Flux and Mono hands-on guide](https://github.com/reactor/lite-rx-api-hands-on).

## Project layout

- `gradle.properties` and `build.gradle.kts` configure the multiplatform build.
- `buildSrc/` contains shared build support.
- `src/` contains platform source sets and scaffolding.
- `kotlin-js-store/` holds Kotlin/JS tooling pins and a Yarn lockfile.
- [BUILD_TARGETS.md](BUILD_TARGETS.md) documents the target configuration.

## Building

The Gradle wrapper configures the project. For a basic configuration and JVM
compilation check:

```sh
./gradlew help compileKotlinJvm
```

This check alone does not validate the Reactor implementation or other targets.

## Licensing

Upstream Reactor Core is licensed under the [Apache License 2.0](https://github.com/reactor/reactor-core/blob/main/LICENSE).
The port's license and inherited publication metadata remain to be resolved.
