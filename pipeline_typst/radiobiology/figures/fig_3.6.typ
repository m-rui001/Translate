// =====================================================================
// 图 3.6 —— DNA 双链断裂（DSB）示意：干净（简单）DSB 与脏（复杂）DSB
// 原图：fig_3.6.png（933×586 px）—— 原文件误置为微剂量学吸收体积示意，
// 按图题重绘为两种 DSB 形式的 DNA 双链对比。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let u = W / 933
#set page(width: W * 1cm, height: 586 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let c-bb = rgb("#8f8f8f")
#let c-bb2 = rgb("#b8b8b8")
#let c-pair = rgb("#6a6a6a")
#let c-dmg = rgb("#e08a2e")
#let c-dmg2 = rgb("#b05a9a")

// 一条骨架（带断口）
#let strand(x, y0, y1, gap0, gap1, th: 5pt, col: c-bb) = {
  draw.line(P(x, y0), P(x, gap0), stroke: (paint: col, thickness: th))
  draw.line(P(x, gap1), P(x, y1), stroke: (paint: col, thickness: th))
}

// 碱基对：从 x1 到 x2，y 处
#let basecol(a) = if a == "A" { rgb("#5a95cc") } else if a == "T" { rgb("#d98a45") } else if a == "G" { rgb("#62aa5e") } else { rgb("#c2709a") }
#let basepair(x1, x2, y, a, b, col: c-pair, filled: true) = {
  draw.line(P(x1 + 52, y), P(x2 - 52, y), stroke: (paint: c-pair, thickness: 1.4pt, dash: "dashed"))
  if filled {
    draw.rect(P(x1 + 24, y - 11), P(x1 + 52, y + 11), fill: basecol(a), stroke: none, radius: 4 * u)
    draw.rect(P(x2 - 52, y - 11), P(x2 - 24, y + 11), fill: basecol(b), stroke: none, radius: 4 * u)
  }
  T(x1 + 38, y, a, size: 7pt, fill: white)
  T(x2 - 38, y, b, size: 7pt, fill: white)
}

