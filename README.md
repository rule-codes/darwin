# darwin

Use this package when you write code for Apple platforms against the kernel and want the POSIX layer from posix plus what only Darwin has, such as kqueue, full and barrier fsync, and arc4random.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/darwin", branch: "main")`
- `.product(name: "Darwin Kernel", package: "darwin")`

## Products

- `Darwin Kernel` (library)

## Traits

- `Loader`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Darwin_Kernel

- `Apple.Darwin.Random` (typealias)
- `Darwin` (typealias)
