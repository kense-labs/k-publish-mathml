import std;
import publish_mathml from "..";

fn main() {
    let f = "<math><mi>x</mi><mo>+</mo><mn>1</mn></math>";
    let r = publish_mathml::parse_formula(f);
    assert(r.ok && r.token_count == 3);

    let empty = publish_mathml::parse_formula("<math></math>");
    assert(!empty.ok && empty.rc == 3);
    assert(publish_mathml::mathml_diagnostic(empty.rc) == "empty_mathml_formula");

    let e1 = publish_mathml::parse_formula("<xml/>");
    assert(!e1.ok && e1.rc == 1);
    let e2a = publish_mathml::parse_formula("<math>></math>");
    assert(!e2a.ok && e2a.rc == 2);
    let e2b = publish_mathml::parse_formula("<math><</math>");
    assert(!e2b.ok && e2b.rc == 2);
    assert(publish_mathml::mathml_diagnostic(0) == "ok");
    assert(publish_mathml::mathml_diagnostic(1) == "missing_math_envelope");
    assert(publish_mathml::mathml_diagnostic(2) == "unbalanced_xml_angles");
    print("E2E OK");
}
