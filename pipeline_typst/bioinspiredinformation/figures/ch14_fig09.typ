// =====================================================================
//  图 ch14_fig09 —— 双振荡器耦合实验电路（2N7000 MOSFET + PC817A 光耦）
//  左侧上下两个相同 MOS 振荡器（V1/V2 为 Stim 1/2），经耦合元件与
//  PC817A 光耦相互注入；右侧为公共输出/供电网络 V3/V4/V5。
//  原图：figures/ch14_fig09.png（685×350）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 350, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 350 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let glow = rgb("#d0e8f8")
#let restag(x, y, lab) = {
  rect(x - 6, y, x + 6, y + 22, fill: white, stroke: st(ink, 1.0pt))
  txt(x - 14, y + 11, lab, size: 6pt, anchor: "east")
}
#let captag(x, y, lab) = {
  draw.line(P(x - 10, y), P(x + 10, y), stroke: st(ink, 1.4pt))
  draw.line(P(x - 10, y + 5), P(x + 10, y + 5), stroke: st(ink, 1.4pt))
  txt(x - 18, y + 3, lab, size: 6pt, anchor: "east")
}

// 画一个振荡器子电路（上下对称复用）
#let osc(ox, oy, vname, stim, rlabels) = {
  // 电源 V
  circle(ox + 34, oy + 56, 12, fill: white, stroke: st(ink, 1.1pt))
  txt(ox + 8, oy + 52, [vname], size: 6pt)
  // 供电轨
  draw.line(P(ox + 34, oy + 68), P(ox + 34, oy + 84), P(ox + 150, oy + 84), stroke: st(ink, 1.0pt))
  draw.line(P(ox + 34, oy + 44), P(ox + 34, oy + 10), P(ox + 150, oy + 10), stroke: st(ink, 1.0pt))
  // Stim 输入端
  txt(ox - 4, oy + 40, [stim], size: 6pt)
  draw.line(P(ox + 20, oy + 48), P(ox + 60, oy + 48), stroke: st(ink, 1.0pt))
  restag(ox + 60, oy + 37, rlabels.at(0))
  // 晶体管 M
  circle(ox + 92, oy + 52, 14, fill: white, stroke: st(ink, 1.2pt))
  txt(ox + 92, oy + 50, [M], size: 6.5pt)
  draw.line(P(ox + 70, oy + 48), P(ox + 78, oy + 48), stroke: st(ink, 1.0pt))
  // 电容 C1
  captag(ox + 92, oy + 78, rlabels.at(1))
  draw.line(P(ox + 92, oy + 66), P(ox + 92, oy + 76), stroke: st(ink, 1.0pt))
  // 上排电阻
  restag(ox + 116, oy + 10, rlabels.at(2))
  restag(ox + 140, oy + 10, rlabels.at(3))
  // 右支路电阻
  restag(ox + 150, oy + 44, rlabels.at(4))
  draw.line(P(ox + 150, oy + 66), P(ox + 150, oy + 84), stroke: st(ink, 1.0pt))
  draw.line(P(ox + 92, oy + 66), P(ox + 120, oy + 66), P(ox + 120, oy + 56), stroke: st(ink, 1.0pt))
}

#context canvas({
  draw.rect(P(0, 0), P(685, 350), fill: white, stroke: none)

  // ============ 上方振荡器（Stim 1 / V1） ============
  osc(12, 40, [V1], [刺激 1], ([R1], [C1], [R2], [R3], [R5]))
  // 耦合元件（蓝色框）
  rect(196, 78, 236, 152, fill: glow, stroke: st(bluec, 0.8pt))
  txt(216, 88, [耦合], size: 6pt, fill: bluec)
  txt(216, 98, [元件], size: 6pt, fill: bluec)
  // 耦合连接
  draw.line(P(162, 92), P(196, 92), stroke: st(ink, 1pt))
  draw.line(P(236, 92), P(300, 92), stroke: st(ink, 1pt))
  restag(300, 80, [R11])
  draw.line(P(300, 102), P(300, 124), P(360, 124), stroke: st(ink, 1pt))

  // ============ 下方振荡器（Stim 2 / V2） ============
  osc(12, 210, [V2], [刺激 2], ([R6], [C2], [R7], [R8], [R10]))
  // 与耦合元件的连接
  draw.line(P(162, 250), P(196, 250), stroke: st(ink, 1pt))
  draw.line(P(236, 250), P(300, 250), stroke: st(ink, 1pt))

  // ============ 上方公共电源 V3 ============
  circle(360, 40, 11, fill: white, stroke: st(ink, 1.1pt))
  txt(352, 34, [V3], size: 6pt)
  draw.line(P(360, 51), P(360, 70), P(560, 70), stroke: st(ink, 1pt))

  // ============ 光耦 PC817A（上、下） ============
  rect(380, 96, 430, 134, fill: rgb("#f0e0e0"), stroke: st(ink, 1pt))
  txt(405, 112, [PC817A], size: 5.8pt)
  txt(405, 122, [K], size: 6pt)
  rect(510, 96, 560, 134, fill: rgb("#f0e0e0"), stroke: st(ink, 1pt))
  txt(535, 112, [PC817A], size: 5.8pt)
  txt(535, 122, [K], size: 6pt)
  // 光耦间连线
  draw.line(P(430, 116), P(456, 116), stroke: st(ink, 1pt))
  restag(456, 90, [R12])
  draw.line(P(476, 116), P(510, 116), stroke: st(ink, 1pt))
  // 下方光耦
  draw.line(P(380, 260), P(430, 260), stroke: st(ink, 1pt))
  rect(380, 244, 430, 282, fill: rgb("#f0e0e0"), stroke: st(ink, 1pt))
  txt(405, 260, [PC817A], size: 5.8pt)
  restag(456, 240, [R13])
  draw.line(P(430, 260), P(510, 260), stroke: st(ink, 1pt))
  rect(510, 244, 560, 282, fill: rgb("#f0e0e0"), stroke: st(ink, 1pt))
  txt(535, 260, [PC817A], size: 5.8pt)

  // ============ 右侧网络 ============
  // 上方 R14 与 V4
  restag(560, 106, [R14])
  circle(610, 118, 11, fill: white, stroke: st(ink, 1.1pt))
  txt(602, 112, [V4], size: 6pt)
  draw.line(P(560, 118), P(600, 118), stroke: st(ink, 1pt))
  // 中间节点与 R17、电容 C5、V5
  draw.line(P(560, 118), P(650, 118), P(650, 230), stroke: st(ink, 1pt))
  restag(650, 200, [R17])
  draw.line(P(560, 130), P(560, 160), stroke: st(ink, 1pt))
  captag(580, 160, [C5])
  draw.line(P(560, 165), P(560, 180), stroke: st(ink, 1pt))
  circle(610, 204, 11, fill: white, stroke: st(ink, 1.1pt))
  txt(602, 198, [V5], size: 6pt)
  draw.line(P(600, 204), P(560, 204), stroke: st(ink, 1pt))
  // 下方电容 C4/C3
  captag(590, 320, [C3])
  draw.line(P(560, 282), P(560, 318), stroke: st(ink, 1pt))
  // 公共地线（底部）
  draw.line(P(60, 336), P(650, 336), stroke: st(ink, 1pt))
  draw.line(P(360, 70), P(360, 336), stroke: st(ink, 0.7pt, dash: (2pt, 2pt)))
})