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
}
