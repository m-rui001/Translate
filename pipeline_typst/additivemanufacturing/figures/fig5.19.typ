// =====================================================================
// 图 5.19 —— 拓扑优化：适用于 PBF-EB/M 技术的支架
// 原图：figures/fig5.19.jpg（677×232）
// 结构：三幅：原始支架（暗红实体块）、优化结果
//       （暗红有机支腿 + 灰色圆柱衬套，带虚线原外形轮廓）、
//       PolyNURBS 几何（银灰光滑支腿 + 灰色衬套）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 677
#let H = 232
#let kit = kit(W, H, wcm: 14.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let maroon = rgb("#7a3a3a")
#let maroon2 = rgb("#5a2828")
#let maroon3 = rgb("#9a5a5a")
#let bush = rgb("#9a9a9a")
#let bush2 = rgb("#6a6a6a")
#let bush3 = rgb("#c8c8c8")
#let silver = rgb("#b0b0b0")
#let silver2 = rgb("#e8e8e8")
#let silver3 = rgb("#7a7a7a")

// 灰色圆柱衬套（竖直）
#let vcyl(cx, y0, y1, r) = {
  draw.rect(P(cx - r, y0), P(cx + r, y1), fill: bush, stroke: 0.6pt + bush2)
  ell(cx, y0, r, r * 0.45, fill: bush2, stroke: 0.6pt + bush2)
  ell(cx, y1, r, r * 0.45, fill: bush3, stroke: 0.6pt + bush2)
  ell(cx, y1, r * 0.55, r * 0.25, fill: rgb("#e8e8e8"), stroke: 0.5pt + bush2)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：原始支架 =================
  // 暗红实体块（带斜面和圆孔）
  pl(((14, 152), (14, 100), (30, 96), (56, 22), (102, 12), (118, 44), (118, 100), (200, 124), (200, 168), (114, 194), (44, 174)), close: true, fill: maroon, stroke: 0.8pt + maroon2)
  // 顶面亮面
  pl(((30, 96), (56, 22), (102, 12), (118, 44), (60, 44)), close: true, fill: maroon3, stroke: 0.6pt + maroon2)
  // 侧面阴影
  pl(((118, 44), (118, 100), (200, 124), (200, 168), (114, 194), (60, 168), (60, 44)), close: true, fill: maroon2, stroke: 0.6pt + maroon2)
  // 安装孔
  circle(56, 84, 9, fill: maroon2, stroke: 0.5pt + rgb("#3a1818"))
  circle(150, 148, 11, fill: maroon2, stroke: 0.5pt + rgb("#3a1818"))
  circle(96, 126, 9, fill: maroon2, stroke: 0.5pt + rgb("#3a1818"))
  // 顶部衬套
  vcyl(90, 4, 42, 14)
  txt(100, 220, [原始支架], size: 12pt, fill: black)

  // ================= 中：优化结果 =================
  // 虚线原始外轮廓
  pl(((232, 156), (250, 66), (300, 40), (364, 54), (428, 100), (428, 160), (360, 186), (286, 190)), close: true, stroke: st(rgb("#a8a8a8"), 0.8pt, dash: (3pt, 2pt)))
  // 顶部衬套（灰色）
  vcyl(332, 20, 56, 24)
  // 支腿：三条暗红有机腿
  // 左腿
  pl(((262, 90), (278, 74), (294, 100), (286, 150), (270, 186), (254, 186), (264, 146)), close: true, fill: maroon, stroke: 0.7pt + maroon2)
  // 中腿
  pl(((314, 80), (340, 82), (348, 120), (336, 170), (322, 190), (302, 188), (316, 148), (316, 112)), close: true, fill: maroon3, stroke: 0.7pt + maroon2)
  // 右腿
  pl(((352, 82), (374, 96), (390, 130), (398, 180), (384, 190), (370, 146), (352, 110)), close: true, fill: maroon, stroke: 0.7pt + maroon2)
  // 孔洞（白色）
  ell(300, 118, 7, 13, fill: white, stroke: 0.5pt + maroon2)
  ell(342, 134, 8, 16, fill: white, stroke: 0.5pt + maroon2)
  // 三个小衬套（支腿末端）
  vcyl(264, 176, 196, 9)
  vcyl(312, 184, 204, 9)
  vcyl(388, 176, 196, 9)
  // 红色载荷箭头
  for (x, y) in ((264, 170), (312, 178), (388, 170)) {
    ln((x, y - 8), (x, y), stroke: st(rgb("#d83a2a"), 1.0pt))
    pl(((x - 3, y - 3), (x + 3, y - 3), (x, y + 2)), close: true, fill: rgb("#d83a2a"), stroke: none)
  }
  txt(328, 220, [优化结果], size: 12pt, fill: black)

  // ================= 右：PolyNURBS 几何 =================
  vcyl(560, 24, 60, 24)
  // 三条银灰光滑支腿（用闭合折线近似曲面体）
  // 左腿
  pl(((496, 96), (510, 76), (528, 92), (522, 146), (508, 190), (486, 190), (500, 146)), close: true, fill: silver, stroke: 0.8pt + silver3)
  pl(((506, 86), (514, 82), (520, 96), (514, 150), (502, 186), (494, 186), (506, 146)), close: true, fill: silver2, stroke: none)
  // 中腿
  pl(((548, 86), (572, 84), (580, 122), (566, 176), (552, 198), (532, 196), (548, 148), (550, 114)), close: true, fill: silver, stroke: 0.8pt + silver3)
  pl(((556, 94), (566, 92), (570, 124), (558, 172), (548, 192), (540, 192), (554, 146)), close: true, fill: silver2, stroke: none)
  // 右腿
  pl(((580, 88), (602, 98), (620, 136), (628, 184), (612, 194), (596, 148), (578, 112)), close: true, fill: silver, stroke: 0.8pt + silver3)
  pl(((590, 100), (600, 104), (612, 140), (618, 182), (610, 188), (600, 146)), close: true, fill: silver2, stroke: none)
  // 末端衬套
  vcyl(490, 178, 198, 10)
  vcyl(540, 188, 208, 10)
  vcyl(616, 178, 198, 10)
  // 红色箭头
  for (x, y) in ((490, 172), (540, 182), (616, 172)) {
    ln((x, y - 8), (x, y), stroke: st(rgb("#d83a2a"), 1.0pt))
    pl(((x - 3, y - 3), (x + 3, y - 3), (x, y + 2)), close: true, fill: rgb("#d83a2a"), stroke: none)
  }
  txt(560, 220, [PolyNURBS 几何], size: 12pt, fill: black)
})
