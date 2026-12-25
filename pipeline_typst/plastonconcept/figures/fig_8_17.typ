// =====================================================================
// 图 8.17 —— 剪切屈服应力 τ_y 及 ∂τ/∂ln γ̇ 随温度/条件的变化
// 原图：figures/fig_8_17.png（670×1042）
// 上：τ_y（0–500 MN·m⁻²）；下：∂τ/∂ln γ̇（0–8 MN·m⁻²）。
// 曲线 A（空心圆）、B（空心三角）、150C(A)（虚线）；右上角三角形试样示意。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 670
#let H = 1042
#let wcm = 11.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm, font: "Times New Roman")

#let px(v) = 100 + v / 400 * 532
#let pya(v) = 665 - v / 500 * 645
#let pyb(v) = 998 - v / 8 * 263

// 上方面板曲线
#let a-top = ((4, 360), (12, 345), (20, 320), (40, 270), (60, 235), (80, 205), (100, 180), (120, 148), (140, 135), (160, 120), (180, 108), (200, 92), (220, 85), (240, 72), (260, 52), (280, 40), (300, 28), (320, 24), (340, 17), (360, 15), (380, 14), (400, 13))
#let b-top = ((2, 440), (15, 418), (30, 390), (45, 365), (60, 335), (80, 295), (100, 255), (120, 215), (140, 178), (160, 145), (180, 125), (200, 105), (220, 92), (240, 75), (260, 55), (280, 38), (300, 25), (320, 18))
#let c-top = ((0, 430), (20, 380), (40, 330), (60, 290), (80, 255), (100, 215), (120, 180), (140, 150), (160, 125), (180, 100), (200, 80), (220, 62), (240, 48), (260, 38), (280, 32), (300, 35))

