import std;
import publish_mathml from "..";

fn main() {
    let f = "<math><mi>x</mi><mo>+</mo><mn>1</mn></math>";
    let r = publish_mathml::parse_formula(f);
    assert(r.ok && r.token_count == 3);

    let empty = publish_mathml::parse_formula("<math></math>");
    assert(!empty.ok && empty.rc == 3);
    assert(publish_mathml::mathml_diagnostic(empty.rc) == "empty_mathml_formula");
    print("E2E OK");
}
