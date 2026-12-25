// 图 1.3 —— 从数据到结构的抽象（原图 1034×637）
// (a) 真实连接结构；(b) 数据矩阵由结构生成；(c) 抽象原则推断结构；
// (d) 形式规则与三类树结构对应的稀疏事件矩阵。
#import "_kit.typ": *
#let W = 1034
#let H = 637
#let K = kit(W, H, wcm: 14.0)
#let (rect, txt, circle, ln, arr, pl) = (K.rect, K.txt, K.circle, K.ln, K.arr, K.pl)
#set page(width: 14.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7.4pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // 画灰度矩阵：用确定性行列散列生成二值/灰度图案
    let mat(x, y, w, h, rows, cols, kind: "二值", seed: 1) = {
      let cw = w / cols; let ch = h / rows
      rect(x, y, x + w, y + h, fill: white, stroke: st(ink, 1.0pt))
      for r in range(rows) {
        for c in range(cols) {
          let v = calc.rem(r * 37 + c * 61 + seed * 17, 97)
          if kind == "二值" {
            if v < 34 { rect(x + c * cw, y + r * ch, x + (c + 1) * cw, y + (r + 1) * ch, fill: rgb("#3c3c3c"), stroke: none) }
          } else {
            let g = 100% - (v * 1.0%)
            rect(x + c * cw, y + r * ch, x + (c + 1) * cw, y + (r + 1) * ch, fill: rgb("#3c3c3c").lighten(g), stroke: none)
          }
        }
      }
      rect(x, y, x + w, y + h, fill: none, stroke: st(ink, 1.0pt))
    }
    // ---- (a) 网络 ----
    txt(42, 48, [(一只)], size: 10pt)
    txt(162, 48, [真结构], size: 9pt)
    for i in range(6) {
      let x = 88 + i * 29; let y = 88
      circle(x, y, 9, fill: white, stroke: st(ink, 0.9pt)); txt(x, y, str(i + 1), size: 6.5pt)
    }
    for i in range(10) {
      let x = 58 + i * 24.8; let y = 138
      circle(x, y, 8, fill: white, stroke: st(ink, 0.9pt)); txt(x, y, str(i + 7), size: 6pt)
    }
    for i in range(6) { for j in range(10) {
      if calc.rem(i * 3 + j * 7 + i * j, 5) < 2 { ln((88 + i * 29, 97), (58 + j * 24.8, 130), stroke: st(ink, 0.45pt)) }
    }}
    // 右上角 6x6 稀疏矩阵
    let cw = 7.0
    rect(274, 42, 274 + 6 * cw, 42 + 6 * cw, stroke: st(ink, 1.0pt), fill: white)
    for r in range(6) { for c in range(6) {
      if calc.rem(r * 5 + c * 3, 7) < 2 { rect(274 + c * cw + 0.5, 42 + r * cw + 0.5, 274 + (c + 1) * cw - 0.5, 42 + (r + 1) * cw - 0.5, fill: rgb("#333333"), stroke: none) }
    }}
    // ---- (b) ----
    txt(36, 154, [(b)], size: 10pt)
    txt(96, 186, [结构], size: 9pt)
    txt(157, 166, [n = 20], size: 8.5pt); txt(286, 166, [n = 80], size: 8.5pt)
    mat(133, 178, 76, 76, 20, 20, kind: "gray", seed: 2)
    mat(264, 178, 76, 76, 20, 20, kind: "gray", seed: 5)
    arr((86, 218), (86, 297), col: ink, t: 0.8pt)
    txt(48, 299, [数据], size: 9pt)
    txt(120, 337, [患者], size: 8pt, angle: 90deg); txt(165, 364, [条件], size: 8pt)
    mat(131, 325, 78, 43, 9, 14, kind: "二值", seed: 3)
    mat(265, 307, 78, 281, 44, 14, kind: "二值", seed: 7)
    // ---- (c) ----
    txt(402, 48, [(c)], size: 10pt)
    txt(420, 116, [抽象原则], size: 9pt)
    circle(525, 117, 36, fill: white, stroke: st(ink, 0.9pt))
    txt(525, 98, [1 2 3], size: 7pt); txt(525, 115, [4 5 6], size: 7pt)
    txt(525, 132, [⋯], size: 8pt)
    circle(540, 143, 9, fill: white, stroke: st(ink, 0.9pt)); txt(540, 143, $C_1$, size: 6pt)
    arr((564, 117), (622, 117), col: ink, t: 0.9pt); txt(593, 110, [0.4], size: 7.5pt)
    circle(673, 117, 36, fill: white, stroke: st(ink, 0.9pt))
    txt(673, 99, [7 8 9 10], size: 7pt); txt(673, 115, [11 12 13], size: 7pt); txt(673, 131, [14 15 16], size: 7pt)
    circle(690, 143, 9, fill: white, stroke: st(ink, 0.9pt)); txt(690, 143, $C_2$, size: 6pt)
    txt(745, 117, [⋯], size: 12pt)
    arr((430, 142), (430, 205), col: ink, t: 0.8pt)
    txt(420, 218, [结构], size: 9pt)
    txt(545, 166, [n = 20], size: 8.5pt); txt(682, 166, [n = 80], size: 8.5pt)
    mat(521, 178, 76, 76, 20, 20, kind: "gray", seed: 1)
    mat(661, 178, 76, 76, 20, 20, kind: "gray", seed: 9)
    arr((430, 255), (430, 343), col: ink, t: 0.8pt)
    txt(406, 345, [数据], size: 9pt)
    mat(482, 350, 78, 52, 9, 14, kind: "二值", seed: 4)
    mat(663, 325, 78, 266, 44, 14, kind: "二值", seed: 6)
    // ---- (d) ----
    txt(724, 48, [(d)], size: 10pt)
    txt(810, 66, [$forall x forall y A(x) -> not R(y,x)$], size: 7.2pt)
    txt(830, 88, [$forall x A(x) -> exists y R(x,y)$], size: 7.2pt)
    txt(818, 112, [$forall x F_1 (x) -> A(x)$], size: 7.2pt)
    // 三棵树（上/中/下结构）
    let tree(x, y, dep) = {
      circle(x, y, 6, fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
      if dep >= 1 {
        ln((x - 8, y + 8), (x - 18, y + 28), stroke: st(ink, 0.8pt))
        ln((x + 8, y + 8), (x + 18, y + 28), stroke: st(ink, 0.8pt))
        circle(x - 22, y + 34, 6, fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
        circle(x + 22, y + 34, 6, fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
        ln((x - 5, y + 38), (x - 15, y + 56), stroke: st(ink, 0.8pt))
        ln((x + 5, y + 38), (x + 15, y + 56), stroke: st(ink, 0.8pt))
        circle(x - 22, y + 56, 6, fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
        circle(x + 22, y + 56, 6, fill: rgb("#d8d8d8"), stroke: st(ink, 0.8pt))
      }
    }
    arr((800, 126), (770, 182), col: ink, t: 0.8pt)
    arr((812, 126), (842, 182), col: ink, t: 0.8pt)
    tree(800, 152, 2)
    tree(760, 200, 1); tree(845, 200, 1)
    arr((790, 250), (790, 295), col: ink, t: 0.8pt)
    arr((850, 250), (850, 295), col: ink, t: 0.8pt)
    arr((765, 275), (765, 295), col: ink, t: 0.8pt)
    mat(748, 300, 42, 200, 28, 6, kind: "二值", seed: 11)
    mat(808, 300, 42, 200, 28, 6, kind: "二值", seed: 13)
    mat(890, 300, 42, 200, 28, 6, kind: "二值", seed: 15)
    txt(652, 400, [events], size: 8pt, angle: 90deg)
    txt(860, 556, [变量], size: 9pt)
  })
}
