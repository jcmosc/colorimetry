# Colorimetry

Colorimetry is a Swift package for working with colors in the OkLCh, sRGB, and Display P3 color spaces. Use it to
convert colors between color spaces, map them into a gamut, and measure their difference, luminance, and contrast.

When you convert a color that's outside the gamut of its new color space, Colorimetry reduces the color's chroma to
bring it into gamut. Conversions and gamut mapping produce the same results as
[CSS Color 4](https://www.w3.org/TR/css-color-4/).

## Usage

```swift
import Colorimetry

let color = OKLCHColor(lightness: 0.7, chroma: 0.25, hue: 30)

// Check whether the sRGB gamut contains the color.
let isInSRGB = ColorGamut.sRGB.contains(color)

// Convert the color to sRGB, mapping it into the sRGB gamut.
let srgb = SRGBColor(color)

// Find the most vivid Display P3 color with this lightness and hue.
let mostChromatic = OKLCHColor(DisplayP3Color(OKLCHColor(lightness: 0.7, chroma: 0.5, hue: 30)))

// Check whether the sRGB color looks different from the original.
let isNoticeable = OKLCHColor(srgb).oklabDifference(from: color) >= .justNoticeable

// Get the luminance of the color relative to white.
let luminance = srgb.relativeLuminance

// Check whether the color has enough contrast for text on a white background, as specified in WCAG 2.2 at level AA.
let hasEnoughContrast = srgb.wcagContrastRatio(with: SRGBColor(red: 1, green: 1, blue: 1)) >= .accessibilityText
```

## Adding Colorimetry as a Dependency

To use Colorimetry in a SwiftPM project, add it to the dependencies in your `Package.swift` file:

```swift
let package = Package(
    // name, platforms, products, etc.
    dependencies: [
        .package(url: "https://github.com/jcmosc/colorimetry.git", branch: "main"),
    ],
    targets: [
        .target(
            name: "<target>",
            dependencies: [
                .product(name: "Colorimetry", package: "colorimetry"),
            ]
        ),
    ]
)
```

## License

Colorimetry is available under the MIT License. See [LICENSE](LICENSE).
