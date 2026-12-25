// 图 1.4 —— 抽象原则与“袋子”的结构（原图 1040×526）
// (a) 未知袋中抽取彩色小球，右上方给出若干训练袋及其颜色构成；
// (b) 由上层抽象原则采样 θ，再由 θ 生成各袋数据 y¹、y²……。
#import "_kit.typ": *
#let W = 1040
#let H = 526
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, circle, ln, arr, curve) = (K.rect, K.txt, K.circle, K.ln, K.arr, K.curve)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 袋子缩略图（米色小袋）+ 圆球
    let bag(x, y) = {
      (K.polygon)(((x - 20, y - 18), (x + 20, y - 20), (x + 24, y + 18), (x - 22, y + 16)), fill: rgb("#e8ddc8"), stroke: st(rgb("#b8a98c"), 0.7pt))
      circle(x, y - 23, 6, fill: rgb("#efe6d2"), stroke: st(rgb("#b8a98c"), 0.7pt))
    }
    let balls(x, y, col, n) = {
      for i in range(n) {
        let cx = x + (calc.rem(i, 2)) * 16; let cy = y + (calc.quo(i, 2)) * 16
        circle(cx, cy, 7.5, fill: col, stroke: st(rgb("#333333"), 0.8pt))
      }
    }
    // (a) 左侧未知袋
    txt(22, 26, [(一只)], size: 10pt)
    txt(62, 58, [？], size: 14pt)
    bag(43, 115)
    circle(45, 62, 9, fill: rgb("#4b3f9e"), stroke: st(ink, 0.8pt))
    txt(63, 62, [？], size: 9pt)
    // 训练袋 2 行 × 3 列
    let cols = ((rgb("#a0522d"), 3), (rgb("#3f9e3f"), 3), (rgb("#3fa8a0"), 3), (rgb("#e02020"), 4), (rgb("#f2d21f"), 3), (rgb("#c04aa0"), 4))
    for k in range(6) {
      let r = calc.quo(k, 3); let c = calc.rem(k, 3)
      let x = 150 + c * 82; let y = 75 + r * 145
      balls(x, y, cols.at(k).at(0), cols.at(k).at(1))
      bag(x + 8, y + 55)
    }
    // (b) 右侧生成过程
    txt(374, 20, [(b)], size: 10pt)
    txt(425, 164, [抽象], size: 9pt); txt(425, 184, [原则], size: 9pt)
    arr((425, 212), (425, 300), col: ink, t: 0.9pt)
    txt(416, 310, [结构], size: 9pt); txt(416, 330, [的 bag $i$], size: 9pt)
    arr((425, 352), (425, 420), col: ink, t: 0.9pt)
    txt(416, 434, [用于…的数据], size: 9pt); txt(416, 454, [bag $i$], size: 9pt)
    // 顶层 λ → α 与基分布柱
    txt(745, 56, $lambda$, size: 9pt)
    arr((732, 66), (732, 96), col: ink, t: 0.8pt)
    txt(700, 112, $alpha = 0.1$, size: 8.5pt)
    txt(676, 142, $phi$, size: 8.5pt)
    let bars(x0, w, hs) = {
      ln((x0, 150), (x0 + w, 150), stroke: st(ink, 1.0pt))
      for (i, h) in hs.enumerate() {
        let x = x0 + 10 + i * 13
        rect(x, 150 - h, x + 7, 150, fill: rgb("#2a2a2a"), stroke: none)
        circle(x + 3.5, 153, 3, fill: rgb("#e8b84a"), stroke: st(ink, 0.5pt))
      }
    }
    bars(678, 105, (6, 11, 9, 7, 9, 5, 8))
    // 从 φ 到四个 θ 的辐射箭头
    for (tx, ty) in ((462, 255), (555, 250), (646, 255), (790, 260)) {
      arr((730, 165), (tx + 30, ty), col: ink, t: 0.8pt)
    }
    txt(462, 228, $theta^1$, size: 8.5pt); txt(555, 222, $theta^2$, size: 8.5pt)
    txt(646, 228, $theta^3$, size: 8.5pt); txt(790, 235, $theta^n$, size: 8.5pt)
    let thbars(x0, y0, hs) = {
      ln((x0 - 5, y0 + 10), (x0 + 70, y0 + 10), stroke: st(ink, 1.0pt))
      for (i, h) in hs.enumerate() {
        let x = x0 + i * 11
        rect(x, y0 + 10 - h, x + 6, y0 + 10, fill: rgb("#2a2a2a"), stroke: none)
        let cc = if i == 0 { rgb("#e8b84a") } else if i == 1 { rgb("#4b3f9e") } else if i == 2 { rgb("#e02020") } else { rgb("#f2d21f") }
        circle(x + 3, y0 + 14, 3, fill: cc, stroke: st(ink, 0.5pt))
      }
    }
    thbars(462, 268, (40, 0, 0, 0, 0, 0, 0))
    thbars(555, 264, (0, 0, 38, 0, 0, 0, 0))
    thbars(646, 268, (0, 0, 0, 36, 0, 0, 0))
    thbars(790, 275, (0, 0, 0, 0, 0, 12, 7))
    txt(738, 300, [⋮], size: 12pt)
    // 向下箭头与生成的小球
    for (x, y) in ((462, 330), (555, 330), (646, 330), (790, 330)) { arr((x, y), (x, y + 45), col: ink, t: 0.8pt) }
    txt(462, 392, $y^1$, size: 8.5pt); txt(555, 392, $y^2$, size: 8.5pt)
    txt(646, 392, $y^3$, size: 8.5pt); txt(790, 392, $y^n$, size: 8.5pt)
    let ballgrid(x, y, col) = {
      for i in range(4) {
        circle(x + (calc.rem(i, 2)) * 20 + 18, y + (calc.quo(i, 2)) * 18 + 18, 8.5, fill: col, stroke: st(ink, 0.8pt))
      }
    }
    ballgrid(462, 408, rgb("#e02020")); ballgrid(555, 408, rgb("#f2d21f"))
    ballgrid(646, 408, rgb("#8a3a1a")); ballgrid(720, 408, rgb("#3f9e3f"))
    circle(900, 432, 10, fill: rgb("#4b3f9e"), stroke: st(ink, 0.8pt))
    txt(750, 462, [⋯], size: 12pt)
  })
}
