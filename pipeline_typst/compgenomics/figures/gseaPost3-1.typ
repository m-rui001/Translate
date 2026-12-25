// GSEA 后处理基因表达热图：10 个样本（CTRL_3..CASE_2）× 多个基因，含 group/source_name 注释条、聚类树、色标与基因名。原图 1536×960。
#set page(width: 16cm, height: 10cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 16.0 / 1536
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 43758.5453))
#let cmap(v) = {
  let t = calc.max(0, calc.min(1, v / 2.4))
  let pal = (rgb("#1a3a8a"), rgb("#2a6ab0"), rgb("#6a9ad0"), rgb("#b8c8d8"), rgb("#fff0a0"), rgb("#ffe070"), rgb("#ffa030"), rgb("#e84010"), rgb("#a00000"))
  pal.at(calc.max(0, calc.min(8, int(calc.floor(t * 8 + 0.5)))))
}
#let samples = ("CTRL_3", "CTRL_5", "CTRL_2", "CTRL_1", "CTRL_4", "CASE_5", "CASE_3", "CASE_4", "CASE_1", "CASE_2")
#let genes = ("VLD..., APOBR, RBP1", "A", "B", "APOL1", "APOA4", "APOC3", "PLCG2, CETP", "CETP", "APOE", "LPA", "PON1", "PON3", "LCAT", "APOA2", "APOH", "APOA1", "APOC1", "APOC4", "APOC2", "APOA5", "HPR", "APOC3, APOC2", "APOC2", "APOB", "ANGPTL3", "SAA3", "SAA2", "SAA1", "LDLR", "LPL")

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(1536, 960), fill: white, stroke: none)
  // 顶部聚类树
  let hx0 = 180
  let hx1 = 1080
  let hy0 = 120
  let hy1 = 800
  let ncol = 10
  let cw = (hx1 - hx0) / ncol
  let lx(i) = hx0 + (i + 0.5) * cw
  draw.line(P(lx(0), 100), P(lx(0), 72), P(lx(1), 72), P(lx(1), 100), stroke: 1.8pt + black)
  draw.line(P(lx(2), 100), P(lx(2), 64), P(lx(3), 64), P(lx(3), 100), stroke: 1.8pt + black)
  draw.line(P(lx(3), 64), P(lx(3), 54), P(lx(4), 54), P(lx(4), 100), stroke: 1.8pt + black)
  draw.line(P((lx(0) + lx(1)) / 2, 72), P((lx(0) + lx(1)) / 2, 30), P((lx(2) + lx(4)) / 2 - 14, 30), P((lx(2) + lx(4)) / 2 - 14, 54), stroke: 1.8pt + black)
  draw.line(P(lx(5), 100), P(lx(5), 74), P(lx(6), 74), P(lx(6), 100), stroke: 1.8pt + black)
  draw.line(P(lx(7), 100), P(lx(7), 62), P(lx(8), 62), P(lx(8), 100), stroke: 1.8pt + black)
  draw.line(P(lx(8), 62), P(lx(8), 48), P(lx(9), 48), P(lx(9), 100), stroke: 1.8pt + black)
  draw.line(P((lx(5) + lx(6)) / 2, 74), P((lx(5) + lx(6)) / 2, 20), P((lx(7) + lx(9)) / 2, 20), P((lx(7) + lx(9)) / 2, 48), stroke: 1.8pt + black)
  // 注释条 group
  for c in range(ncol) {
    let col = if c < 5 { rgb("#c070f0") } else { rgb("#00c8c8") }
    draw.rect(P(hx0 + c * cw, 100), P(hx0 + (c + 1) * cw, 122), fill: col, stroke: none)
  }
  draw.content(P(hx1 + 8, 104), text(size: 6.2pt, weight: "bold")[分组], anchor: "west")
  // 注释条 source_name
  for c in range(ncol) {
    let col = if c < 5 { rgb("#f08070") } else { rgb("#8ad020") }
    draw.rect(P(hx0 + c * cw, 124), P(hx0 + (c + 1) * cw, 146), fill: col, stroke: none)
  }
  draw.content(P(hx1 + 8, 128), text(size: 6.2pt, weight: "bold")[来源名称], anchor: "west")
  // 热图
  let hy0b = 148
  let nrow = 30
  let ch = (hy1 - hy0b) / nrow
  for c in range(ncol) {
    for r in range(nrow) {
      // 行基表达模式 + 样本组差异
      let base = 2 * calc.sin(r * 0.7 + 0.4) + (rnd(r * 7, 2) - 0.5)
      let grp = if c < 5 { if r in (2, 3) { 1.2 } else { -0.6 } } else { if r in (2, 3) { -1.0 } else { 0.7 } }
      if r == 28 { grp = if c < 5 { -0.5 } else { 1.8 } }
      let v = base + grp + (rnd(c * 11 + r * 5, 3) - 0.5) * 1.2
      draw.rect(P(hx0 + c * cw, hy0b + r * ch), P(hx0 + (c + 1) * cw, hy0b + (r + 1) * ch), fill: cmap(v), stroke: none)
    }
  }
  draw.rect(P(hx0, hy0b), P(hx1, hy1), fill: none, stroke: 1.8pt + black)
  // 左侧行聚类树（示意）
  for k in range(15).map(k => k * 2) {
    let y1 = hy0b + k * ch
    let y2 = hy0b + calc.min(k + 1, nrow - 1) * ch
    draw.line(P(hx0, y1), P(160 - 16 * (calc.rem(k, 6)), y1), P(160 - 16 * (calc.rem(k, 6)), y2), P(hx0, y2), stroke: 1.4pt + black)
  }
  draw.line(P(140, hy0b), P(100, hy0b), P(100, hy1), P(140, hy1), stroke: 1.8pt + black)
  // 基因名（右侧）
  let glabels = ("VLD...", "APOBR", "RBP1", "APOL1", "APOA4", "APOC3", "PLCG2", "CETP", "APOE", "LPA", "PON1", "PON3", "LCAT", "APOA2", "APOH", "APOA1", "APOC1", "APOC4", "APOC2", "APOA5", "HPR", "APOC3", "APOC2", "APOB", "ANGPTL3", "SAA3", "SAA2", "SAA1", "LDLR", "LPL")
  for (r, s) in glabels.enumerate() {
    draw.content(P(hx1 + 8, hy0b + (r + 0.5) * ch), text(size: 4.4pt)[#s], anchor: "west")
  }
  // 底部样本名（旋转 90°）
  for (c, s) in samples.enumerate() {
    draw.content(P(hx0 + (c + 0.55) * cw, hy1 + 10), text(size: 6.2pt, rot(-90deg, reflow: true)[#s]), anchor: "west")
  }
  // 右侧色标
  let cx = 1230
  let cy0 = 130
  let cy1 = 470
  for k in range(28) {
    let v = 2.4 - 4.8 * k / 28
    draw.rect(P(cx, cy0 + k * (cy1 - cy0) / 28), P(cx + 32, cy0 + (k + 1) * (cy1 - cy0) / 28), fill: cmap(v), stroke: none)
  }
  for (v, s) in ((2, "2"), (1, "1"), (0, "0"), (-1, "-1"), (-2, "-2")) {
    draw.content(P(cx + 40, cy0 + (2.4 - v) / 4.8 * (cy1 - cy0)), text(size: 5.9pt)[#s], anchor: "west")
  }
  draw.content(P(cx, 530), text(size: 6.2pt, weight: "bold")[分组], anchor: "west")
  draw.rect(P(cx, 556), P(cx + 30, 586), fill: rgb("#00c8c8"))
  draw.content(P(cx + 40, 562), text(size: 5.9pt)[CASE], anchor: "west")
  draw.rect(P(cx, 592), P(cx + 30, 622), fill: rgb("#c070f0"))
  draw.content(P(cx + 40, 598), text(size: 5.9pt)[CTRL], anchor: "west")
  draw.content(P(cx, 664), text(size: 6.2pt, weight: "bold")[来源名称], anchor: "west")
  draw.rect(P(cx, 690), P(cx + 30, 720), fill: rgb("#8ad020"))
  draw.content(P(cx + 40, 696), text(size: 5.9pt)[转移性癌症], anchor: "west")
  draw.rect(P(cx, 726), P(cx + 30, 756), fill: rgb("#f08070"))
  draw.content(P(cx + 40, 732), text(size: 5.9pt)[正常结肠], anchor: "west")
})
