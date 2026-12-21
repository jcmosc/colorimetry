#if canImport(Darwin)
import Darwin
#elseif canImport(Glibc)
import Glibc
#elseif canImport(Musl)
import Musl
#endif

/// A color in the OkLCh color space, the polar form of Oklab.
public struct OKLCHColor: Hashable, Sendable {
    /// The perceived lightness, from 0 for black to 1 for white.
    public var lightness: Double

    /// The chroma, from 0 for an achromatic color.
    public var chroma: Double

    /// The hue angle, in degrees from 0 up to 360.
    ///
    /// The hue is powerless when the chroma is 0, and conversions into OkLCh give a powerless hue as 0.
    public var hue: Double

    /// Creates a color from its components.
    public init(lightness: Double, chroma: Double, hue: Double) {
        self.lightness = lightness
        self.chroma = chroma
        self.hue = hue
    }
}

extension OKLCHColor {
    /// Creates a color from `color`.
    public init(_ color: SRGBColor) {
        self.init(linearLight: color.linearLightComponents, in: .sRGB)
    }

    /// Creates a color from `color`.
    public init(_ color: DisplayP3Color) {
        self.init(linearLight: color.linearLightComponents, in: .displayP3)
    }
}

extension OKLCHColor {
    /// Creates a color from linear-light components in a gamut's color space.
    init(linearLight components: (Double, Double, Double), in gamut: ColorGamut) {
        let xyz =
            switch gamut {
            case .sRGB:
                Matrix.linearLightSRGBToXYZ * components
            case .displayP3:
                Matrix.linearLightDisplayP3ToXYZ * components
            }
        self.init(xyz: xyz)
    }

    /// Creates a color from D65 XYZ components.
    init(xyz: (Double, Double, Double)) {
        // https://www.w3.org/TR/css-color-4/#color-conversion-code
        let (long, medium, short) = Matrix.xyzToLMS * xyz
        let (lightness, a, b) = Matrix.lmsToOklab * (cbrt(long), cbrt(medium), cbrt(short))
        let chroma = (a * a + b * b).squareRoot()
        let hue = atan2(b, a) * 180 / .pi
        self.init(lightness: lightness, chroma: chroma, hue: chroma <= 0.000004 ? 0 : hue < 0 ? hue + 360 : hue)
    }

    /// The Oklab components.
    var oklab: (lightness: Double, a: Double, b: Double) {
        (lightness, chroma * cos(hue * .pi / 180), chroma * sin(hue * .pi / 180))
    }

    /// The D65 XYZ components.
    var xyz: (Double, Double, Double) {
        // https://www.w3.org/TR/css-color-4/#color-conversion-code
        let (cubeRootLong, cubeRootMedium, cubeRootShort) = Matrix.oklabToLMS * oklab
        let long = pow(cubeRootLong, 3)
        let medium = pow(cubeRootMedium, 3)
        let short = pow(cubeRootShort, 3)
        return Matrix.lmsToXYZ * (long, medium, short)
    }

    /// The color difference ΔEOK between two colors.
    ///
    /// https://www.w3.org/TR/css-color-4/#color-difference-OK
    func deltaEOK(from other: OKLCHColor) -> Double {
        let (lightness, a, b) = oklab
        let (otherLightness, otherA, otherB) = other.oklab
        let differences = (lightness - otherLightness, a - otherA, b - otherB)
        return (differences.0 * differences.0 + differences.1 * differences.1 + differences.2 * differences.2)
            .squareRoot()
    }
}
