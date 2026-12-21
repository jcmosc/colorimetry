extension Matrix {
    /// The matrix from D65 XYZ to the LMS cone responses.
    ///
    /// `XYZtoLMS` in https://www.w3.org/TR/css-color-4/#color-conversion-code
    static let xyzToLMS = Matrix(
        (0.8190224379967030, 0.3619062600528904, -0.1288737815209879),
        (0.0329836539323885, 0.9292868615863434, 0.0361446663506424),
        (0.0481771893596242, 0.2642395317527308, 0.6335478284694309)
    )
}
