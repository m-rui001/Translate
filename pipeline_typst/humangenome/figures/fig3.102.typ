// 图 3.102 —— 欧洲 4 个古代人群（WHG、安纳托利亚新石器、俄罗斯草原、伊朗新石器）在 9/7/4 KYA 的祖源成分图
// 原图 925×312
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 925
#let H = 312
#let wcm = 14.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#666666")
  let euro = ((0, 14), (2, 17), (5, 19), (8, 17), (10, 20), (12, 25), (16, 26), (22, 26), (26, 24), (30, 24), (34, 22), (38, 20), (38, 16), (34, 14), (32, 12), (30, 10), (32, 9), (30, 7), (34, 6), (32, 5), (27, 5), (23, 5), (21, 6), (19, 7), (17, 7), (14, 7), (12, 7), (8, 7), (4, 7), (0, 8), (-2, 10), (-2, 12), (0, 13))
  let brit = ((-3, 12), (-2, 15), (0, 16), (2, 14), (1, 12), (-2, 11))
  let sca = ((10, 20), (12, 24), (17, 26), (22, 26), (22, 22), (17, 19), (12, 18))
  let map(ox, oy, pw, ph, title, col, cx, cy, rx, ry, arrow) = {
    let lx(v) = ox + (v + 5) / 47 * pw
    let ly(v) = oy + (30 - v) / 26 * ph
    txt(ox + pw / 2, oy - 9, title, size: 7pt)
    // 欧洲轮廓（灰线，淡灰填充）
    for poly in (euro, brit, sca) {
      pl(poly.map((p) => (lx(p.at(0)), ly(p.at(1)))), fill: rgb("#f4f4f2"), stroke: st(rgb("#777777"), 0.5pt), close: true)
    }
    // 热区同心椭圆
    for j in range(6) {
      let pts = ()
      let f = 1 - j * 0.15
      for i in range(0, 31) {
        let t = i / 30 * 6.283
        pts.push((lx(cx) + rx / 47 * pw * f * calc.cos(t), ly(cy) + ry / 26 * ph * f * calc.sin(t)))
      }
      pl(pts, fill: col.transparentize(30% + j * 8%), stroke: none, close: true)
    }
    if arrow != none {
      arr((lx(arrow.at(0)), ly(arrow.at(1))), (lx(arrow.at(2)), ly(arrow.at(3))), col: o, t: 2pt, scale: 0.6)
    }
  }
  let green = rgb("#3a9a5a")
  let pink = rgb("#c06090")
  let blue = rgb("#4a7ab0")
  let orange = rgb("#d07030")
  let titles = ("Western Hunter-Gatherer", "Anatolian Neolithic", "Russian Steppe", "Iranian Neolithic")
  let cols = (green, pink, blue, orange)
  let rows = ("9 KYA", "7 KYA", "4 KYA")
  for (r, band) in rows.enumerate() {
    txt(18, 40 + r * 90, band, size: 8pt)
    map(42, 22 + r * 90, 195, 68, if r == 0 { titles.at(0) } else { "" }, green, -2, 18, 7, 5, none)
    map(245, 22 + r * 90, 195, 68, if r == 0 { titles.at(1) } else { "" }, pink, 24, 16, 8, 4, if r == 1 { (16, 12, 26, 18) } else { none })
    map(448, 22 + r * 90, 195, 68, if r == 0 { titles.at(2) } else { "" }, blue, 36, 20, 9, 6, if r == 2 { (34, 19, 12, 18) } else { none })
    map(651, 22 + r * 90, 195, 68, if r == 0 { titles.at(3) } else { "" }, orange, 40, 12, 7, 5, none)
  }
  // 色条
  let bx = 872
  let by = 30
  let bh = 250
  let ramp = (rgb("#4a2a1a"), rgb("#6a4a2a"), rgb("#8a6a4a"), rgb("#a88a68"), rgb("#c8b090"), rgb("#e8d8c0"), rgb("#f8f4ec"))
  for (i, c) in ramp.enumerate() {
    rect(bx, by + i * bh / 6, bx + 12, by + (i + 1) * bh / 6, fill: c, stroke: none)
  }
  rect(bx, by, bx + 12, by + bh, stroke: st(o, 0.6pt))
  for (i, lab) in ("1.0", "0.8", "0.6", "0.4", "0.2", "0.0").enumerate() {
    let v = 1 - i * 0.2
    txt(bx + 16, by + (1 - v) * bh, lab, size: 6pt, anchor: "west")
  }
})
