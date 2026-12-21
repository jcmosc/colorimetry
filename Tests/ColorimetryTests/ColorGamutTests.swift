import Colorimetry
import Testing

@Suite
struct ColorGamutTests {
    @Test(arguments: [
        SRGBColor(red: 1, green: 1, blue: 1),
        SRGBColor(red: 1, green: 0, blue: 0),
        SRGBColor(red: 0, green: 1, blue: 0),
        SRGBColor(red: 0, green: 0, blue: 1),
    ])
    func colorOnTheEdgeOfSRGBIsInGamut(color: SRGBColor) {
        #expect(ColorGamut.sRGB.contains(OKLCHColor(color)))
    }
}
