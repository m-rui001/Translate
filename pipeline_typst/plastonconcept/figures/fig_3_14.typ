// =====================================================================
// 图 3.14 —— 晶界能与取向差角关系及 Σ11、Σ15 晶界原子结构
// 原图：figures/fig_3_14.png（1018×691）
// (a) 晶界能–取向差角曲线（黑实心为 Σ3 等特殊晶界，标数字为 Σ 值）；
// (b)(c) |BBB| 与 |BBC| 结构单元原子像；(d)(e) Σ11/Σ15 晶格重位模型。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 1018
#let H = 691
#let wcm = 14.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 5.0pt, lang: "en")

// 原子柱点阵（斜排，带明暗交替）
#let atom-strip(x0, y0, x1, y1, dx: 8.2, dy: 7.4, col: rgb("#6a6a6a")) = {
  let rows = int((y1 - y0) / dy)
  for j in range(0, rows) {
    let y = y0 + j * dy
    let off = if calc.rem(j, 2) == 1 { dx / 2 } else { 0 }
    let cols = int((x1 - x0) / dx)
    for i in range(0, cols) {
      let x = x0 + i * dx + off
      let v = 0.55 + 0.28 * calc.sin(i * 0.9 + j * 1.7)
      circ(x, y, 3.3, fill: rgb(int(170 * v + 50), int(170 * v + 50), int(170 * v + 50)), stroke: none)
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // =================== (a) 晶界能曲线 ===================
  txt(8, 18, [(a)], size: 7.2pt, anchor: "west")
  let x0 = 81.5
  let x1 = 364.5
  let y0 = 41.5
  let y1 = 612.5
  let X(t) = x0 + (t - 30) / 70 * (x1 - x0)
  let Y(e) = y1 - (e - 100) / 400 * (y1 - y0)
  rect(x0, y0, x1, y1, fill: none, stroke: black + 1.4pt)
  for k in range(30, 101, step: 10) {
    let xx = X(k)
    draw.line(P(xx, y1), P(xx, y1 + 8), stroke: black + 1.0pt)
    draw.line(P(xx, y0), P(xx, y0 - 8), stroke: black + 1.0pt)
    txt(xx, y1 + 24, str(k), size: 5.8pt)
  }
  for k in range(100, 501, step: 50) {
    let yy = Y(k)
    draw.line(P(x0, yy), P(x0 + 8, yy), stroke: black + 1.0pt)
    draw.line(P(x1, yy), P(x1 - 8, yy), stroke: black + 1.0pt)
    txt(x0 - 8, yy, str(k), size: 5.8pt, anchor: "east")
  }
  txt((x0 + x1) / 2, y1 + 54, [取向差角 $theta$（°）], size: 6.3pt)
  txt(24, (y0 + y1) / 2, [晶界能（mJ/m²）], size: 6.3pt, rot: -90deg)

  // 数据点：空心圆与两个黑实心点(Σ11、Σ15)
  let open-pts = ((31.8, 465.7), (34.4, 442.3), (38.8, 468.8), (45.1, 438.3),
                  (52.6, 382.9), (55.9, 349.2), (57.5, 323.9), (70.4, 345.1),
                  (72.9, 381.1), (85.6, 459.8), (89.3, 481.5), (93.4, 495.6))
  let solid-pts = ((62.96, 150.0), (78.46, 430.0))
  // 折线：按角度顺序连接全部点
  let all-pts = ((31.8, 465.7), (34.4, 442.3), (38.8, 468.8), (45.1, 438.3),
                 (52.6, 382.9), (55.9, 349.2), (57.5, 323.9), (62.96, 150.0),
                 (70.4, 345.1), (72.9, 381.1), (78.46, 430.0), (85.6, 459.8),
                 (89.3, 481.5), (93.4, 495.6))
  for i in range(0, all-pts.len() - 1) {
    let a = all-pts.at(i)
    let b = all-pts.at(i + 1)
    draw.line(P(X(a.at(0)), Y(a.at(1))), P(X(b.at(0)), Y(b.at(1))), stroke: black + 1.2pt)
  }
  for p in open-pts {
    circ(X(p.at(0)), Y(p.at(1)), 5.6, fill: white, stroke: black + 1.4pt)
  }
  for p in solid-pts {
    circ(X(p.at(0)), Y(p.at(1)), 5.8, fill: black, stroke: black + 1.2pt)
  }
  // Σ 值数字标签（与原图位置一致）
  for (px, py, lab) in (
    (38.2, 454, "87"), (33.2, 420, "35"), (41.0, 479, "55"), (43.6, 424, "21"),
    (47.6, 372, "31"), (51.2, 338, "125"), (52.4, 310, "105"), (65.6, 133, "11"),
    (66.2, 333, "73"), (76.2, 361, "77"), (81.2, 405, "15"), (82.0, 440, "59"),
    (85.4, 468, "49"),
  ) {
    txt(X(px), Y(py), lab, size: 5.5pt)
  }
  txt(X(99.0), Y(493.5), [103], size: 5.5pt, anchor: "east")

  // =================== (b)(c) 顶部原子结构 ===================
  rect(372, 18, 660, 244, fill: rgb("#f0f0f0"), stroke: none)
  atom-strip(378, 24, 656, 210, dx: 8.4, dy: 7.2)
  // 倾斜的结构单元链（白色菱形/蝴蝶结）
  for k in range(0, 12) {
    let cx = 392 + k * 22
    let cy = 120 + k * 2.2
    ln(((cx, cy - 11), (cx + 10, cy), (cx, cy + 11), (cx - 8, cy)), close: true, fill: white, stroke: rgb("#555555") + 1.1pt)
  }
  txt(492, 204, [|BBB|], size: 7.0pt)
  txt(376, 232, [(b) $Sigma$11, $theta$ = 62.96°], size: 6.1pt, anchor: "west")

  rect(676, 18, 1002, 244, fill: rgb("#f0f0f0"), stroke: none)
  atom-strip(682, 24, 998, 210, dx: 8.4, dy: 7.2)
  for k in range(0, 10) {
    let cx = 720 + k * 27
    let cy = 120 + k * 2.4
    if calc.rem(k, 2) == 0 {
      ln(((cx, cy - 12), (cx + 11, cy), (cx, cy + 12), (cx - 10, cy)), close: true, fill: white, stroke: rgb("#555555") + 1.1pt)
    } else {
      ln(((cx, cy - 15), (cx + 6, cy - 3), (cx + 15, cy), (cx + 6, cy + 3), (cx, cy + 15),
          (cx - 6, cy + 3), (cx - 14, cy), (cx - 6, cy - 3)), close: true, fill: rgb("#8a8a8a"), stroke: rgb("#555555") + 1.1pt)
    }
  }
  // B、C 标注与箭头
  rect(736, 58, 762, 86, fill: white, stroke: rgb("#888888") + 1.0pt)
  txt(749, 72, [$B$], size: 6.6pt)
  arrow((752, 88), (748, 106), stroke: black + 1.4pt, fill: black, head: 9, wing: 3.8)
  txt(800, 64, [$C$], size: 6.6pt)
  arrow((792, 74), (776, 108), stroke: black + 1.4pt, fill: black, head: 9, wing: 3.8)
  txt(830, 204, [|BBC|], size: 7.0pt)
  txt(680, 232, [(c) $Sigma$15, $theta$ = 78.46°], size: 6.1pt, anchor: "west")

  // =================== (d)(e) 底部晶格模型 ===================
  // 点阵底（只覆盖 (d)(e) 模型区域）
  for j in range(0, 16) {
    for i in range(0, 58) {
      circ(372 + i * 10.2, 258 + j * 13.5, 1.5, fill: rgb("#9a9a9a"), stroke: none)
    }
  }
  // (d) 上下两晶粒（Grain II / Grain I）
  rect(372, 262, 470, 348, fill: rgb("#d8d8d8"), stroke: rgb("#555555") + 1.1pt)
  rect(372, 348, 470, 446, fill: rgb("#d8d8d8"), stroke: rgb("#555555") + 1.1pt)
  txt(380, 274, [晶粒 II], size: 5.0pt, anchor: "west")
  txt(380, 434, [晶粒 I], size: 5.0pt, anchor: "west")
  // Σ11 重位点阵框
  rect(484, 278, 612, 446, fill: none, stroke: black + 2.0pt)
  draw.line(P(484, 362), P(612, 362), stroke: black + 1.4pt)
  // Burgers 矢量箭头
  arrow((474, 316), (432, 300), stroke: black + 1.4pt, fill: black, head: 9, wing: 3.8)
  arrow((428, 410), (474, 386), stroke: black + 1.4pt, fill: black, head: 9, wing: 3.8)
  txt(474, 252, [$b^"II" = 1/3[131]_("II"),   b^"I" = 1/27[714]_("I")$], size: 4.6pt, anchor: "west")
  txt(428, 286, [$1/2[110]_("II")$], size: 4.6pt, anchor: "east")
  txt(436, 318, [$2/3[111]_("II")$], size: 4.6pt, anchor: "east")
  txt(444, 378, [$1/2[1 overline(1) 0]_("I")$], size: 4.6pt, anchor: "east")
  txt(446, 398, [$2/3[1 overline(1) 1]_("I")$], size: 4.6pt, anchor: "east")
  txt(484, 462, [$b^"II" = 1/3[3 overline(1) 1]_("II"),   b^"I" = 1/27[174]_("I")$], size: 4.6pt, anchor: "west")
  txt(372, 482, [(d) $Sigma$11, $theta$ = 62.96°], size: 6.0pt, anchor: "west")

  // (e) Σ15 倾斜重位框 + 界面位错
  ln(((716, 286), (872, 298), (880, 432), (722, 452)), close: true, fill: none, stroke: black + 2.4pt)
  for (x, y, r) in ((706, 362, 90deg), (726, 440, -70deg), (772, 410, -70deg), (838, 380, 90deg)) {
    draw.line(P(x, y), P(x + 14 * calc.cos(r), y + 14 * calc.sin(r)), stroke: black + 1.8pt)
    draw.line(P(x - 6 * calc.sin(r), y + 6 * calc.cos(r)), P(x + 6 * calc.sin(r), y - 6 * calc.cos(r)), stroke: black + 1.8pt)
  }
  draw.line(P(888, 404), P(922, 350), stroke: black + 1.0pt)
  txt(892, 336, [$b^"I" = 1/2[110]_("I")$], size: 4.6pt, anchor: "west")
  txt(726, 272, [$b^"I" = 2 b^"II" = 2/3[1 overline(3) 1]_("II")$], size: 4.6pt, anchor: "west")
  txt(730, 414, [$b^"I" = 2 b^"II" = 2/11[3 overline(1) 1]_("I")$], size: 4.6pt, anchor: "west")
  txt(700, 482, [(e) $Sigma$15, $theta$ = 78.46°], size: 6.0pt, anchor: "west")
})
