namespace publish_mathml;

import std;
import .internal.publish_mathml_core;

struct MathMlFormula {
    ok:          bool = false,
    rc:          i64  = 0,
    token_count: i64  = 0,
}

inline fn mathml_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_math_envelope"; }
    if rc == 2 { return "unbalanced_xml_angles"; }
    return "empty_mathml_formula";
}

inline fn parse_formula(xml: const u8[:]) -> MathMlFormula {
    if publish_mathml_core::find_m(xml, 0, "<math") < 0 || publish_mathml_core::find_m(xml, 0, "</math>") < 0 {
        return MathMlFormula { ok: false, rc: 1, .. };
    }
    var depth: i64 = 0;
    for i in 0..xml.len {
        if xml[i] == 60 { depth += 1; }
        else if xml[i] == 62 { depth -= 1; if depth < 0 { return MathMlFormula { ok: false, rc: 2, .. }; } }
    }
    if depth != 0 { return MathMlFormula { ok: false, rc: 2, .. }; }
    let tokens = publish_mathml_core::count_m(xml, "<mi>") + publish_mathml_core::count_m(xml, "<mn>") + publish_mathml_core::count_m(xml, "<mo>");
    if tokens <= 0 {
        return MathMlFormula { ok: false, rc: 3, .. };
    }
    return MathMlFormula { ok: true, rc: 0, token_count: tokens };
}
