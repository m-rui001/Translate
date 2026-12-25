// 图 14.7 风化黄铜矿(a)与辉铜矿(b)矿床的 Cu 同位素分馏 Δ
#import "iso_lib.typ": *
#set page(width: 10cm, height: 10cm * 980 / 1049, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt, lang: "zh", region: "cn")
#let W = 1049
#let H = 980
#let u = 10cm / W
#context canvas({
  bg(u, W, H)
  let x0 = 55; let w = 790
  let fx(v) = x0 + (v + 1) / 5 * w
  let panel(y0, h, tag, title, exp) = {
    frame(u, 5, y0, 1035, h, sw: 1.3pt)
    txt(u, 22, y0 + 28, tag, size: 11pt, weight: "bold", anchor: "west")
    txt(u, 55, y0 + 28, title, size: 9.5pt, anchor: "west")
    txt(u, 470, y0 + 28, [绿色带 = 实验 Δ 黄铜矿范围], size: 8.5pt, anchor: "west")
    let ex = fx(exp.at(0)); let ex2 = fx(exp.at(1))
    rc(u, ex, y0 + 75, ex2 - ex, 255, fill: exp.at(2), stroke: none)

    let yb = y0 + h - 70
    ln(u, fx(-1), yb, fx(4), yb, w: 1.4pt)
    for v in range(-1, 5) {
      ln(u, fx(v), yb, fx(v), yb - 10, w: 1.1pt)
      txt(u, fx(v), yb + 24, str(v), size: 9pt)
    }
    txt(u, (fx(-1) + fx(4)) / 2, yb + 62, [Δ (‰)], size: 10.5pt)
  }
  // ===== 面板 A =====
  panel(5, 420, [A], [风化黄铜矿的矿床], (1.13, 1.75, rgb("#e8e8a0")))
  let yb1 = 5 + 420 - 70
  let rowA(y, name, xa, xb, sq: none) = {
    txt(u, fx(0.88), y, name, size: 9pt, anchor: "east")
    ln(u, fx(0.95), y, fx(xa), y, w: 1.2pt)
    ln(u, fx(xb), y, fx(2.6), y, w: 1.2pt, c: rgb("#909090"))
    if sq != none { rc(u, fx(sq.at(0)), y - 7, 22, 14, fill: sq.at(1), stroke: none) }
  }
  rowA(yb1 - 200, [凤凰山], 1.2, 1.4, sq: (1.32, rgb("#a0a080")))
  rowA(yb1 - 140, [Prospect Gluch], 1.27, 1.47, sq: (1.33, rgb("#a0a080")))
  // Pebble 行（带左侧线段）
  txt(u, fx(0.88), yb1 - 80, [Pebble], size: 9pt, anchor: "east")
  ln(u, fx(0.78), yb1 - 80, fx(0.8), yb1 - 80, w: 1.2pt); ln(u, fx(1.38), yb1 - 80, fx(1.6), yb1 - 80, w: 1.2pt, c: rgb("#909090"))
  rc(u, fx(0.64), yb1 - 87, 22, 14, fill: black, stroke: none)
  // ===== 面板 B =====
  panel(440, 530, [B], [风化辉铜矿的矿床], (2.55, 3.27, rgb("#70b070")))
  let yb2 = 440 + 530 - 70
  let rowB(y, name, xa, xb, sq: none) = {
    txt(u, 862, y, name, size: 9pt, anchor: "west")
    ln(u, fx(0.0), y, fx(xa), y, w: 1.2pt, c: rgb("#303030"))
    ln(u, fx(xb), y, fx(4.0), y, w: 1.2pt)
    if sq != none { rc(u, fx(sq.at(0)), y - 7, 22, 14, fill: sq.at(1), stroke: none) }
  }
  rowB(yb2 - 260, [Silver Bell], 1.3, 2.45, sq: (2.72, rgb("#508850")))
  ar(u, fx(4.15), yb2 - 260, fx(4.55), yb2 - 260, w: 1.2pt)
  rowB(yb2 - 200, [Butte], 2.45, 3.0, sq: (2.25, black))
  rowB(yb2 - 140, [Las Cruces], 2.75, 3.0, sq: (2.72, rgb("#508850")))
  rowB(yb2 - 80, [Inca del Oro], 2.15, 2.7, sq: (2.72, rgb("#508850")))
  ar(u, fx(3.35), yb2 - 80, fx(3.85), yb2 - 80, w: 1.2pt)
})
