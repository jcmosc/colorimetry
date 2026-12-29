import Colorimetry
import Testing

@Suite
struct SRGBColorTests {
    @Test
    func inGamutColorConvertsToOKLCHAndBack() {
        let color = SRGBColor(red: 0.2, green: 0.5, blue: 0.8)
        let converted = SRGBColor(OKLCHColor(color))

        #expect(abs(converted.red - color.red) < 1e-9)
        #expect(abs(converted.green - color.green) < 1e-9)
        #expect(abs(converted.blue - color.blue) < 1e-9)
    }

    @Test
    func outOfGamutColorIsGamutMappedToItsEdge() {
        let color = OKLCHColor(lightness: 0.7, chroma: 0.4, hue: 145)
        let mapped = OKLCHColor(SRGBColor(color))

        #expect(ColorGamut.sRGB.contains(mapped))
        #expect(!ColorGamut.sRGB.contains(OKLCHColor(lightness: 0.7, chroma: mapped.chroma + 0.02, hue: 145)))
    }

    @Test
    func outOfGamutDisplayP3ColorIsGamutMapped() {
        let color = DisplayP3Color(red: 1, green: 0, blue: 0)
        let converted = SRGBColor(color)

        #expect([converted.red, converted.green, converted.blue].allSatisfy { $0 >= 0 && $0 <= 1 })
        #expect(OKLCHColor(converted).chroma < OKLCHColor(color).chroma)
    }

    @Test
    func outOfGamutComponentsAreClipped() {
        let color = SRGBColor(clipping: OKLCHColor(lightness: 0.9, chroma: 0.4, hue: 145))

        #expect([color.red, color.green, color.blue].allSatisfy { $0 >= 0 && $0 <= 1 })
        #expect([color.red, color.green, color.blue].contains(0))
        #expect([color.red, color.green, color.blue].contains { abs($0 - 1) < 1e-12 })
    }

    @Test
    func contrastRatioIsFromOneToTwentyOneInEitherOrder() {
        let white = SRGBColor(red: 1, green: 1, blue: 1)
        let black = SRGBColor(red: 0, green: 0, blue: 0)

        #expect(abs(white.wcagContrastRatio(with: white).value - 1) < 1e-9)
        #expect(abs(white.wcagContrastRatio(with: black).value - 21) < 1e-9)
        #expect(black.wcagContrastRatio(with: white) == white.wcagContrastRatio(with: black))
    }
}
