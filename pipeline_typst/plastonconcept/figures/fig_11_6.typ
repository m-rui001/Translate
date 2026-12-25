// =====================================================================
// 图 11.6 —— 层错能对 γ-ε 马氏体转变、ε/孪晶束、孪生与位错胞形成的影响范围
// 原图：figures/fig_11_6.png（886×551）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 886
#let H = 551
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 11pt, lang: "en")

// 实心三角箭头（指向 left 或 right）
#let head(x, y, dir, s: 14, w: 5) = {
  if dir == "right" {
    ln(((x, y), (x - s, y - w), (x - s, y + w)), fill: black, stroke: none)
  } else {
    ln(((x, y), (x + s, y - w), (x + s, y + w)), fill: black, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 横坐标轴 ----------------
  draw.line(P(42, 428), P(858, 428), stroke: black + 1.8pt)
  head(872, 428, "right", s: 16, w: 6)
  // 刻度 0..50 步长 10
  for i in range(0, 6) {
    let x = 48 + i * 130
    draw.line(P(x, 428), P(x, 418), stroke: black + 1.8pt)
    txt(x, 452, str(i * 10), size: 10.5pt)
  }
  txt(470, 498, [层错能，mJ/m²], size: 11.2pt)

  // ---------------- ε 与孪晶束 ----------------
  txt(217, 22, [ε 马氏体与孪晶的], size: 11.5pt)
  txt(217, 58, [束状组织], size: 11.5pt)
  draw.line(P(205, 93), P(290, 93), stroke: black + 1.8pt)
  head(200, 93, "left", s: 12, w: 4.5)
  head(298, 93, "right", s: 12, w: 4.5)

  // ---------------- 孪生区间 ----------------
  txt(450, 158, [孪生], size: 11.5pt)
  draw.line(P(505, 183), P(270, 183), stroke: black + 1.8pt)
  head(260, 183, "left", s: 13, w: 5)
  // 虚线延伸段（向右）
  for seg in (0, 1, 2, 3) {
    let x0 = 515 + seg * 30
    if x0 < 600 {
      draw.line(P(x0, 183), P(x0 + 18, 183), stroke: black + 1.8pt)
    }
  }
  head(620, 183, "right", s: 13, w: 5)

  // ---------------- 马氏体转变区间 ----------------
  txt(148, 287, [γ–ε 马氏体], size: 11.5pt)
  txt(148, 323, [相变], size: 11.5pt)
  draw.line(P(56, 345), P(245, 345), stroke: black + 1.8pt)
  head(258, 345, "right", s: 13, w: 5)

  // ---------------- 位错胞区间 ----------------
  txt(620, 309, [位错胞], size: 11.5pt)
  draw.line(P(705, 345), P(458, 345), stroke: black + 1.8pt)
  head(446, 345, "left", s: 13, w: 5)
  for seg in (0, 1, 2, 3, 4) {
    let x0 = 718 + seg * 30
    if x0 < 832 {
      draw.line(P(x0, 345), P(x0 + 18, 345), stroke: black + 1.8pt)
    }
  }
  head(842, 345, "right", s: 13, w: 5)
})
