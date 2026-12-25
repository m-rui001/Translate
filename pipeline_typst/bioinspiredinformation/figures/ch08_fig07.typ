// =====================================================================
//  图 ch08_fig07 —— 二维忆阻/电容网络拓扑（绿色虚线块 C_1…C_{4n-1} 与
//  橙色虚线块 C_{2n}、C_{n+1}、C_{3n+1}、C_{2[m-1]n+1}），端口 a、u、
//  接地与各节点势 φ/流 j 标注
//  原图：figures/ch08_fig07.png（685×657），坐标按原图像素量取。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gray, lgray, teal

#let W = 685
#let kit = kit(685, 657, wcm: 14.0)
#let (P, rect, circle, ellipse, ln, arr, pl, curve, bez, txt, u) = (kit.P, kit.rect, kit.circle, kit.ellipse, kit.ln, kit.arr, kit.pl, kit.curve, kit.bez, kit.txt, kit.u)
#set page(width: 14.0cm, height: 657 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10.5pt, lang: "zh", region: "cn")

#let gblock = rgb("#2fa84f")
#let gblock-d = rgb("#1f8a3a")
#let oblock = rgb("#f08a24")
#let oblock-d = rgb("#d06a10")
#let grayline = rgb("#c9c9c9")

// 绿色/橙色虚线块
#let blk(x0, y0, x1, y1, fillc, edgec, label, sz: 15pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: fillc, stroke: st(edgec, 2.0pt, dash: "dashed"))
  txt((x0 + x1) / 2, (y0 + y1) / 2 + 2, label, size: sz, style: "italic", fill: ink)
}

