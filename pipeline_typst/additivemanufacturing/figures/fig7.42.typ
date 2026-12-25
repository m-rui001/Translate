// =====================================================================
// 图 7.42 —— 所有经 HIP 处理试样的应力–应变曲线
// 原图：figures/fig7.42.jpg（778×559）
// 结构：左侧主图（应力 MPa vs 应变 %，0–950 MPa / 0–1.6%），
//       多条近乎重合的试样曲线；右侧 23 条试样编号图例。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 778
#let H = 559
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let x0 = 42
#let x1 = 648
#let y0 = 500
#let y1 = 44
#let fx(v) = x0 + v / 1.6 * (x1 - x0)
#let fy(v) = y0 - v / 950 * (y0 - y1)

#let curve(pts) = pl(pts.map(p => (fx(p.at(0)), fy(p.at(1)))), stroke: st(rgb("#8a6a50"), 0.7pt))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(345, 18, [应力—应变曲线——所有试样经 HIP], size: 14pt, fill: black, weight: "bold")

  // 网格与刻度
  for k in range(0, 9) {
    let v = k * 100
    ln((x0, fy(v)), (x1, fy(v)), stroke: st(rgb("#cfcfcf"), 0.7pt))
    txt(x0 - 6, fy(v), str(v), size: 7.5pt, anchor: "east")
  }
  for k in range(0, 9) {
    let t = k * 0.2
    ln((fx(t), y1), (fx(t), y0), stroke: st(rgb("#cfcfcf"), 0.7pt))
    txt(fx(t), y0 + 14, [#(t * 100)%], size: 7.5pt)
  }
  ln((x0, y1), (x0, y0), stroke: st(rgb("#333333"), 1pt))
  ln((x0, y0), (x1, y0), stroke: st(rgb("#333333"), 1pt))
  draw.content(P(14, 270), anchor: "center", rotate(-90deg, reflow: true, text(size: 10pt, fill: black, weight: "bold")[应力（MPa）]))
  txt(345, 530, [应变（%）], size: 10pt, fill: black, weight: "bold")

  // 23 条互有细微差别的曲线（先弹性段，再屈服平台，最后断裂）
  let names = (
    "BP3-Z2", "BP3-Z3", "BP3-Z4", "BP2-Z1", "BP2-Z2", "BP2-Z3", "BP2-Z4", "BP1-Z1",
    "BP1-Z2", "BP1-Z3", "BP1-Z4", "BP3-XZ3", "BP3-X14", "BP3-Y34", "BP3-Y12",
    "BP2-X14", "BP2-Y34", "BP2-XZ3", "BP2-Y12", "BP1-X14", "BP1-Y34", "BP1-XZ3", "BP1-Y12",
  )
  let cols = (
    rgb("#7a4a3a"), rgb("#8a6a3a"), rgb("#8a8a8a"), rgb("#4a6a8a"), rgb("#c08040"), rgb("#5a7a9a"),
    rgb("#b06a4a"), rgb("#6a8a4a"), rgb("#8a5a6a"), rgb("#4a8a8a"), rgb("#c09a40"), rgb("#8a8a9a"),
    rgb("#c08a8a"), rgb("#b0a060"), rgb("#5a6a7a"), rgb("#6a5a8a"), rgb("#4a7a7a"), rgb("#c0a060"),
    rgb("#9a4a4a"), rgb("#6a8a6a"), rgb("#8a6a9a"), rgb("#5a8a9a"), rgb("#a0a0a0"),
  )
  for (i, nm) in names.enumerate() {
    let ey = 840 + calc.rem(i * 37, 60)        // 屈服/平台高度
    let xb = 1.05 + calc.rem(i * 0.137, 0.35)  // 断裂应变
    let su = 830 + calc.rem(i * 29, 70)        // 平台末端/抗拉
    let pts = ((0, 0), (0.385, ey), (0.6, su), (xb, su + 8), (1.3, su + 15))
    // 曲线：线性上升 → 平台 → 断裂前略下降
    let up = ((0, 0), (0.385, ey))
    let plat = ((0.385, ey), (0.62, su), (xb, su + 8), (xb + 0.12, su - 20 + calc.rem(i * 11, 20)))
    pl(up.map(p => (fx(p.at(0)), fy(p.at(1)))), stroke: st(cols.at(i), 0.75pt))
    pl(plat.map(p => (fx(p.at(0)), fy(p.at(1)))), stroke: st(cols.at(i), 0.75pt))
  }

  // 右侧图例
  for (i, nm) in names.enumerate() {
    let y = 76 + i * 20.4
    ln((676, y), (702, y), stroke: st(cols.at(i), 1.4pt))
    txt(706, y, nm, size: 7.8pt, anchor: "west")
  }
})
