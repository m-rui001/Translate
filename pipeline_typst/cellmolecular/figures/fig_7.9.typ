// =====================================================================
// 图 7.9 —— 叶绿体的低倍与高倍透射电镜横切面（EM Cross-Sections）
// 原图：figures/fig_7.9.jpeg（881×581）
// 原图为电镜照片，本重绘以灰阶矢量纹理近似示意；保留全部标注、引线与标尺。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit3.typ": kit, ink, st

#let W = 881
#let H = 581
#let k = kit(W, H, wcm: 14.0)
#let (P, rect, ellipse, circle, ln, arr, poly, curve, txt, u) = (k.P, k.rect, k.ellipse, k.circle, k.ln, k.arr, k.poly, k.curve, k.txt, k.u)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 3.29pt, lang: "zh", region: "cn")

// 灰阶电镜纹理板
#let em-panel(x0, y0, x1, y1, seed) = {
  rect(x0, y0, x1, y1, fill: rgb("#b8b8b8"), stroke: st(ink, 1.2pt))
  for i in range(150) {
    let px = x0 + 6 + calc.rem(i * 71 + seed * 43, 997) / 997 * (x1 - x0 - 10)
    let py = y0 + 6 + calc.rem(i * 113 + seed * 61, 991) / 991 * (y1 - y0 - 10)
    let r = 3 + calc.rem(i * 13 + seed, 7) * 1.4
    let g = 150 + calc.rem(i * 17 + seed, 50)
    circle(px, py, r, fill: rgb(g, g, g), stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 标题 ----------------
  txt(440, 22, [低倍和高倍电子显微镜横截面], size: 10.28pt, weight: "bold")
  txt(440, 60, [通过叶绿体], size: 10.28pt, weight: "bold")

  // ================= 左侧低倍图 =================
  em-panel(47, 95, 305, 570, 1)
  // 叶绿体内部沿长轴的片层/基粒暗带
  for i in range(7) {
    let off = (i - 3) * 22
    curve(((150 + off, 125), (170 + off * 0.6, 250), (175 + off * 0.5, 360),
           (150 + off * 0.7, 480), (135 + off * 0.4, 540)),
          stroke: st(rgb("#3a3a3a"), 5pt))
  }
  for i in range(9) {
    let yy = 190 + i * 32
    curve(((105, yy), (140, yy + 8), (180, yy - 5), (215, yy + 4)),
          stroke: st(rgb("#2a2a2a"), 2.2pt))
  }
  // 底部暗色膜边界
  for i in range(5) {
    let yy = 500 + i * 12
    curve(((60, yy), (120, yy + 6), (190, yy - 4), (260, yy + 5)),
          stroke: st(rgb("#3a3a3a"), 1.6pt))
  }
  // 标尺 1 μM
  ln((55, 528), (135, 528), stroke: st(white, 3pt))
  ln((55, 528), (135, 528), stroke: st(ink, 2pt))
  txt(95, 550, [1 μM], size: 9.46pt, weight: "bold")

  // ================= 右侧高倍图 =================
  em-panel(480, 205, 830, 480, 2)
  // 基粒堆叠（竖直条带）
  for i in range(12) {
    let xx = 630 + i * 8
    ln((xx, 225), (xx - 10, 470), stroke: st(rgb("#3a3a3a"), 2.2pt))
  }
  // 右侧粗片层
  for i in range(4) {
    let xx = 735 + i * 9
    ln((xx, 225), (xx - 12, 470), stroke: st(rgb("#4a4a4a"), 3pt))
  }
  // 球状体（plastoglobules，暗色圆点）
  ellipse(736, 224, 14, 9, fill: rgb("#2a2a2a"))
  ellipse(708, 262, 15, 11, fill: rgb("#2a2a2a"))
  ellipse(812, 285, 12, 8, fill: rgb("#3a3a3a"))
  // 标尺 200 nm
  ln((753, 448), (820, 448), stroke: st(white, 3pt))
  ln((753, 448), (820, 448), stroke: st(ink, 1.8pt))
  txt(786, 466, [200 nm], size: 6.58pt, weight: "bold")

  // ================= 标注与引线 =================
  // Plastoglobules
  draw.content(P(310, 120), anchor: "west", text(size: 8.23pt, weight: "bold", style: "italic")[
    Plastoglobules
  ])
  ln((480, 128), (736, 224), stroke: st(ink, 2pt))

  // Interthylakoid membranes
  draw.content(P(310, 182), anchor: "west", text(size: 8.23pt, weight: "bold", style: "italic")[
    Interthylakoid \ membranes
  ])
  // 白线（深色描边）指向左图
  for (a, b) in (((330, 216), (160, 226)), ((330, 232), (120, 300)),
                 ((330, 300), (150, 335)), ((478, 214), (648, 228))) {
    ln(a, b, stroke: st(rgb("#404040"), 4.4pt))
    ln(a, b, stroke: st(white, 2.4pt))
  }

  // Grana (thylakoid stacks)
  draw.content(P(310, 270), anchor: "west", text(size: 7.81pt, weight: "bold", style: "italic")[
    Grana \ (thylakoid \ stacks)
  ])
  ln((478, 294), (655, 330), stroke: st(ink, 2pt))

  // stroma
  draw.content(P(305, 355), anchor: "west", text(size: 7.81pt, weight: "bold", style: "italic")[
    stroma - \ contains \ DNA, \ RNA, \ ribosomes
  ])
  ln((478, 394), (495, 394), stroke: st(ink, 2pt))

  // outer & inner membrane
  draw.content(P(305, 500), anchor: "west", text(size: 7.81pt, weight: "bold", style: "italic")[
    outer & inner \ membrane
  ])
  ln((330, 536), (300, 540), stroke: st(rgb("#404040"), 4.4pt))
  ln((330, 536), (300, 540), stroke: st(white, 2.2pt))
})