#context canvas({
  draw.rect(P(0, 0), P(W, 657), fill: white, stroke: none)

  // ================= 外围灰色粗框 =================
  draw.line(P(22, 12), P(652, 12), P(652, 622), P(22, 622), close: true, stroke: st(grayline, 14pt))
  // 右下缺口与接地
  draw.rect(P(646, 570), P(662, 626), fill: white, stroke: none)
  draw.line(P(22, 622), P(22, 640), stroke: st(ink, 1.4pt))
  ln((8, 640), (36, 640), stroke: st(ink, 1.4pt))
  ln((14, 646), (30, 646), stroke: st(ink, 1.4pt))
  ln((19, 652), (25, 652), stroke: st(ink, 1.4pt))

  // ================= 连线（先画底层导线） =================
  let wire = st(ink, 1.4pt)
  // 顶部水平线
  draw.line(P(85, 68), P(158, 68), stroke: wire)
  draw.line(P(252, 68), P(398, 68), stroke: wire)
  draw.line(P(490, 68), P(552, 68), stroke: wire)
  // 顶部右侧虚线与端子
  draw.line(P(552, 68), P(590, 68), stroke: st(ink, 1.2pt, dash: "dotted"))
  draw.line(P(612, 68), P(656, 68), stroke: wire)
  draw.line(P(612, 36), P(612, 100), stroke: wire)
  // 左上竖线
  draw.line(P(85, 46), P(85, 132), stroke: wire)
  // 顶部→C_{n+1}
  draw.line(P(325, 68), P(325, 132), stroke: wire)
  // 左列 Cn-C3n 竖线
  draw.line(P(85, 232), P(85, 372), stroke: wire)
  // 中间竖线
  draw.line(P(325, 232), P(325, 372), stroke: wire)
  draw.line(P(205, 344), P(205, 520), stroke: wire)
  draw.line(P(205, 344), P(205, 520), stroke: wire)
  // 中横线
  draw.line(P(85, 290), P(158, 290), stroke: wire)
  draw.line(P(252, 290), P(398, 290), stroke: wire)
  draw.line(P(490, 290), P(560, 290), stroke: wire)
  // 右列竖线
  draw.line(P(600, 232), P(600, 372), stroke: wire)
  draw.line(P(600, 452), P(600, 580), stroke: wire)
  // 底部水平线
  draw.line(P(252, 560), P(398, 560), stroke: wire)
  draw.line(P(490, 560), P(540, 560), stroke: wire)
  draw.line(P(560, 560), P(600, 560), stroke: wire)
  draw.line(P(600, 560), P(600, 580), stroke: wire)
  // 能力源/电流流出标注
  draw.line(P(205, 452), P(205, 520), stroke: wire)
  draw.line(P(398, 452), P(398, 500), stroke: wire)

  // ================= 绿色与橙色块 =================
  // 已看到的部分块放在导线之上
  // 注意：重新按层绘制块以覆盖导线
  blk(42, 132, 120, 232, gblock, gblock-d, [$C_n$])
  blk(562, 132, 640, 232, gblock, gblock-d, [$C_(2n-1)$])
  blk(42, 372, 120, 452, gblock, gblock-d, [$C_(3n)$])
  blk(562, 372, 640, 452, gblock, gblock-d, [$C_(4n-1)$])
  blk(158, 44, 252, 122, gblock, gblock-d, [$C_1$])
  blk(398, 44, 490, 122, gblock, gblock-d, [$C_2$])
  blk(398, 266, 490, 344, gblock, gblock-d, [$C_(2n+1)$])
  blk(158, 520, 252, 600, gblock, gblock-d, [$C_(2[m-1]n)$])

  blk(278, 132, 372, 232, oblock, oblock-d, [$C_(n+1)$])
  blk(158, 266, 252, 344, oblock, oblock-d, [$C_(2n)$])
  blk(278, 372, 372, 452, oblock, oblock-d, [$C_(3n+1)$])
  blk(398, 520, 490, 600, oblock, oblock-d, [$C_(2[m-1]n+1)$])

  // ================= 端口与箭头 =================
  // 端口 a（右上）
  arr((612, 32), (612, 64), t: 1.4pt, scale: 0.35)
  txt(632, 34, [$a$], size: 13pt, style: "italic")
  // 端口 u（左侧竖箭头）
  arr((14, 100), (14, 522), col: ink, t: 1.4pt, scale: 0.35, both: false)
  txt(2, 304, [$u$], size: 14pt, style: "italic")
  // 节点黑点
  for (x, y) in ((85, 290), (325, 290), (600, 290), (205, 560), (325, 560), (560, 560), (612, 560), (600, 560)) {
    circle(x, y, 3, fill: ink)
  }
  circle(85, 46, 3, fill: ink)
  circle(325, 46, 3, fill: ink)
  circle(600, 46, 3, fill: ink)
  circle(600, 100, 3, fill: ink)
  circle(85, 510, 3, fill: ink)
  circle(600, 510, 3, fill: ink)

  // 电流箭头
  arr((102, 68), (146, 68), t: 1.0pt, scale: 0.28)
  arr((300, 68), (384, 68), t: 1.0pt, scale: 0.28)
  arr((85, 100), (85, 122), t: 1.0pt, scale: 0.28)
  arr((325, 92), (325, 122), t: 1.0pt, scale: 0.28)
  arr((102, 290), (146, 290), t: 1.0pt, scale: 0.28)
  arr((262, 290), (386, 290), t: 1.0pt, scale: 0.28)
  arr((85, 306), (85, 360), t: 1.0pt, scale: 0.28)
  arr((325, 306), (325, 360), t: 1.0pt, scale: 0.28)
  arr((600, 306), (600, 360), t: 1.0pt, scale: 0.28)
  arr((612, 82), (612, 112), t: 1.0pt, scale: 0.28)
  arr((600, 462), (600, 506), t: 1.0pt, scale: 0.28)
  arr((205, 462), (205, 510), t: 1.0pt, scale: 0.28)
  arr((262, 560), (300, 560), t: 1.0pt, scale: 0.28)
  arr((398, 470), (398, 510), t: 1.0pt, scale: 0.28)

  // ================= 文字标注 =================
  txt(68, 46, [$φ_1$], size: 10.5pt, style: "italic")
  txt(132, 58, [$j_1$], size: 10.5pt, style: "italic")
  txt(90, 104, [$j_n$], size: 10.5pt, style: "italic")
  txt(302, 92, [$φ_2$], size: 10.5pt, style: "italic")
  txt(362, 58, [$j_2$], size: 10.5pt, style: "italic")
  txt(332, 104, [$j_(n+1)$], size: 10.5pt, style: "italic")
  txt(618, 52, [$φ_n$], size: 10.5pt, style: "italic")
  txt(548, 96, [$φ_u$], size: 10.5pt, style: "italic")
  txt(622, 100, [$j_(2n-1)$], size: 10.5pt, style: "italic")

  txt(58, 278, [$φ_(n+1)$], size: 10.5pt, style: "italic")
  txt(138, 282, [$j_(2n)$], size: 10.5pt, style: "italic")
  txt(100, 322, [$j_(3n)$], size: 10.5pt, style: "italic")
  txt(288, 278, [$φ_(n+2)$], size: 10.5pt, style: "italic")
  txt(346, 282, [$j_(2n+1)$], size: 10.5pt, style: "italic")
  txt(338, 332, [$j_(3n+1)$], size: 10.5pt, style: "italic")
  txt(636, 280, [$φ_(2n)$], size: 10.5pt, style: "italic")
  txt(636, 340, [$j_(4n-1)$], size: 10.5pt, style: "italic")

  txt(92, 512, [$j_(2[m-1]n)$], size: 10.5pt, style: "italic")
  txt(64, 546, [$φ_([m-1]n+1)$], size: 10.5pt, style: "italic")
  txt(344, 512, [$j_(2[m-1]n+1)$], size: 10.5pt, style: "italic")
  txt(294, 550, [$φ_([m-1]n+2)$], size: 10.5pt, style: "italic")
  txt(620, 540, [$φ_("mn")$], size: 10.5pt, style: "italic")
  txt(548, 550, [$φ_v$], size: 10.5pt, style: "italic")
  txt(612, 596, [$i$], size: 10.5pt, style: "italic")
  txt(612, 60, [$i$], size: 10.5pt, style: "italic")
})
