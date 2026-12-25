// =====================================================================
// 图 9.2 —— 两种变形条件下的应力 s 与位错密度 ρ 演化：(a) 大应变拉伸；(b) 小应变
// 原图：figures/fig_9_2.png（884×1331）
// 红线：应力（左轴）；蓝色空心三角：位错密度（右轴）；面板 (a) 标 III/IV，
// 面板 (b) 标 I/II/III 并有虚线外推与平台趋势线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 884
#let H = 1331
#let wcm = 12.5
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm, font: "Times New Roman")

#let cred = rgb("#d42a1e")
#let cblue = rgb("#3a45a8")

// 面板 (a)：x 110–714（0–50），y 55–519
#let pxa(v) = 110 + v / 50 * 604
#let pya(v) = 519 - v / 100 * 464
#let pra(v) = 519 - v / 8 * 464
// 面板 (b)：x 110–714（0–10），y 731–1211
#let pxb(v) = 110 + v / 10 * 604
#let pyb(v) = 1211 - v / 100 * 480
#let prb(v) = 1211 - v / 7 * 480

// 面板 (a) 位错密度三角（右轴 1e14）
#let tri-a = {
  let out = ()
  // 0–40：随应变近线性上升
  for i in range(0, 70) {
    let x = 0.2 + i * 0.56
    let base = 0.9 + x / 42 * 4.3
    let v = base + 0.55 * calc.sin(i * 1.7) + 0.28 * calc.sin(i * 3.9)
    out.push((x, calc.max(0.6, v)))
  }
  // 40–46：峰值附近
  for i in range(0, 14) {
    let x = 40.2 + i * 0.42
    let v = 5.0 + (x - 40) / 6 * 1.3 + 0.38 * calc.sin(i * 2.3)
    out.push((x, v))
  }
  // 46–50：断裂后急剧下降
  for i in range(0, 10) {
    let x = 46.2 + i * 0.38
    let v = 4.0 + 0.5 * calc.sin(i * 2.7)
    out.push((x, v))
  }
  out
}
// 面板 (b) 位错密度三角
#let tri-b = {
  let out = ()
  for i in range(0, 5) {
    out.push((0.05 + i * 0.18, 0.88 + i * 0.14 + 0.03 * calc.sin(i * 2.0)))
  }
  for i in range(0, 46) {
    let x = 1.0 + i * 0.195
    let base = 1.58 + (x - 1) / 9 * 0.76
    let v = base + 0.13 * calc.sin(i * 1.9) + 0.08 * calc.sin(i * 4.3)
    out.push((x, v))
  }
  out
}

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Times New Roman", size: 14pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============================ (a) ============================
  txt(215, 53, [(a)], size: 16pt, weight: "bold")
  rect(110, 55, 714, 519, stroke: black + 1.3pt)
  for i in range(0, 6) {
    let v = i * 10
    draw.line(P(pxa(v), 519), P(pxa(v), 519 - 12), stroke: black + 1.1pt)
    txt(pxa(v), 551, str(v), size: 14pt, weight: "bold")
  }
  for i in range(0, 5) {
    let v = i * 25
    draw.line(P(110, pya(v)), P(110 + 12, pya(v)), stroke: black + 1.1pt)
    if i > 0 { txt(98, pya(v), str(v), size: 14pt, weight: "bold", anchor: "east") }
  }
  txt(96, pya(0), "0", size: 14pt, weight: "bold", anchor: "east")
  for i in range(0, 4) {
    let v = i * 2
    draw.line(P(714, pra(v)), P(714 - 12, pra(v)), stroke: black + 1.1pt)
    txt(727, pra(v), str(v), size: 14pt, weight: "bold", anchor: "west")
  }
  txt(727, pra(8) - 6, [8×10¹⁴], size: 13pt, weight: "bold", anchor: "west")
  txt(24, 287, [应力，s /MPa], size: 14.5pt, weight: "bold", rot: -90deg)
  txt(857, 287, [位错密度，$rho$/$"m"^(-2)$], size: 14.5pt, weight: "bold", rot: 90deg)
  txt(412, 594, [应变，e /%], size: 14.5pt, weight: "bold")
  txt(pxa(21), pya(92), [III], size: 16.5pt, weight: "bold")
  txt(pxa(45.5), pya(92), [IV], size: 16.5pt, weight: "bold")

  // (a) 位错密度三角
  for p in tri-a {
    marker("triangle", pxa(p.at(0)), pra(p.at(1)), r: 5.8, fill: white, stroke: cblue + 1.3pt)
  }
  // (a) 应力曲线
  let sa = ((0, 0), (0.5, 12), (1, 23), (2, 38), (3, 47), (5, 60), (8, 70), (12, 76), (16, 79), (20, 82), (25, 85), (30, 87), (35, 88), (40, 88), (43, 87), (45, 82), (46.5, 72), (47.3, 50), (47.6, 20), (47.8, 0))
  ln(sa.map(p => (pxa(p.at(0)), pya(p.at(1)))), stroke: cred + 2.0pt)
  // (a) 图例
  rect(506, 395, 655, 472, fill: white, stroke: black + 1.3pt)
  draw.line(P(519, 421), P(565, 421), stroke: cred + 2.0pt)
  txt(578, 421, [应力], size: 13.5pt, weight: "bold", anchor: "west")
  marker("triangle", 542, 453, r: 6.2, fill: white, stroke: cblue + 1.3pt)
  txt(578, 453, [$rho$], size: 14pt, weight: "bold", anchor: "west")

  // ============================ (b) ============================
  txt(215, 682, [(b)], size: 16pt, weight: "bold")
  rect(110, 731, 714, 1211, stroke: black + 1.3pt)
  for i in range(0, 11) {
    draw.line(P(pxb(i), 1211), P(pxb(i), 1211 - 12), stroke: black + 1.1pt)
    txt(pxb(i), 1244, str(i), size: 14pt, weight: "bold")
  }
  for i in range(0, 11) {
    let v = i * 10
    draw.line(P(110, pyb(v)), P(110 + 12, pyb(v)), stroke: black + 1.1pt)
    txt(98, pyb(v), str(v), size: 14pt, weight: "bold", anchor: "east")
  }
  for i in range(0, 7) {
    let v = i * 1
    draw.line(P(714, prb(v)), P(714 - 12, prb(v)), stroke: black + 1.1pt)
    txt(727, prb(v), str(v), size: 14pt, weight: "bold", anchor: "west")
  }
  txt(727, prb(7) - 6, [7×10¹⁴], size: 13pt, weight: "bold", anchor: "west")
  txt(24, 971, [应力，s /MPa], size: 14.5pt, weight: "bold", rot: -90deg)
  txt(857, 971, [位错密度，$rho$/$"m"^(-2)$], size: 14.5pt, weight: "bold", rot: 90deg)
  txt(412, 1288, [应变变化，e /%], size: 14.5pt, weight: "bold")

  // (b) 阶段分界点线与 I / II / III
  let dot = (paint: black, thickness: 1.3pt, dash: (array: (2pt, 3pt)))
  draw.line(P(pxb(0.45), 731), P(pxb(0.45), 1211), stroke: dot)
  draw.line(P(pxb(0.85), 731), P(pxb(0.85), 1211), stroke: dot)
  txt(pxb(0.18), pyb(84), [I], size: 16.5pt, weight: "bold")
  txt(pxb(0.66), pyb(84), [II], size: 16.5pt, weight: "bold")
  txt(pxb(3.5), pyb(84), [III], size: 16.5pt, weight: "bold")

  // (b) 虚线与点划线外推
  draw.line(P(pxb(0.45), pyb(13)), P(pxb(1.55), pyb(70)), stroke: (paint: black, thickness: 1.3pt, dash: (array: (6pt, 5pt))))
  draw.line(P(pxb(0.85), pyb(33)), P(pxb(1.55), pyb(72)), stroke: (paint: black, thickness: 1.3pt, dash: (array: (8pt, 4pt, 2pt, 4pt))))

  // (b) 位错密度三角与平台趋势线
  draw.line(P(pxb(1.0), prb(1.55)), P(pxb(10.0), prb(2.30)), stroke: black + 1.3pt)
  for p in tri-b {
    marker("triangle", pxb(p.at(0)), prb(p.at(1)), r: 5.8, fill: white, stroke: cblue + 1.3pt)
  }
  // (b) 应力曲线
  let sb = ((0, 0), (0.45, 13), (0.85, 26), (1, 30), (1.3, 38), (1.7, 43), (2.2, 48), (3, 53), (4, 58), (5, 62), (6, 66), (7, 69), (8, 72), (9, 74), (10, 76))
  ln(sb.map(p => (pxb(p.at(0)), pyb(p.at(1)))), stroke: cred + 2.0pt)
})
