/// A color in the Display P3 color space.
///
/// The red, green, and blue components are gamma encoded, and range from `0` to `1`.
public struct DisplayP3Color: Hashable, Sendable {
    /// The amount of red in the color.
    public var red: Double

    /// The amount of green in the color.
    public var green: Double

    /// The amount of blue in the color.
    public var blue: Double

    /// Creates a color from red, green, and blue component values.
    public init(red: Double, green: Double, blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
    }
}

extension DisplayP3Color {
    /// Creates a Display P3 color from an OkLCh color, mapping it into the Display P3 gamut.
    ///
    /// If the color is outside the Display P3 gamut, this initializer reduces its chroma to bring it into gamut. To
    /// clip the color's components instead, use ``init(clipping:)``.
    public init(_ color: OKLCHColor) {
        self.init(linearLight: ColorGamut.displayP3.gamutMappedLinearLightComponents(of: color))
    }

    /// Creates a Display P3 color from an OkLCh color, clipping each component to the Display P3 gamut.
    ///
    /// To preserve the lightness and hue of a color that's outside the gamut more closely, use ``init(_:)`` instead.
    public init(clipping color: OKLCHColor) {
        self.init(linearLight: ColorGamut.displayP3.clippedLinearLightComponents(of: color))
    }
}

extension DisplayP3Color {
    /// Creates a color from linear-light components.
    init(linearLight components: (Double, Double, Double)) {
        self.init(
            red: SRGBTransferFunction.gammaEncoded(components.0),
            green: SRGBTransferFunction.gammaEncoded(components.1),
            blue: SRGBTransferFunction.gammaEncoded(components.2)
        )
    }

    /// The linear-light components.
    var linearLightComponents: (Double, Double, Double) {
        (
            SRGBTransferFunction.linearLight(red),
            SRGBTransferFunction.linearLight(green),
            SRGBTransferFunction.linearLight(blue)
        )
    }
}
