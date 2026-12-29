/// The ratio of the relative luminance of two colors.
///
/// The Web Content Accessibility Guidelines (WCAG) use the contrast ratio to specify how much contrast people need to
/// read text and identify controls. The ratio ranges from `1`, for two colors with the same luminance, to `21`, for
/// black and white. To calculate the ratio for two colors, use ``SRGBColor/wcagContrastRatio(with:)``.
///
/// Compare a contrast ratio with ``accessibilityText`` or ``accessibilityNonText`` to determine whether it meets the
/// requirements of WCAG 2.2 at level AA:
///
/// ```swift
/// let text = SRGBColor(red: 0.2, green: 0.2, blue: 0.2)
/// let background = SRGBColor(red: 1, green: 1, blue: 1)
/// let hasEnoughContrast = text.wcagContrastRatio(with: background) >= .accessibilityText
/// // hasEnoughContrast == true
/// ```
public struct WCAGContrastRatio: Hashable, Comparable, Sendable, ExpressibleByFloatLiteral, ExpressibleByIntegerLiteral
{
    /// The first term of the ratio, where the second term is 1.
    ///
    /// For example, the value is `4.5` for a contrast ratio of 4.5:1.
    public var value: Double

    /// Creates a contrast ratio of the value you specify to 1.
    public init(_ value: Double) {
        self.value = value
    }

    public init(floatLiteral value: Double) {
        self.init(value)
    }

    public init(integerLiteral value: Int) {
        self.init(Double(value))
    }

    public static func < (lhs: WCAGContrastRatio, rhs: WCAGContrastRatio) -> Bool {
        lhs.value < rhs.value
    }
}

extension WCAGContrastRatio {
    /// The minimum contrast ratio between text and its background.
    ///
    /// This ratio of 4.5:1 applies to text that's smaller than large text. It's specified at level AA in WCAG 2.2,
    /// [Success Criterion 1.4.3 Contrast (Minimum)](https://www.w3.org/TR/WCAG22/#contrast-minimum).
    public static let accessibilityText: WCAGContrastRatio = 4.5

    /// The minimum contrast ratio between a user interface component or graphic and the colors next to it.
    ///
    /// This ratio of 3:1 applies to the visual information that people need to identify a component, its state, or the
    /// content of a graphic. It's specified at level AA in WCAG 2.2,
    /// [Success Criterion 1.4.11 Non-text Contrast](https://www.w3.org/TR/WCAG22/#non-text-contrast).
    public static let accessibilityNonText: WCAGContrastRatio = 3
}

extension SRGBColor {
    /// Returns the contrast ratio between this color and another color.
    ///
    /// The result is the same regardless of which color is lighter. The contrast ratio is defined in
    /// [WCAG 2.2](https://www.w3.org/TR/WCAG22/#dfn-contrast-ratio).
    ///
    /// - Parameter other: The color to compare with this color.
    public func wcagContrastRatio(with other: SRGBColor) -> WCAGContrastRatio {
        let (luminance, otherLuminance) = (relativeLuminance, other.relativeLuminance)
        return WCAGContrastRatio((max(luminance, otherLuminance) + 0.05) / (min(luminance, otherLuminance) + 0.05))
    }
}
