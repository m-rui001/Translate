// =====================================================================
// 图 8.18 —— 三组纳米压痕载荷-深度曲线（a–c，含局部放大插图）及对应 P/h–h 关系（d–f）
// 原图：figures/fig_8_18.png（1016×687）
// 上图：Load (mN)–Penetration depth (nm)；下图：P/h (mN/nm)–Penetration depth (nm)，
// 粗黑线段标出塑性阶段斜率（slope: 0.06 / 0.10 / 0.05 / 0.10）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_p2r2.typ": p2-kit

#let W = 1016
#let H = 687
#let wcm = 14.0
#let (u, P, ln, rect, circ, ell, txt, arrow, marker, err) = p2-kit(W, H, wcm: wcm)

// ---- 上排面板 (a)–(c) 映射：y 47–372 ----
#let pxa(v) = 81 + v / 80 * 251
#let pya(v) = 372 - v / 1 * 325
#let pxb(v) = 405 + v / 200 * 253
#let pyb(v) = 372 - v / 4 * 325
#let pxc(v) = 733 + v / 270 * 253
#let pyc(v) = 372 - v / 8 * 325
// ---- 下排面板 (d)–(f) 映射：y 432–621 ----
#let pxd(v) = 81 + v / 80 * 251
#let pyd(v) = 621 - v / 20 * 189
#let pxe(v) = 405 + v / 200 * 253
#let pye(v) = 621 - v / 50 * 189
#let pxf(v) = 733 + v / 250 * 253
#let pyf(v) = 621 - v / 70 * 189

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, lang: "en")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ======================= (a) Load–depth =======================
  txt(18, 40, [(a)], size: 12pt)
  rect(81, 47, 332, 372, stroke: black + 1.4pt)
  for i in range(0, 5) {
    draw.line(P(pxa(i * 20), 372), P(pxa(i * 20), 372 - 8), stroke: black + 1.1pt)
    txt(pxa(i * 20), 392, str(i * 20), size: 9pt)
  }
  let ya-lab = ("0", "0.2", "0.4", "0.6", "0.8", "1")
  for i in range(0, 6) {
    let v = i * 0.2
    draw.line(P(81, pya(v)), P(81 + 8, pya(v)), stroke: black + 1.1pt)
    txt(73, pya(v), ya-lab.at(i), size: 10.5pt, anchor: "east")
  }
  txt(24, 206, [载荷（mN）], size: 11pt, rot: -90deg)
  txt(207, 417, [压入深度（nm）], size: 9.5pt)
  let load-a = ((0, 0), (5, 0.06), (10, 0.13), (15, 0.20), (20, 0.26), (25, 0.31), (30, 0.37), (35, 0.43), (42, 0.52), (50, 0.65), (56, 0.78), (60, 0.90), (63, 1.0))
  let unload-a = ((63, 1.0), (61.5, 0.78), (59, 0.55), (56, 0.34), (52.5, 0.18), (49, 0.08), (45, 0.025), (38, 0))
  ln(load-a.map(p => (pxa(p.at(0)), pya(p.at(1)))), stroke: black + 2.4pt)
  ln(unload-a.map(p => (pxa(p.at(0)), pya(p.at(1)))), stroke: black + 2.4pt)
  circ(pxa(7.5), pya(0.10), 9.3, stroke: black + 1.2pt)
  // 局部放大插图（上左，白色遮罩 + 小坐标框）
  rect(112, 52, 253, 168, fill: white, stroke: black + 1.0pt)
  rect(122, 64, 243, 156, stroke: black + 0.8pt)
  ln(((122, 150), (129, 145), (136, 143), (143, 148), (150, 139), (158, 132), (166, 130), (174, 120), (182, 114), (190, 118), (198, 108), (206, 102), (214, 96), (222, 100), (230, 88), (238, 84), (243, 80)), stroke: black + 1.4pt)
  draw.line(P(152, 142), P(196, 68), stroke: (paint: black, thickness: 0.8pt, dash: "dotted"))
  txt(122, 162, [0], size: 7pt, anchor: "west")
  txt(243, 162, [30], size: 7pt, anchor: "east")
  txt(126, 71, [0.3], size: 7pt, anchor: "west")

  // ======================= (b) Load–depth =======================
  txt(348, 40, [(b)], size: 12pt)
  rect(405, 47, 658, 372, stroke: black + 1.4pt)
  for i in range(0, 5) {
    draw.line(P(pxb(i * 50), 372), P(pxb(i * 50), 372 - 8), stroke: black + 1.1pt)
    txt(pxb(i * 50), 392, str(i * 50), size: 9pt)
  }
  for i in range(0, 5) {
    draw.line(P(405, pyb(i)), P(405 + 8, pyb(i)), stroke: black + 1.1pt)
    txt(397, pyb(i), str(i), size: 10.5pt, anchor: "east")
  }
  txt(350, 206, [载荷（mN）], size: 11pt, rot: -90deg)
  txt(531, 417, [压入深度（nm）], size: 9.5pt)
  let load-b = ((0, 0), (20, 0.25), (50, 0.62), (80, 1.12), (110, 1.9), (140, 2.9), (158, 3.8), (163, 4.0))
  let unload-b = ((163, 4.0), (161, 3.5), (157, 2.6), (152, 1.65), (146, 0.9), (139, 0.35), (132, 0.08), (126, 0.02), (104, 0))
  ln(load-b.map(p => (pxb(p.at(0)), pyb(p.at(1)))), stroke: black + 2.4pt)
  ln(unload-b.map(p => (pxb(p.at(0)), pyb(p.at(1)))), stroke: black + 2.4pt)
  circ(pxb(25), pyb(0.30), 9.3, stroke: black + 1.2pt)
  rect(422, 50, 548, 176, fill: white, stroke: black + 1.0pt)
  rect(432, 64, 538, 162, stroke: black + 0.8pt)
  ln(((432, 148), (441, 140), (451, 134), (461, 138), (471, 124), (481, 120), (491, 126), (501, 110), (511, 104), (521, 94), (530, 100), (538, 86)), stroke: black + 1.4pt)
  draw.line(P(470, 142), P(512, 68), stroke: (paint: black, thickness: 0.8pt, dash: "dotted"))
  txt(432, 168, [0], size: 7pt, anchor: "west")
  txt(538, 168, [30], size: 7pt, anchor: "east")
  txt(436, 71, [0.3], size: 7pt, anchor: "west")

  // ======================= (c) Load–depth =======================
  txt(676, 40, [(c)], size: 12pt)
  rect(733, 47, 986, 372, stroke: black + 1.4pt)
  for i in range(0, 3) {
    draw.line(P(pxc(i * 100), 372), P(pxc(i * 100), 372 - 8), stroke: black + 1.1pt)
    txt(pxc(i * 100), 392, str(i * 100), size: 9pt)
  }
  for i in range(0, 5) {
    draw.line(P(733, pyc(i * 2)), P(733 + 8, pyc(i * 2)), stroke: black + 1.1pt)
    txt(725, pyc(i * 2), str(i * 2), size: 10.5pt, anchor: "east")
  }
  txt(678, 206, [载荷（mN）], size: 11pt, rot: -90deg)
  txt(859, 417, [压入深度（nm）], size: 9.5pt)
  let load-c = ((0, 0), (50, 0.7), (100, 1.6), (150, 2.9), (200, 4.9), (230, 6.5), (245, 7.6), (250, 8.0))
  let unload-c = ((250, 8.0), (248, 7.0), (244, 5.5), (238, 4.0), (230, 2.5), (222, 1.2), (214, 0.4), (205, 0.05), (195, 0))
  ln(load-c.map(p => (pxc(p.at(0)), pyc(p.at(1)))), stroke: black + 2.4pt)
  ln(unload-c.map(p => (pxc(p.at(0)), pyc(p.at(1)))), stroke: black + 2.4pt)
  circ(pxc(30), pyc(0.45), 9.3, stroke: black + 1.2pt)
  rect(750, 50, 862, 176, fill: white, stroke: black + 1.0pt)
  rect(760, 64, 850, 163, stroke: black + 0.8pt)
  ln(((760, 150), (772, 142), (786, 138), (800, 140), (812, 124), (826, 118), (838, 110), (850, 98)), stroke: black + 1.4pt)
  draw.line(P(790, 142), P(828, 68), stroke: (paint: black, thickness: 0.8pt, dash: "dotted"))
  txt(760, 169, [0], size: 7pt, anchor: "west")
  txt(850, 169, [30], size: 7pt, anchor: "east")
  txt(764, 71, [0.3], size: 7pt, anchor: "west")

  // ======================= (d) P/h–depth =======================
  txt(12, 424, [(d)], size: 12pt)
  rect(81, 432, 332, 621, stroke: black + 1.4pt)
  for i in range(0, 5) {
    draw.line(P(pxd(i * 20), 621), P(pxd(i * 20), 621 - 7), stroke: black + 1.1pt)
    txt(pxd(i * 20), 640, str(i * 20), size: 10.5pt)
  }
  for i in range(0, 5) {
    draw.line(P(81, pyd(i * 5)), P(81 + 7, pyd(i * 5)), stroke: black + 1.1pt)
    txt(73, pyd(i * 5), str(i * 5), size: 10.5pt, anchor: "east")
  }
  txt(24, 526, [P/h（mN/nm）], size: 11pt, rot: -90deg)
  txt(207, 668, [压入深度（nm）], size: 10.5pt)
  let d-pts = ((4, 9.5), (5, 10.8), (7, 12.5), (9, 14.5), (11, 15.5), (13, 16.3), (16, 15.2), (19, 16.5), (22, 15.0), (26, 14.2), (30, 13.8), (35, 13.6), (42, 13.9), (50, 14.4), (60, 15.0))
  ln(d-pts.map(p => (pxd(p.at(0)), pyd(p.at(1)))), stroke: rgb("#9a9a9a") + 4.0pt)
  draw.line(P(pxd(35), pyd(13.4)), P(pxd(60), pyd(15.0)), stroke: black + 2.4pt)
  txt(pxd(37), pyd(10.6), [斜率：0.06], size: 11pt)

  // ======================= (e) P/h–depth =======================
  txt(350, 424, [(e)], size: 12pt)
  rect(405, 432, 658, 621, stroke: black + 1.4pt)
  for i in range(0, 5) {
    draw.line(P(pxe(i * 50), 621), P(pxe(i * 50), 621 - 7), stroke: black + 1.1pt)
    txt(pxe(i * 50), 640, str(i * 50), size: 10.5pt)
  }
  for i in range(0, 6) {
    draw.line(P(405, pye(i * 10)), P(405 + 7, pye(i * 10)), stroke: black + 1.1pt)
    txt(397, pye(i * 10), str(i * 10), size: 10.5pt, anchor: "east")
  }
  txt(350, 526, [P/h（mN/nm）], size: 11pt, rot: -90deg)
  txt(531, 668, [压入深度（nm）], size: 10.5pt)
  let e-pts = ((9, 19.5), (10, 16.5), (13, 13.6), (20, 13.3), (30, 14.0), (45, 15.2), (60, 16.6), (70, 17.6), (85, 19.0), (110, 21.0), (140, 23.2), (155, 24.5))
  ln(e-pts.map(p => (pxe(p.at(0)), pye(p.at(1)))), stroke: rgb("#9a9a9a") + 4.0pt)
  draw.line(P(pxe(18), pye(13.2)), P(pxe(65), pye(17.0)), stroke: black + 2.4pt)
  draw.line(P(pxe(60), pye(16.2)), P(pxe(155), pye(24.5)), stroke: black + 2.4pt)
  txt(pxe(58), pye(9.0), [斜率：0.06], size: 11pt)
  txt(pxe(105), pye(28.0), [斜率：0.10], size: 11pt)

  // ======================= (f) P/h–depth =======================
  txt(676, 424, [(f)], size: 12pt)
  rect(733, 432, 986, 621, stroke: black + 1.4pt)
  for i in range(0, 4) {
    draw.line(P(pxf(i * 100), 621), P(pxf(i * 100), 621 - 7), stroke: black + 1.1pt)
    txt(pxf(i * 100), 640, str(i * 100), size: 10.5pt)
  }
  for i in range(0, 5) {
    draw.line(P(733, pyf(i * 20)), P(733 + 7, pyf(i * 20)), stroke: black + 1.1pt)
    txt(725, pyf(i * 20), str(i * 20), size: 10.5pt, anchor: "east")
  }
  txt(679, 526, [P/h（mN/nm）], size: 11pt, rot: -90deg)
  txt(859, 668, [压入深度（nm）], size: 10.5pt)
  let f-pts = ((0, 14.8), (10, 14.0), (20, 13.6), (35, 13.8), (60, 14.4), (100, 16.5), (150, 20.0), (220, 27.5))
  ln(f-pts.map(p => (pxf(p.at(0)), pyf(p.at(1)))), stroke: rgb("#9a9a9a") + 4.0pt)
  draw.line(P(pxf(35), pyf(13.6)), P(pxf(220), pyf(27.5)), stroke: black + 2.4pt)
  txt(pxf(62), pyf(9.8), [斜率：0.05], size: 9pt)
  txt(pxf(187), pyf(9.8), [斜率：0.10], size: 9pt)
})
