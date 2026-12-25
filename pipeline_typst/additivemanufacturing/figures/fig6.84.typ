// =====================================================================
// 图 6.84 —— 两件带 RENISHAW 标识的金属夹持体（矢量示意）
// 原图：figures/fig6.84.jpg（510×342）。灰色金属圆柱座，中央为
// 大通孔，周围均布带孔的立柱（螺栓柱），底部为法兰盘；正面与
// 背面各铸有 “RENISHAW” 字样。照片以灰阶矢量示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 342
#let kit = kit(W, H, wcm: 11.5)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let bg = rgb("#f6f6f4")
#let g0 = rgb("#7a7a7a")
#let g1 = rgb("#8e8e8e")
#let g2 = rgb("#a6a6a6")
#let g3 = rgb("#c2c2c2")
#let g4 = rgb("#5e5e5e")

// 单个夹持体：cx,cy 为中央圆柱中心；s 缩放；behind 表示后排（略小、偏右）
#let body(cx, cy, s, behind: false) = {
  let c1 = if behind { rgb("#7e7e7e") } else { g1 }
  let c2 = if behind { rgb("#929292") } else { g2 }
  // 法兰底盘（椭圆）
  ell(cx, cy + 168 * s, 106 * s, 42 * s, fill: c1, stroke: st(g0, 0.8pt))
  ell(cx, cy + 158 * s, 96 * s, 34 * s, fill: c2, stroke: st(g0, 0.8pt))
  // 周围立柱（6 根，带顶孔）
  let pillars = ((-88, 30), (88, 30), (-56, 96), (56, 96), (-96, -20), (96, -20))
  for (dx, dy) in pillars {
    let px = cx + dx * s
    let py = cy + dy * s
    // 柱身
    rect(px - 13 * s, py - 34 * s, px + 13 * s, py + 52 * s, fill: c2, stroke: st(g0, 0.7pt), radius: 3pt)
    // 柱侧面阴影
    rect(px + 3 * s, py - 32 * s, px + 12 * s, py + 50 * s, fill: g0, stroke: none)
    // 顶部孔
    ell(px, py - 34 * s, 13 * s, 7 * s, fill: rgb("#4a4a4a"), stroke: st(g0, 0.6pt))
    ell(px, py - 34 * s, 8 * s, 4 * s, fill: rgb("#2e2e2e"), stroke: none)
  }
  // 中央圆柱体（侧壁）
  pl(((cx - 76 * s, cy - 26 * s), (cx - 60 * s, cy - 44 * s), (cx + 60 * s, cy - 44 * s), (cx + 76 * s, cy - 26 * s), (cx + 76 * s, cy + 80 * s), (cx + 56 * s, cy + 112 * s), (cx - 56 * s, cy + 112 * s), (cx - 76 * s, cy + 80 * s)), close: true, fill: c2, stroke: st(g0, 0.8pt))
  // 中央圆柱顶面（椭圆环 + 大孔）
  ell(cx, cy - 30 * s, 76 * s, 30 * s, fill: c2, stroke: st(g0, 0.8pt))
  ell(cx, cy - 30 * s, 62 * s, 22 * s, fill: rgb("#4a4a4a"), stroke: st(g0, 0.7pt))
  ell(cx, cy - 26 * s, 54 * s, 17 * s, fill: rgb("#3a3a3a"), stroke: none)
  // 侧壁亮面
  pl(((cx - 68 * s, cy - 10 * s), (cx - 44 * s, cy - 14 * s), (cx - 44 * s, cy + 96 * s), (cx - 68 * s, cy + 78 * s)), close: true, fill: c2, stroke: none)
  // 侧壁凹槽（两处）
  for dx in (-34, 44) {
    pl(((cx + dx * s - 10 * s, cy + 6 * s), (cx + dx * s + 10 * s, cy + 6 * s), (cx + dx * s + 8 * s, cy + 88 * s), (cx + dx * s - 8 * s, cy + 88 * s)), close: true, fill: rgb("#6a6a6a"), stroke: none)
  }
  // 标识文字
  txt(cx + 6 * s, cy + 36 * s, [RENISHAW], size: if behind { 7.2pt } else { 8.4pt }, fill: rgb("#3e3e3e"), weight: "bold", angle: -4deg)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: bg, stroke: none)

  // 地面投影
  ell(240, 316, 220, 16, fill: rgb("#e2e2e0"), stroke: none)

  // 后排（右后，略小）
  body(362, 112, 0.82, behind: true)
  // 前排（左前，主件）
  body(162, 124, 1.0, behind: false)
})
