/// The perceptual difference between two colors.
///
/// A color difference is the distance between two colors in the Oklab color space, known as ΔE OK. To measure the
/// difference between two colors, use ``OKLCHColor/oklabDifference(from:)``.
///
/// To make sure that an observer can tell two colors apart, choose colors with a difference of at least
/// ``justNoticeable``:
///
/// ```swift
/// let color = OKLCHColor(lightness: 0.7, chroma: 0.1, hue: 30)
/// let other = OKLCHColor(lightness: 0.8, chroma: 0.1, hue: 30)
/// let isNoticeable = color.oklabDifference(from: other) >= .justNoticeable
/// // isNoticeable == true
/// ```
public struct OKLabColorDifference: Hashable, Comparable, Sendable, ExpressibleByFloatLiteral {
    /// The distance between the two colors in the Oklab color space.
    ///
    /// A value of `0` means that the colors are the same.
    public var value: Double

    /// Creates a color difference with the value you specify.
    public init(_ value: Double) {
        self.value = value
    }

    public init(floatLiteral value: Double) {
        self.init(value)
    }

    public static func < (lhs: OKLabColorDifference, rhs: OKLabColorDifference) -> Bool {
        lhs.value < rhs.value
    }
}

extension OKLabColorDifference {
    /// The smallest difference that an observer can notice.
    ///
    /// This threshold is a ΔE OK of 0.02.
    public static let justNoticeable: OKLabColorDifference = 0.02
}

extension OKLCHColor {
    /// Returns the perceptual difference between this color and another color.
    ///
    /// This method measures the distance between the two colors in the Oklab color space. The calculation, known as
    /// ΔE OK, is specified in [CSS Color 4](https://www.w3.org/TR/css-color-4/#color-difference-OK).
    ///
    /// - Parameter other: The color to compare with this color.
    public func oklabDifference(from other: OKLCHColor) -> OKLabColorDifference {
        let (lightness, a, b) = oklab
        let (otherLightness, otherA, otherB) = other.oklab
        let differences = (lightness - otherLightness, a - otherA, b - otherB)
        return OKLabColorDifference(
            (differences.0 * differences.0 + differences.1 * differences.1 + differences.2 * differences.2)
                .squareRoot()
        )
    }
}
