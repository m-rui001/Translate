// ============================================================
// 图 10.4 三级（分层）模型原始形式（研究内效应量估计独立，ρ = 0）
// 原图：ch10_ch10-0146_0_multilevel-model3_col_sep.png（2872×1576）
// Level 3（κ，橙色）→ Level 2（θ̂，绿色）→ Level 1（被试，蓝色）；底部三组括号 ρ = 0。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1568
#let H = 860
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let ocol = rgb("#c85a12")
#let ofill = rgb("#e07b39")
#let gcol = rgb("#2e7d32")
#let gfill = rgb("#8fcf8f")
#let bcol = rgb("#2f56c8")
#let bfill = rgb("#4060d8")

#let dist(cx, by, top, sd, col, bars: 9) = {
  let pts = range(0, 80).map(i => {
    let x = cx - 3.0 * sd + i * 6.0 * sd / 79
    (x, by - (by - top) * calc.exp(-((x - cx) * (x - cx)) / (2 * sd * sd)))
  })
  for j in range(bars) {
    let xa = cx - 2.2 * sd + j * 4.4 * sd / bars
    let xc = xa + 2.2 * sd / bars
    let h = (by - top) * 0.72 * calc.exp(-((xc - cx) * (xc - cx)) / (2 * sd * sd))
    if h > 4 {
      draw.rect(P(xc - 4, by - h), P(xc + 4, by), fill: white, stroke: st(col, 0.8pt))
    }
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(col, 1.9pt))
}

#let hexagon(cx, cy, r) = {
  let pts = range(6).map(i => {
    let a = 60deg * i + 30deg
    (cx + r * calc.cos(a), cy + r * calc.sin(a))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), fill: ofill, stroke: st(ocol, 1.2pt), close: true)
}

#let brace(x, y0, y1, label, lx) = {
  let ym = (y0 + y1) / 2
  draw.catmull(P(x, y0), P(x + 20, y0 + 4), P(x + 24, y0 + 25), P(x + 26, ym - 45),
    P(x + 26, ym - 8), P(x + 36, ym), P(x + 26, ym + 8), P(x + 26, ym + 45),
    P(x + 24, y1 - 25), P(x + 20, y1 - 4), P(x, y1), stroke: st(ink, 1.8pt))
  txt(lx, ym, label, size: 14pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 顶层总体分布（橙色） ----
  dist(820, 143, 30, 76, ocol, bars: 13)

  // ---- Level 3 橙色连接线与六边形节点 ----
  draw.line(P(715, 143), P(715, 188), P(388, 188), P(388, 228), stroke: st(ocol, 1.0pt))
  draw.line(P(820, 143), P(820, 228), stroke: st(ocol, 1.0pt))
  draw.line(P(905, 143), P(905, 188), P(1245, 188), P(1245, 228), stroke: st(ocol, 1.0pt))
  for xc in (388, 820, 1245) {
    hexagon(xc, 258, 33)
    txt(xc, 258, [$kappa$], size: 14pt, fill: white, weight: "bold")
    ln((xc, 291), (xc, 330), stroke: st(gcol, 1.0pt))
    dist(xc, 412, 330, 78, gcol, bars: 11)
  }

  // ---- Level 2 绿色圆与分支 ----
  let groups = ((280, 500, 388), (712, 930, 820), (1140, 1360, 1245))
  for (x1, x2, xc) in groups {
    draw.line(P(xc - 62, 412), P(xc - 62, 432), P(x1, 432), P(x1, 460), stroke: st(gcol, 1.0pt))
    draw.line(P(xc + 62, 412), P(xc + 62, 432), P(x2, 432), P(x2, 460), stroke: st(gcol, 1.0pt))
    for xk in (x1, x2) {
      dot(xk, 487, 28, fill: gfill, stroke: st(gcol, 1.6pt))
      txt(xk, 487, [$hat(theta)$], size: 14pt, fill: white, weight: "bold")
      ln((xk, 515), (xk, 562), stroke: st(bcol, 0.8pt))
      dist(xk, 608, 562, 40, bcol, bars: 7)
      for off in (-46, 0, 46) {
        ln((xk + off, 608), (xk + off, 635), stroke: st(bcol, 0.8pt))
        draw.line(P(xk + off, 635), P(xk + off - 19, 690), P(xk + off + 19, 690), close: true,
          fill: bfill, stroke: st(bcol, 0.8pt))
      }
    }
  }

  // ---- 右侧花括号 ----
  brace(1455, 80, 307, [$zeta_((3))$], 1535)
  brace(1455, 322, 528, [$zeta_((2))$], 1535)
  brace(1455, 538, 692, [$epsilon$], 1535)


  // ---- 底部组内相关标注（ρ = 0 括号） ----
  for (xa, xb, xm) in ((198, 565, 380), (638, 992, 815), (1075, 1448, 1262)) {
    draw.catmull(P(xa, 720), P(xa + 18, 724), P(xa + 35, 732), P(xa + 55, 742),
      P(xm - 18, 748), P(xm, 762), P(xm + 18, 748),
      P(xb - 55, 742), P(xb - 35, 732), P(xb - 18, 724), P(xb, 720),
      stroke: st(ink, 1.8pt))
    txt(xm, 800, [$rho = 0$], size: 16pt)
  }
  // ---- 左侧层级标签 ----
  txt(25, 200, [Level 3], size: 15pt, fill: ofill, weight: "bold", anchor: "west")
  txt(25, 402, [Level 2], size: 15pt, fill: gcol, weight: "bold", anchor: "west")
  txt(25, 612, [Level 1], size: 15pt, fill: bcol, weight: "bold", anchor: "west")
})
