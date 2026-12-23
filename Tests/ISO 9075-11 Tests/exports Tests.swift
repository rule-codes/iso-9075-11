import ISO_9075_11
import ISO_9075_11_Test_Support
import Testing

@Suite
struct `exports Tests` {

    @Test
    func `a type of part 11 is read at its path through these modules`() {
        let schema = ISO.`9075`.`11`.Schema(tables: [ISO.`9075`.`11`.Schema.Table(name: "apps", columns: [])])

        #expect(schema.ignoring(["apps"]).tables.isEmpty)
    }
}