#context canvas({
  draw.rect(P(0, 0), P(933, 586), fill: white, stroke: none)

  let ytop = 64
  let ybot = 464
  let ys = range(0, 14).map(i => ytop + i * 28)

  // ================= 左：干净 DSB =================
  // 说明
  T(225, 30, [两条链同时断开，末端整齐], size: 10pt, fill: rgb("#444444"))
  // 背景高亮
  draw.rect(P(56, ytop - 20), P(404, ybot + 20), fill: rgb("#f2f2f2"), stroke: none, radius: 10 * u)
  let lx1 = 98
  let lx2 = 362
  // 骨架（断口在同一水平）
  strand(lx1, ytop, ybot, 268, 282)
  strand(lx2, ytop, ybot, 268, 282)
  // 碱基对
  let seqL = (("A", "T"), ("G", "C"), ("T", "A"), ("C", "G"), ("A", "T"), ("T", "A"), ("G", "C"), ("A", "T"))
  for (i, yy) in ys.enumerate() {
    if yy < 250 or yy > 300 {
      let s = seqL.at(calc.rem(i, seqL.len()))
      basepair(lx1, lx2, yy, s.at(0), s.at(1))
    }
  }
  // 断口标记
  draw.line(P(lx1 - 26, 268), P(lx1 - 8, 268), stroke: (paint: rgb("#c03030"), thickness: 2pt))
  draw.line(P(lx1 - 26, 282), P(lx1 - 8, 282), stroke: (paint: rgb("#c03030"), thickness: 2pt))
  draw.line(P(lx2 + 8, 268), P(lx2 + 26, 268), stroke: (paint: rgb("#c03030"), thickness: 2pt))
  draw.line(P(lx2 + 8, 282), P(lx2 + 26, 282), stroke: (paint: rgb("#c03030"), thickness: 2pt))
  // 5'/3'
  T(lx1 - 16, ytop - 8, [5′], size: 9pt)
  T(lx2 + 16, ytop - 8, [3′], size: 9pt)
  T(lx1 - 16, ybot + 10, [3′], size: 9pt)
  T(lx2 + 16, ybot + 10, [5′], size: 9pt)
  T(230, 508, [干净 DSB], size: 14pt, weight: "bold")

  // ================= 右：脏 DSB =================
  T(680, 30, [断裂处残留受损的糖基与碱基], size: 10pt, fill: rgb("#444444"))
  draw.rect(P(486, ytop - 20), P(872, ybot + 20), fill: rgb("#f7f2f8"), stroke: none, radius: 10 * u)
  let rx1 = 540
  let rx2 = 810
  // 骨架：错位、参差断口（更复杂）
  draw.line(P(rx1, ytop), P(rx1, 250), stroke: (paint: c-bb, thickness: 5pt))
  draw.line(P(rx1, 292), P(rx1, ybot), stroke: (paint: c-bb, thickness: 5pt))
  draw.line(P(rx2, ytop), P(rx2, 278), stroke: (paint: c-bb, thickness: 5pt))
  draw.line(P(rx2, 312), P(rx2, ybot), stroke: (paint: c-bb, thickness: 5pt))
  // 碱基对（断口附近缺失）
  let seqR = (("C", "G"), ("T", "A"), ("A", "T"), ("G", "C"), ("T", "A"), ("G", "C"), ("A", "T"), ("C", "G"))
  let keepR = (0, 1, 2, 3, 11, 12, 13)
  for i in keepR {
    let s = seqR.at(calc.rem(i, seqR.len()))
    basepair(rx1, rx2, ys.at(i), s.at(0), s.at(1))
  }
  // 单链小缺口（另一条链上额外损伤）
  draw.line(P(rx2 + 10, 156), P(rx2 + 34, 156), stroke: (paint: rgb("#c03030"), thickness: 2pt))
  draw.line(P(rx1 - 34, 156), P(rx1 - 10, 156), stroke: (paint: rgb("#c03030"), thickness: 2pt))
  // 受损糖基/碱基残留（不规则小块）
  for (dx, yy, col, w) in (
    (-12, 240, c-dmg, 14), (-18, 262, c-dmg2, 11), (-8, 300, c-dmg, 13), (-24, 324, c-dmg2, 10),
    (12, 286, c-dmg2, 12), (20, 326, c-dmg, 14), (8, 344, c-dmg2, 10), (-14, 348, c-dmg, 9),
  ) {
    draw.rect(P(rx1 + dx - w / 2, yy - w / 2), P(rx1 + dx + w / 2, yy + w / 2), fill: col, stroke: none)
  }
  for (dx, yy, col, w) in (
    (14, 266, c-dmg2, 13), (22, 300, c-dmg, 12), (10, 326, c-dmg2, 10), (26, 344, c-dmg, 11),
    (-10, 282, c-dmg, 10), (-18, 316, c-dmg2, 12),
  ) {
    draw.rect(P(rx2 + dx - w / 2, yy - w / 2), P(rx2 + dx + w / 2, yy + w / 2), fill: col, stroke: none)
  }
  // 杂质残基小点
  for (xx, yy) in ((rx1 - 34, 276), (rx1 - 8, 276), (rx2 + 26, 284), (rx2 + 32, 314), (rx1 - 30, 330)) {
    draw.circle(P(xx, yy), radius: 4 * u, fill: c-dmg, stroke: none)
  }
  // 标注
  T(rx2 + 16, ytop - 8, [5′], size: 9pt)
  T(rx1 - 16, ytop - 8, [3′], size: 9pt)
  T(rx2 + 16, ybot + 10, [3′], size: 9pt)
  T(rx1 - 16, ybot + 10, [5′], size: 9pt)
  // 引线标注
  T(715, 468, [受损末端], size: 9pt, fill: rgb("#8a3a6a"))
  draw.line(P(672, 454), P(600, 420), stroke: (paint: rgb("#8a3a6a"), thickness: 1.2pt))
  draw.line(P(600, 420), P(610, 430), stroke: (paint: rgb("#8a3a6a"), thickness: 1.2pt))
  draw.line(P(600, 420), P(614, 422), stroke: (paint: rgb("#8a3a6a"), thickness: 1.2pt))
  T(690, 508, [脏 DSB], size: 14pt, weight: "bold")

  // ================= 底部分组标签 =================
  draw.line(P(40, 534), P(893, 534), stroke: (paint: black, thickness: 1.2pt))
  T(467, 562, [DSB], size: 14pt, weight: "bold")
})
