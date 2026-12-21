# Colorimetry

Color spaces, the conversions between them, gamuts and luminance.

Colors convert between spaces through D65 XYZ. Converting an out-of-gamut color gamut maps it, by reducing its
chroma until clipping it changes it by less than a just noticeable difference (JND). Conversions and gamut mapping
give the same results as [CSS Color 4](https://www.w3.org/TR/css-color-4/).

## Usage

```swift
import Colorimetry

let color = OKLCHColor(lightness: 0.7, chroma: 0.25, hue: 30)

// Whether sRGB can show the color.
let isInSRGB = ColorGamut.sRGB.contains(color)

// Convert to gamma-encoded sRGB, gamut mapping the color.
let srgb = SRGBColor(color)

// The most chromatic color that Display P3 shows at this lightness and hue.
let mostChromatic = OKLCHColor(DisplayP3Color(OKLCHColor(lightness: 0.7, chroma: 0.5, hue: 30)))

// WCAG 2.2 relative luminance.
let luminance = srgb.relativeLuminance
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
