// 图 16.2 —— 贝叶斯句法分析中的概率上下文无关文法与推导树（原图 974×1366）
#import "_kit.typ": *
#let W = 974
#let H = 1366
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, arr, circle) = (K.rect, K.txt, K.ln, K.arr, K.circle)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.2pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 左侧语法规则列表
    txt(20, 30, [(一只) 语法], size: 9pt)
    let rules = (
      "S -> NP VP  [1.0]", "NP -> Det N  [0.6]", "NP -> N  [0.4]", "VP -> V NP  [0.7]", "VP -> V  [0.3]",
      "Det -> the  [0.5]", "Det -> 一只  [0.5]", "N -> 狗  [0.2]", "N -> 猫  [0.2]", "N -> park  [0.2]", "N -> ball  [0.4]",
      "V -> chased  [0.4]", "V -> saw  [0.3]", "V -> ran  [0.3]", "PP -> P NP  [1.0]", "P -> 在  [0.5]", "P -> 带有  [0.5]"
    )
    for (i, r) in rules.enumerate() { txt(20, 58 + i * 22, r, size: 7.2pt, anchor: "west") }
    // 右侧两棵树 (b)
    txt(330, 30, [(b) 分析 1], size: 9pt)
    let tree(x0, y0, label, children) = {
      txt(x0, y0, label, size: 8pt)
      if children.len() > 0 {
        let n = children.len()
        ln((x0, y0 + 8), (x0, y0 + 26), stroke: st(ink, 0.7pt))
        ln((x0 - (n - 1) * 20, y0 + 40), (x0 + (n - 1) * 20, y0 + 40), stroke: st(ink, 0.7pt))
        for (i, c) in children.enumerate() {
          let cx = x0 + (i - (n - 1) / 2.0) * 40
          ln((x0, y0 + 26), (cx, y0 + 40), stroke: st(ink, 0.7pt))
          tree(cx, y0 + 58, c, ())
        }
      }
    }
    tree(420, 50, "S", ("NP", "VP"))
    tree(360, 120, "NP", ("Det", "N")); tree(480, 120, "VP", ("V", "NP"))
    tree(360, 190, "Det", ("the",)); tree(380, 250, "N", ("狗",)); tree(460, 190, "V", ("chased",)); tree(520, 190, "NP", ("N",))
    tree(520, 250, "N", ("ball",))
    txt(330, 340, [(c) 分析 2], size: 9pt)
    tree(420, 370, "S", ("NP", "VP"))
    tree(360, 440, "NP", ("N",)); tree(480, 440, "VP", ("V", "PP"))
    tree(380, 500, "N", ("dogs",)); tree(460, 500, "V", ("ran",)); tree(530, 500, "PP", ("P", "NP"))
    tree(530, 570, "P", ("在",)); tree(590, 570, "NP", ("N",)); tree(590, 640, "N", ("park",))
    // 下方：概率注释表与柱状图
    rect(40, 760, 900, 1090, fill: rgb("#f4f4f4"), stroke: st(ink, 0.8pt))
    txt(60, 800, [(d) 图表分析: 分配概率至每规则和相乘], size: 9pt)
    for (i, s) in ([$P("S" -> "NP VP") = 1.0$], [$P("NP" -> "Det N") = 0.6$], [$P("VP" -> "V NP") = 0.7$], [$P("Det" -> "the") = 0.5$], [$P("N" -> "dog") = 0.2$], [$P("V" -> "chased") = 0.4$], [$P("N" -> "ball") = 0.4$]).enumerate() {
      txt(70, 840 + i * 30, s, size: 8pt, anchor: "west")
    }
    // 底部柱状图
    let bx = 80; let by = 1130; let bw = 760; let bh = 190
    ln((bx, by + bh), (bx + bw, by + bh), stroke: st(ink, 0.9pt)); ln((bx, by), (bx, by + bh), stroke: st(ink, 0.9pt))
    for i in range(8) {
      let hh = 40 + calc.rem(i * 31 + 17, 140)
      rect(bx + 30 + i * 88, by + bh - hh, bx + 78 + i * 88, by + bh, fill: rgb("#333333"), stroke: none)
    }
  })
}
