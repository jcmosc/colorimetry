/// A color in the Display P3 color space, with gamma-encoded components from 0 to 1.
public struct DisplayP3Color: Hashable, Sendable {
    public var red: Double
    public var green: Double
    public var blue: Double

    /// Creates a color from its components.
    public init(red: Double, green: Double, blue: Double) {
        self.red = red
        self.green = green
        self.blue = blue
    }
}

extension DisplayP3Color {
    /// Creates a color from `color`, gamut mapped to Display P3.
    public init(_ color: OKLCHColor) {
        self.init(linearLight: ColorGamut.displayP3.gamutMappedLinearLightComponents(of: color))
    }

    /// Creates a color from `color`, with each component clipped to the Display P3 gamut.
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
