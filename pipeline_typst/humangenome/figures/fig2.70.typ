// 图 2.70 —— Wright-Fisher 抽样与迁移：Pop1 中 (1-m) 份额无迁移、m 份额来自 Pop2
// 原图 2934×1660，手绘风格
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 2934
#let H = 1660
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Segoe Print", "Comic Sans MS"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#111111")
  let blue = rgb("#1a1ac8")
  let red = rgb("#e02020")
  let w = 4pt
  // 左侧文字
  txt(40, 500, "上一代", size: 11pt, anchor: "west")
  ln((220, 700), (220, 880), stroke: st(o, 10pt))
  txt(40, 960, "Wright–Fisher 抽样", size: 11pt, anchor: "west")
  ln((220, 1040), (240, 1250), stroke: st(o, 10pt))
  arr((240, 1250), (240, 1300), col: o, t: 10pt, scale: 0.8)
  txt(40, 1360, "新一代", size: 11pt, anchor: "west")
  // 隔墙
  ln((1970, 60), (1970, 1500), stroke: st(rgb("#c8c8c8"), 26pt))
  // 烧瓶轮廓助手
  let flask(cx, cy, sc) = {
    curve(((cx - 120 * sc, cy - 220 * sc), (cx - 110 * sc, cy - 160 * sc), (cx - 140 * sc, cy - 90 * sc), (cx - 260 * sc, cy + 20 * sc), (cx - 260 * sc, cy + 120 * sc), (cx - 200 * sc, cy + 220 * sc), (cx - 80 * sc, cy + 250 * sc), (cx + 80 * sc, cy + 250 * sc), (cx + 200 * sc, cy + 220 * sc), (cx + 260 * sc, cy + 120 * sc), (cx + 260 * sc, cy + 20 * sc), (cx + 140 * sc, cy - 90 * sc), (cx + 110 * sc, cy - 160 * sc), (cx + 120 * sc, cy - 220 * sc)), stroke: st(o, 5pt))
  }
  txt(1130, 40, "群体 1", size: 12.7pt)
  txt(2100, 40, "群体 2", size: 12.7pt)
  flask(1130, 560, 1.0)
  flask(1130, 1240, 1.0)
  flask(2450, 560, 1.0)
  // Pop1 上代字母
  let lt = (x, y, s, col) => txt(x, y, s, size: 11pt, fill: col, weight: "bold")
  lt(1110, 380, "G", blue); lt(1300, 360, "A", red); lt(1080, 480, "G", blue)
  lt(1350, 470, "G", blue); lt(1180, 540, "G", blue); lt(1260, 530, "A", red); lt(1400, 540, "G", blue)
  lt(1090, 600, "G", blue); lt(1200, 620, "A", red); lt(1240, 660, "G", blue)
  lt(1390, 650, "G", blue); lt(1450, 610, "A", red); lt(1130, 700, "G", blue); lt(1320, 710, "G", blue)
  // Pop1 下代
  lt(1110, 1120, "G", blue); lt(1310, 1100, "A", red)
  lt(1050, 1240, "G", blue); lt(1140, 1250, "A", red); lt(1280, 1290, "G", blue); lt(1380, 1300, "G", blue); lt(1430, 1290, "G", blue)
  // 箭头 No MIGRATION (1-m)
  curve(((1500, 700), (1560, 760), (1580, 860), (1560, 980)), stroke: st(o, 7pt), mark: (end: "stealth", scale: 1.2, fill: o))
  txt(1600, 800, "无迁移\n(1−m)", size: 10.5pt, anchor: "west")
  // Pop2 上代
  lt(2340, 380, "A", red); lt(2560, 350, "A", red); lt(2480, 440, "G", blue)
  lt(2610, 420, "G", blue); lt(2300, 470, "A", red); lt(2420, 500, "G", blue)
  lt(2450, 560, "A", red); lt(2550, 560, "A", red); lt(2400, 620, "A", red); lt(2500, 640, "A", red); lt(2600, 620, "A", red)
  // Pop2 箭头 Migration (m)
  curve(((2350, 760), (2200, 820), (1800, 1000), (1580, 1140)), stroke: st(o, 7pt), mark: (end: "stealth", scale: 1.2, fill: o))
  txt(2100, 880, "迁移\n(m)", size: 10.5pt)
})
