/// The range of colors that a display can show.
public enum ColorGamut: Hashable, Sendable, CaseIterable {
    /// The sRGB gamut.
    case sRGB

    /// The Display P3 gamut.
    ///
    /// This gamut contains all of the colors in the sRGB gamut.
    case displayP3

    /// Returns a Boolean value that indicates whether the gamut contains a color.
    public func contains(_ color: OKLCHColor) -> Bool {
        let (linearLightRed, linearLightGreen, linearLightBlue) = linearLightComponents(of: color)
        return [linearLightRed, linearLightGreen, linearLightBlue].allSatisfy { $0 >= -1e-6 && $0 <= 1 + 1e-6 }
    }
}

extension ColorGamut {
    /// The linear-light components of `color` in the gamut's color space, which lie outside 0 to 1 when it's out of
    /// gamut.
    func linearLightComponents(of color: OKLCHColor) -> (Double, Double, Double) {
        switch self {
        case .sRGB:
            Matrix.xyzToLinearLightSRGB * color.xyz
        case .displayP3:
            Matrix.xyzToLinearLightDisplayP3 * color.xyz
        }
    }

    /// The linear-light components of `color` in the gamut's color space, each clipped to 0 to 1.
    func clippedLinearLightComponents(of color: OKLCHColor) -> (Double, Double, Double) {
        func clipped(_ component: Double) -> Double {
            min(max(component, 0), 1)
        }
        let (linearLightRed, linearLightGreen, linearLightBlue) = linearLightComponents(of: color)
        return (clipped(linearLightRed), clipped(linearLightGreen), clipped(linearLightBlue))
    }

    /// The linear-light components of `color`, gamut mapped by reducing its chroma until clipping it changes it by
    /// less than a just noticeable difference (JND).
    ///
    /// Binary Search Gamut Mapping with Local MINDE, https://www.w3.org/TR/css-color-4/#GMA-Binary-local-MINDE
    func gamutMappedLinearLightComponents(of color: OKLCHColor) -> (Double, Double, Double) {
        if color.lightness >= 1 {
            return (1, 1, 1)
        }
        if color.lightness <= 0 {
            return (0, 0, 0)
        }
        if contains(color) {
            return clippedLinearLightComponents(of: color)
        }

        let justNoticeableDifference = 0.02
        let epsilon = 0.0001
        func clippedDeltaEOK(_ clipped: (Double, Double, Double), from color: OKLCHColor) -> Double {
            OKLCHColor(linearLight: clipped, in: self).deltaEOK(from: color)
        }

        var current = color
        var clipped = clippedLinearLightComponents(of: current)
        if clippedDeltaEOK(clipped, from: current) < justNoticeableDifference {
            return clipped
        }

        var minimum = 0.0
        var maximum = color.chroma
        var minimumIsInGamut = true
        while maximum - minimum > epsilon {
            let chroma = (minimum + maximum) / 2
            current.chroma = chroma
            if minimumIsInGamut && contains(current) {
                minimum = chroma
                continue
            }
            clipped = clippedLinearLightComponents(of: current)
            let deltaEOK = clippedDeltaEOK(clipped, from: current)
            if deltaEOK < justNoticeableDifference {
                if justNoticeableDifference - deltaEOK < epsilon {
                    return clipped
                }
                minimumIsInGamut = false
                minimum = chroma
            } else {
                maximum = chroma
            }
        }
        return clipped
    }
}