// 下方面板曲线
#let a-bot = ((0, 1.6), (10, 1.8), (20, 2.2), (40, 3.1), (60, 3.4), (80, 3.6), (100, 3.9), (120, 4.5), (140, 4.0), (160, 4.0), (180, 4.1), (200, 4.6), (220, 5.5), (240, 6.8), (255, 6.2), (270, 5.2), (285, 4.5), (300, 2.8), (305, 2.2))
#let b-bot = ((0, 1.4), (20, 2.0), (40, 3.5), (60, 4.5), (80, 4.9), (100, 5.1), (120, 5.7), (140, 5.5), (160, 5.3), (180, 4.6), (200, 4.4), (240, 4.0), (280, 3.5), (300, 3.0))
#let c-bot = ((0, 2.6), (10, 2.0), (20, 2.4), (40, 3.2), (60, 3.8), (80, 4.2), (100, 4.6), (120, 5.2), (140, 5.6), (160, 5.6), (180, 5.2), (200, 4.6), (220, 4.5), (240, 4.4), (260, 3.6), (280, 2.2), (290, 1.4))

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 14pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 上方面板 =====================
  draw.line(P(100, 20), P(100, 665), stroke: black + 1.6pt)
  draw.line(P(100, 665), P(632, 665), stroke: black + 1.6pt)
  for i in range(0, 6) {
    let v = i * 100
    draw.line(P(100, pya(v)), P(100 + 14, pya(v)), stroke: black + 1.4pt)
    txt(88, pya(v), str(v), size: 15pt, weight: "bold", anchor: "east")
  }
  for i in range(1, 4) {
    draw.line(P(px(i * 100), 665), P(px(i * 100), 665 - 12), stroke: black + 1.4pt)
  }
  txt(32, 330, [$tau_y$ (MN·$"m"^(-2)$)], size: 16pt, weight: "bold", rot: -90deg)

  // 曲线 B（空心三角）与 A（空心圆）
  ln(b-top.map(p => (px(p.at(0)), pya(p.at(1)))), stroke: black + 1.8pt)
  ln(a-top.map(p => (px(p.at(0)), pya(p.at(1)))), stroke: black + 1.8pt)
  let ctop-dash = (paint: black, thickness: 1.8pt, dash: (array: (8pt, 5pt)))
  ln(c-top.map(p => (px(p.at(0)), pya(p.at(1)))), stroke: ctop-dash)
  // 数据点标记
  for x in (5, 12, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 120, 135, 150, 165, 180, 195, 210, 225, 240, 260, 280, 300, 320, 340, 360, 380, 398) {
    let y = 360 * calc.exp(-x / 150) + 14
    circ(px(x), pya(y), 4.8, fill: white, stroke: black + 1.4pt)
  }
  for x in (3, 10, 18, 28, 38, 50, 62, 75, 90, 105, 120, 138, 155, 172, 190, 210, 230, 250, 270, 290, 310) {
    let y = 440 * calc.exp(-x / 145) + 5
    marker("triangle", px(x), pya(y), r: 5.6, fill: white, stroke: black + 1.4pt)
  }
  txt(px(55), pya(160), [A], size: 18pt, weight: "bold")
  txt(px(112), pya(205), [B], size: 18pt, weight: "bold")
  txt(px(165), pya(22), [150C(A)], size: 17pt, weight: "bold")
  draw.line(P(px(196), pya(48)), P(px(238), pya(82)), stroke: black + 1.3pt)

  // 右上角三角形试样示意
  ln(((465, 215), (610, 85), (610, 215)), close: true, stroke: black + 1.8pt)
  txt(540, 160, [A], size: 16pt)
  txt(590, 165, [B], size: 16pt)
  for (x, y) in ((570, 196), (606, 198)) {
    marker("circle", x, y, r: 5.0, fill: black, stroke: black + 0.5pt)
    draw.line(P(x, y - 14), P(x, y + 14), stroke: black + 1.4pt)
  }

  // ===================== 下方面板 =====================
  draw.line(P(100, 735), P(100, 998), stroke: black + 1.6pt)
  draw.line(P(100, 998), P(632, 998), stroke: black + 1.6pt)
  for i in range(0, 5) {
    let v = i * 2
    draw.line(P(100, pyb(v)), P(100 + 14, pyb(v)), stroke: black + 1.4pt)
    txt(88, pyb(v), str(v), size: 15pt, weight: "bold", anchor: "east")
  }
  for i in range(0, 5) {
    draw.line(P(px(i * 100), 998), P(px(i * 100), 998 - 12), stroke: black + 1.4pt)
    txt(px(i * 100), 1028, str(i * 100), size: 15pt, weight: "bold")
  }
  txt(38, 866, [$partial tau \/ partial ln dot(gamma)$ (MN·$"m"^(-2)$)], size: 15pt, weight: "bold", rot: -90deg)

  ln(a-bot.map(p => (px(p.at(0)), pyb(p.at(1)))), stroke: black + 1.8pt)
  ln(b-bot.map(p => (px(p.at(0)), pyb(p.at(1)))), stroke: black + 1.8pt)
  ln(c-bot.map(p => (px(p.at(0)), pyb(p.at(1)))), stroke: ctop-dash)
  // 标记严格沿对应曲线插值，避免高 x 段脱曲线
  let interp(pts, xv) = {
    let y = pts.last().at(1)
    for i in range(0, pts.len() - 1) {
      let (x0, y0) = pts.at(i)
      let (x1, y1) = pts.at(i + 1)
      if xv >= x0 and xv <= x1 {
        y = y0 + (y1 - y0) * (xv - x0) / (x1 - x0)
        break
      }
    }
    y
  }
  for x in (2, 10, 20, 30, 42, 55, 70, 85, 100, 118, 140, 160, 180, 200, 222, 240, 252, 266, 280, 295, 305) {
    circ(px(x), pyb(interp(a-bot, x)), 4.6, fill: white, stroke: black + 1.3pt)
  }
  for x in (2, 10, 20, 32, 45, 58, 72, 86, 100, 116, 132, 148, 165, 182, 200, 225, 250, 280, 300) {
    marker("triangle", px(x), pyb(interp(b-bot, x)), r: 5.4, fill: white, stroke: black + 1.3pt)
  }
  txt(px(86), pyb(6.45), [B], size: 18pt, weight: "bold")
  txt(px(128), pyb(3.35), [A], size: 18pt, weight: "bold")
  txt(px(250), pyb(6.05), [&], size: 18pt)
})
