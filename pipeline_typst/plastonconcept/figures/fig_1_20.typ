// =====================================================================
// 图 1.20 —— 通过变形模式顺序形核与应变硬化率再生实现强塑性兼顾的示意图
// 原图：figures/fig_1_20.png（670×704）
// 黑：Mode-1（常规位错滑移）；蓝：Mode-2；红：Mode-3。实线为 σ–ε，
// 虚线/点线为相应加工硬化率 dσ/dε；底部虚线框示意 UFG 晶界处新变形模式形核。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit_plaston1.typ": book-kit

#let W = 670
#let H = 704
#let wcm = 10.5
#let (u, P, ln, rect, circ, ell, txt, arrow) = book-kit(W, H, wcm: wcm)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman",), size: 9pt, lang: "en")

#let c-red = rgb("#e03030")
#let c-blue = rgb("#2f45c8")
#let c-gray = rgb("#6e6e6e")
#let dot-st = (paint: black, thickness: 1.4pt, dash: (1.2pt, 2.2pt))
#let dash-gray = (paint: c-gray, thickness: 1.0pt, dash: "dashed")

// 折线（像素坐标）
#let line(pts, stroke: black + 1.4pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: stroke)
}

// 点线（圆头点）
#let dotted(pts, col) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))),
    stroke: (paint: col, thickness: 1.5pt, dash: (1.0pt, 2.4pt)))
}

