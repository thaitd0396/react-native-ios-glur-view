# Changelog

## 0.3.3

- Repository maintenance only. The library code is the same as in 0.3.2.

## 0.3.2

- Add a `Package.swift`, so React Native can link the library with Swift Package Manager.
- Load the blur shaders from the package when it is built with Swift Package Manager.

## 0.3.1

- Disable automatic safe-area padding in the SwiftUI hosting controller on iOS 16.4 and later.
- Size and clip the image to the Glur view bounds so the background fills its container during resizing.
