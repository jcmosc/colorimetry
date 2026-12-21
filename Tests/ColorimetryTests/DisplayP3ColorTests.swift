import Colorimetry
import Testing

@Suite
struct DisplayP3ColorTests {
    @Test
    func inGamutColorConvertsToOKLCHAndBack() {
        let color = DisplayP3Color(red: 0.9, green: 0.3, blue: 0.1)
        let converted = DisplayP3Color(OKLCHColor(color))

        #expect(abs(converted.red - color.red) < 1e-9)
        #expect(abs(converted.green - color.green) < 1e-9)
        #expect(abs(converted.blue - color.blue) < 1e-9)
    }

    @Test
    func outOfGamutColorIsGamutMappedToItsEdge() {
        let color = OKLCHColor(lightness: 0.7, chroma: 0.4, hue: 145)
        let mapped = OKLCHColor(DisplayP3Color(color))

        #expect(ColorGamut.displayP3.contains(mapped))
        #expect(!ColorGamut.displayP3.contains(OKLCHColor(lightness: 0.7, chroma: mapped.chroma + 0.02, hue: 145)))
    }

    @Test
    func outOfGamutComponentsAreClipped() {
        let color = DisplayP3Color(clipping: OKLCHColor(lightness: 0.9, chroma: 0.4, hue: 145))

        #expect([color.red, color.green, color.blue].allSatisfy { $0 >= 0 && $0 <= 1 })
        #expect([color.red, color.green, color.blue].contains(0))
        #expect([color.red, color.green, color.blue].contains { abs($0 - 1) < 1e-12 })
    }
}