// 粗箭头（直线 + 实心三角头）
#let big-arrow(a, b, col, w: 1.5pt, head: 11, wing: 4.5) = {
  arrow(a, b, stroke: col + w, fill: col, head: head, wing: wing)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 主坐标框 ----------
  rect(105, 15, 648, 468, fill: none, stroke: black + 1.3pt)

  // 轴标题（旋转 90°）
  txt(28, 240, [真应力，$sigma$], size: 10.5pt, rot: -90deg)
  txt(60, 240, [加工硬化率，$dif sigma \/ dif epsilon$], size: 10.5pt, rot: -90deg)
  txt(372, 500, [真应变，$epsilon$], size: 10.5pt)

  // dσ/dε 说明
  txt(172, 77, [$dif sigma \/ dif epsilon$], size: 10.5pt)

  // ---------- Mode-1（黑色）：σ 实线与 dσ/dε 点线 ----------
  line(((108, 392), (112, 372), (122, 360), (140, 356), (170, 352), (210, 348),
        (250, 344), (290, 340), (327, 337), (370, 334), (410, 331), (445, 329)),
       stroke: black + 1.5pt)
  dotted(((124, 48), (129, 78), (137, 118), (148, 158), (166, 200), (190, 248),
          (220, 288), (252, 315), (287, 335), (324, 348), (358, 356), (392, 360)),
         black)
  // 黑色圆点（Mode-1 失效点）
  circ(327, 337, 5.5, fill: black, stroke: none)
  txt(405, 364, [$sigma$], size: 10.5pt)

  // ---------- Mode-2（蓝色）：σ 实线与 dσ/dε 点线 ----------
  // 蓝色 σ 实线：自 Mode-1 分出，先小凹再上升
  line(((218, 366), (224, 374), (232, 381), (242, 383), (252, 379), (266, 372),
        (285, 364), (310, 353), (340, 342), (375, 332), (410, 323), (445, 315),
        (480, 309), (505, 306), (540, 307), (575, 313), (610, 314)),
       stroke: c-blue + 1.5pt)
  // 蓝色 dσ/dε 点线：先升后降
  dotted(((248, 360), (256, 325), (268, 290), (284, 265), (304, 251), (328, 246),
          (356, 248), (386, 258), (416, 273), (442, 290), (462, 306), (480, 314)),
         c-blue)
  // 蓝色圆点
  circ(505, 306, 5.5, fill: c-blue, stroke: none)

  // ---------- Mode-3（红色）：σ 实线与 dσ/dε 点线 ----------
  line(((412, 321), (420, 328), (430, 330), (440, 325), (453, 312), (470, 293),
        (492, 272), (516, 252), (543, 232), (572, 216), (602, 206), (625, 201),
        (648, 199)),
       stroke: c-red + 1.5pt)
  dotted(((430, 328), (440, 308), (452, 282), (466, 254), (482, 230), (500, 206),
          (520, 184), (542, 165), (566, 150), (592, 138), (618, 131), (646, 130)),
         c-red)

  // ---------- 再硬化说明与向上箭头 ----------
  txt(330, 80, [应变硬化], size: 10.5pt, fill: c-red, anchor: "west")
  txt(330, 100, [再生], size: 10.5pt, fill: c-red, anchor: "west")
  big-arrow((452, 207), (472, 150), c-red)
  txt(115, 188, [应变硬化], size: 10.5pt, fill: c-blue, anchor: "west")
  txt(115, 208, [再生], size: 10.5pt, fill: c-blue, anchor: "west")
  big-arrow((266, 342), (286, 294), c-blue, w: 1.2pt, head: 10, wing: 4.2)

  // ---------- Mode-2 / Mode-3 激活标注 ----------
  txt(112, 382, [变形], size: 10pt, anchor: "west")
  txt(112, 400, [模式 1], size: 10pt, anchor: "west")
  big-arrow((288, 428), (235, 398), c-blue, w: 1.2pt, head: 10, wing: 4.2)
  txt(375, 442, [变形模式 2 的激活], size: 10pt, fill: c-blue)
  big-arrow((430, 364), (425, 336), c-red, w: 1.2pt, head: 10, wing: 4.2)
  txt(466, 360, [变形模式 3], size: 9.5pt, fill: c-red, anchor: "west")
  txt(466, 378, [的激活], size: 9.5pt, fill: c-red, anchor: "west")

  // ---------- 放大虚线引线与底部插图框 ----------
  draw.line(P(229, 342), P(172, 548), stroke: dash-gray)
  draw.line(P(438, 332), P(500, 548), stroke: dash-gray)
  // 圆角虚线框
  draw.rect(P(160, 548), P(510, 694), radius: 12pt, fill: white, stroke: dash-gray)

  // ---------- 插图：UFG 晶粒与晶界处新变形模式形核 ----------
  // 两个共边六边形晶粒（蜂窝状），边角带放射短枝
  let hex-pts(cx, cy, r) = {
    let pts = ()
    for k in range(0, 6) {
      let a = 60deg * k + 30deg
      pts.push((cx + r * calc.cos(a), cy + r * calc.sin(a)))
    }
    pts
  }
  let h1 = hex-pts(214, 610, 38)
  let h2 = hex-pts(278, 610, 38)
  ln(h1, close: true, fill: none, stroke: black + 1.6pt)
  ln(h2, close: true, fill: none, stroke: black + 1.6pt)
  // 晶界向外延伸的短枝
  for (a, b) in (
    ((195, 581), (180, 566)), ((233, 581), (219, 563)),
    ((195, 639), (180, 654)), ((233, 639), (218, 657)),
    ((297, 581), (313, 564)), ((297, 639), (313, 656)),
    ((214, 648), (214, 660)), ((278, 648), (278, 660)),
  ) {
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: black + 1.3pt)
  }
  // 晶界交汇处的蓝点（新变形模式核）与红箭头
  circ(245, 610, 5.5, fill: c-blue, stroke: none)
  big-arrow((227, 632), (241, 617), c-blue, w: 1.4pt, head: 10, wing: 4.2)
  big-arrow((269, 640), (250, 618), c-red, w: 1.4pt, head: 10, wing: 4.2)
  txt(322, 612, [新变形模式], size: 9pt, anchor: "west")
  txt(322, 631, [的形核], size: 9pt, anchor: "west")
  txt(322, 650, [（孪晶、马氏体等）], size: 9pt, anchor: "west")
  txt(214, 674, [UFG], size: 9.5pt)
})
