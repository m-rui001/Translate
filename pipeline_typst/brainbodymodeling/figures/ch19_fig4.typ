// =============================================================
// 图 ch19_fig4 —— 脊柱节段的三维网格模型（高亮部分为刺激目标节段）
// 原图：ch19_fig4.jpg（1200×265）
// 说明：无语义文字；以沿曲线排列的灰色椎体与棕橙色高亮节段示意三维模型。
// =============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": *

#let W = 1200
#let H = 265
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, arr, pl, curve, txt) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt)

#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let gray = rgb("#bdbdbd"); let dark = rgb("#8a8a8a"); let hi = rgb("#c9783c"); let hi2 = rgb("#e09a5e")
  // 椎体中心沿原图 S 形曲线手工摆位
  let nodes = (
    (130,205), (175,190), (220,170), (265,150), (310,132), (355,118),
    (400,108), (445,102), (490,100), (535,102), (580,108), (625,118),
    (670,132), (715,150), (760,170), (805,190), (850,208), (895,220),
    (940,226), (985,225), (1030,216), (1072,202), (1110,184))
  for (i, p) in nodes.enumerate() {
    let (cx, cy) = p
    let ishi = i in (6, 7, 8, 13, 14, 15)
    let fill = if ishi { if calc.even(i) { hi } else { hi2 } } else { gray }
    let pts = ((cx - 20, cy - 16),(cx + 4, cy - 22),(cx + 24, cy - 12),(cx + 20, cy + 14),(cx - 4, cy + 22),(cx - 24, cy + 12))
    pl(pts, fill: fill, stroke: st(dark, 0.6pt), close: true)
    // 网格线
    ln((cx - 20, cy - 16), (cx + 4, cy + 22), stroke: st(dark, 0.35pt))
    ln((cx + 24, cy - 12), (cx - 24, cy + 12), stroke: st(dark, 0.35pt))
    ln((cx - 4, cy - 22), (cx + 20, cy + 14), stroke: st(dark, 0.35pt))
  }
})
