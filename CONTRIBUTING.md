# Contributing to Kanata WG9

Thank you for wanting to contribute! This project exists because Fantech doesn't provide a macOS configuration tool for the WG9 mouse.

## How to Contribute

### Bug Reports
- Use the [issue tracker](https://github.com/YOUR_USERNAME/FantechWG9/issues)
- Include: macOS version, mouse firmware version (if known), steps to reproduce
- Screenshots help!

### Feature Requests
- Open an issue with the "enhancement" label
- Describe the use case and expected behavior

### Code Contributions
> **Note:** Source code is not currently public. This is a pre-built binary distribution.

If you have reverse-engineered the WG9 protocol or have Swift/UI improvements, open an issue to discuss.

## Development Setup (when source is available)

```bash
# Clone
git clone https://github.com/YOUR_USERNAME/FantechWG9.git
cd FantechWG9

# Open in Xcode
open Kanata\ WG9.xcodeproj
```

Requirements:
- macOS 14.0+
- Xcode 15+
- Swift 5.9+

## Testing

1. Connect WG9 receiver
2. Wake mouse
3. Build & run in Xcode
4. Test all settings: DPI, polling, buttons, RGB, LOD, etc.
5. Verify settings persist after re-plugging receiver

## Release Process

1. Update version in `Info.plist` (`CFBundleShortVersionString`)
2. Build Release configuration in Xcode
3. Test the .app thoroughly
4. Create git tag: `git tag v1.2.0 && git push origin v1.2.0`
5. GitHub Actions creates the release automatically

## Code Style

- Swift: Follow [Swift API Design Guidelines](https://www.swift.org/documentation/api-design-guidelines/)
- SwiftUI: Use modern APIs (iOS 17+/macOS 14+)
- Commits: Conventional commits (`feat:`, `fix:`, `docs:`, etc.)

## Community

- Be respectful and inclusive
- Help others in issues/discussions
- Share your WG9 configs!

## License

By contributing, you agree your contributions will be licensed under the MIT License.