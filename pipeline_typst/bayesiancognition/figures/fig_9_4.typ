// 图 9.4 —— 简单/复杂几何形状的特征分解与矩阵（原图 873×636）
#import "_kit.typ": *
#let W = 873
#let H = 636
#let K = kit(W, H, wcm: 13.0)
#let (rect, txt, ln, circle, pl) = (K.rect, K.txt, K.ln, K.circle, K.pl)
#set page(width: 13.0cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "en")
#context {
  import "@preview/cetz:0.5.3": canvas, draw
  canvas(length: 1cm, {
    (K.bg)()
    // (a) 7 个形状：简单台形 + 带附加特征
    let shapes = (0, 1, 2, 3, 4, 5, 6)
    for i in range(7) {
      let x0 = 34 + i * 118
      // 台形轮廓
      (K.pl)(((x0, 112), (x0 + 86, 112), (x0 + 64, 78), (x0 + 20, 78)), stroke: st(ink, 1.0pt), close: true, fill: white)
      // 附加弧线特征
      if i >= 1 {
        (K.curve)(((x0 + 20, 78), (x0 + 34, 56), (x0 + 58, 62), (x0 + 72, 46)), stroke: st(ink, 1.2pt))
      }
      if i >= 2 { (K.curve)(((x0 + 64, 78), (x0 + 78, 64), (x0 + 82, 50)), stroke: st(ink, 1.0pt)) }
      if i >= 4 { (K.curve)(((x0 + 30, 78), (x0 + 42, 60), (x0 + 68, 68)), stroke: st(ink, 1.2pt)) }
    }
    txt(20, 22, [(一只)], size: 9pt)
    ln((26, 132), (850, 132), stroke: st(ink, 1.2pt))
    // 中间两矩阵 (b) (c)
    txt(20, 156, [(b)], size: 9pt); txt(446, 156, [(c)], size: 9pt)
    let mat(x0, y0) = {
      rect(x0, y0, x0 + 240, y0 + 212, fill: white, stroke: st(ink, 1.0pt))
      let vals = ((1,1,0,0,0,1),(0,1,1,1,0,0),(1,0,1,0,1,0),(0,0,0,1,1,1),(1,1,0,0,0,1))
      for r in range(5) { for c in range(6) {
        txt(x0 + 28 + c * 34, y0 + 26 + r * 32, str(vals.at(r).at(c)), size: 9pt)
      }}
      for r in range(3) { txt(x0 + 120, y0 + 176 + r * 14, [⋮], size: 12pt) }
    }
    mat(116, 158); mat(542, 158)
    // 上方特征笔画（小箭头）示意
    let strokes = (rgb("#222222"),)
    for (i, x) in (136, 178, 220, 262, 304, 346).enumerate() {
      txt(x, 148, [⋀], size: 9pt)
    }
    for (i, x) in (562, 604, 646, 688, 730, 772).enumerate() { txt(x, 148, [⋀], size: 9pt) }
    ln((26, 398), (850, 398), stroke: st(ink, 1.2pt))
    ln((434, 136), (434, 628), stroke: st(ink, 1.2pt))
    // (d) 左：低噪声点云 + 清晰/残缺特征
    txt(20, 424, [(d)], size: 9pt)
    for i in range(3) {
      let x0 = 34 + i * 130
      // 点云台形
      for k in range(18) {
        let t = k / 17.0
        let xx = x0 + t * 86; let yy = 492 + calc.rem(k * 7, 5)
        circle(xx, yy, 1.2, fill: rgb("#555555"))
      }
      for k in range(14) {
        let t = k / 13.0
        circle(x0 + 20 + t * 44, 468 + calc.rem(k * 5, 4), 1.2, fill: rgb("#555555"))
      }
      if i >= 1 { (K.curve)(((x0 + 22, 468), (x0 + 36, 440), (x0 + 60, 448), (x0 + 74, 432)), stroke: st(ink, 1.1pt)) }
      if i >= 2 { (K.curve)(((x0 + 64, 468), (x0 + 78, 450), (x0 + 84, 438)), stroke: st(ink, 1.0pt)) }
    }
    // (e) 右：高噪声点云
    txt(446, 424, [(e)], size: 9pt)
    for i in range(3) {
      let x0 = 466 + i * 130
      for k in range(26) {
        let xx = x0 + calc.rem(k * 31, 86); let yy = 480 + calc.rem(k * 17, 22)
        circle(xx, yy, 1.1, fill: rgb("#777777"))
      }
      if i == 0 { (K.curve)(((x0 + 22, 470), (x0 + 36, 442), (x0 + 60, 450), (x0 + 74, 434)), stroke: st(ink, 1.1pt)) }
    }
    for i in range(3) {
      let x0 = 466 + i * 130
      for k in range(26) {
        let xx = x0 + calc.rem(k * 37, 86); let yy = 570 + calc.rem(k * 13, 20)
        circle(xx, yy, 1.1, fill: rgb("#777777"))
      }
    }
  })
}
