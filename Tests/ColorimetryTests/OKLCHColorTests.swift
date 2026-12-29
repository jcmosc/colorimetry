import Colorimetry
import Testing

@Suite
struct OKLCHColorTests {
    @Test(arguments: [0.0, 0.5, 1.0])
    func achromaticColorHasAHueOfZero(component: Double) {
        let color = OKLCHColor(SRGBColor(red: component, green: component, blue: component))

        #expect(color.hue == 0)
    }

    @Test
    func hueIsFromZeroUpTo360() {
        let color = OKLCHColor(SRGBColor(red: 0.8, green: 0.2, blue: 0.5))

        #expect(color.hue >= 0 && color.hue < 360)
    }

    @Test
    func differenceIsTheDistanceInOklab() {
        let color = OKLCHColor(lightness: 0.5, chroma: 0.3, hue: 0)
        let other = OKLCHColor(lightness: 0.5, chroma: 0.4, hue: 90)

        #expect(abs(color.oklabDifference(from: other).value - 0.5) < 1e-9)
    }

    @Test
    func differenceIgnoresAPowerlessHue() {
        let color = OKLCHColor(lightness: 0.5, chroma: 0, hue: 0)
        let other = OKLCHColor(lightness: 0.7, chroma: 0, hue: 180)

        #expect(abs(color.oklabDifference(from: other).value - 0.2) < 1e-9)
    }
}
