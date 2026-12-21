/// A 3 × 3 matrix that transforms one color's components into another's.
struct Matrix {
    typealias Row = (Double, Double, Double)

    var rows: (Row, Row, Row)

    /// Creates a matrix from its rows.
    init(_ first: Row, _ second: Row, _ third: Row) {
        rows = (first, second, third)
    }

    static func * (matrix: Matrix, vector: (Double, Double, Double)) -> (Double, Double, Double) {
        func product(_ row: Row) -> Double {
            row.0 * vector.0 + row.1 * vector.1 + row.2 * vector.2
        }
        return (product(matrix.rows.0), product(matrix.rows.1), product(matrix.rows.2))
    }
}
