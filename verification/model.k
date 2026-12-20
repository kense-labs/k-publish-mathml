import std;
import publish_mathml from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "<math><mi>x</mi></math>",
        "<math><mn>42</mn></math>",
        "<math><mi>a</mi><mo>=</mo><mn>0</mn></math>",
        "<math><mrow><mi>y</mi></mrow></math>",
        "<math></math>",
        "<math><mi>x</mi>",
        "<mi>x</mi></math>",
        "<math><mi>x</mi</math>",
        "",
        "<math><mo>+</mo></math>",
        "<math><mn>1</mn><mo>+</mo><mn>2</mn></math>",
        "<math><mrow></mrow></math>",
        "<math><mi>a</mi>></math>",
        "<math><mi>b</mi><mo>*</mo><mi>c</mi></math>",
        "<xml><mi>x</mi></xml>",
        "<math><mn>9</mn></math>",
    ];
    let exps: const bool[16] = [
        true, true, true, true,
        false, false, false, false, false,
        true, true, false, false, true, false, true,
    ];
    for i in 0..16 {
        let r = publish_mathml::parse_formula(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.token_count >= 1 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
