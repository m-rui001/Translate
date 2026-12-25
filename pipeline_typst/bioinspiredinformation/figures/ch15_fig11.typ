// =====================================================================
//  图 ch15_fig11 —— 神经形态振荡器/神经元晶体管级电路
//  包含 PMOS 电流镜（P1–P5）、NMOS 网络（N1–N9）、参考电流 I_REF、
//  内部节点 V_a、V_g、支路电流 I_N、I_p、可调电容 Cc 与负载 C_L
//  原图：figures/ch15_fig11.png（685×470）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 470, wcm: 13.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 13.0cm, height: 470 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

// MOS 管符号（简化为带栅极竖线的矩形）
#let mos(x, y, name, kind: "N") = {
  rect(x - 10, y - 14, x + 10, y + 14, fill: white, stroke: st(ink, 1.0pt))
  draw.line(P(x - 10, y), P(x - 20, y), stroke: st(ink, 1.2pt)) // 栅极
  if kind == "P" { circle(x - 14, y, 2.5, fill: white, stroke: st(ink, 0.8pt)) }
  txt(x, y, name, size: 6.5pt)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 470), fill: white, stroke: none)

  // ================= 顶部电源轨 =================
  draw.line(P(120, 30), P(630, 30), stroke: st(ink, 1.3pt))
  txt(378, 16, [V_DD], size: 8pt)
  // 顶部四个 PMOS（P1,P3,P2,P4）
  mos(150, 58, [P1], kind: "P")
  mos(260, 58, [P3], kind: "P")
  mos(340, 58, [P2], kind: "P")
  mos(420, 58, [P4], kind: "P")
  for x in (150, 260, 340, 420) {
    draw.line(P(x, 30), P(x, 44), stroke: st(ink, 1pt))
  }
  // 上方互连线
  draw.line(P(150, 72), P(150, 100), stroke: st(ink, 1pt))
  draw.line(P(260, 72), P(260, 100), stroke: st(ink, 1pt))
  draw.line(P(340, 72), P(340, 100), stroke: st(ink, 1pt))
  draw.line(P(420, 72), P(420, 100), stroke: st(ink, 1pt))

  // ================= 左侧 I_REF 支路 =================
  circle(80, 170, 14, fill: white, stroke: st(ink, 1.2pt))
  draw.line(P(80, 170), P(80, 150), stroke: st(ink, 1pt), mark: (start: "stealth", scale: 0.4, fill: ink))
  txt(54, 174, [I_REF], size: 8pt)
  draw.line(P(80, 184), P(80, 220), P(150, 220), stroke: st(ink, 1pt))
  // 左下 NMOS N3,N4
  mos(140, 246, [N3])
  mos(200, 246, [N4])
  draw.line(P(140, 220), P(140, 232), stroke: st(ink, 1pt))
  draw.line(P(200, 220), P(200, 232), stroke: st(ink, 1pt))
  draw.line(P(140, 260), P(140, 290), P(200, 290), stroke: st(ink, 1pt))
  draw.line(P(200, 260), P(200, 290), stroke: st(ink, 1pt))

  // ================= 中间偏置/镜像节点 =================
  draw.line(P(150, 100), P(150, 130), P(250, 130), stroke: st(ink, 1pt))
  draw.line(P(250, 130), P(250, 110), stroke: st(ink, 1pt))
  // B 节点（栅极偏置）
  mos(260, 150, [P5], kind: "P")
  draw.line(P(260, 100), P(260, 136), stroke: st(ink, 1pt))
  draw.line(P(260, 164), P(260, 190), stroke: st(ink, 1pt))
  // V_a 节点
  txt(300, 176, [V_a], size: 8pt, style: "italic")
  draw.line(P(260, 176), P(340, 176), stroke: st(ink, 1pt))
  // N1,N2
  mos(290, 250, [N1])
  mos(350, 250, [N2])
  draw.line(P(290, 190), P(290, 236), stroke: st(ink, 1pt))
  draw.line(P(350, 190), P(350, 236), stroke: st(ink, 1pt))
  draw.line(P(290, 264), P(290, 292), P(350, 292), stroke: st(ink, 1pt))
  draw.line(P(350, 264), P(350, 292), stroke: st(ink, 1pt))
  // 中间 NMOS N5
  mos(210, 350, [N5])
  draw.line(P(210, 310), P(210, 336), stroke: st(ink, 1pt))

  // ================= 可调电容 Cc =================
  draw.line(P(330, 250), P(330, 300), stroke: st(ink, 1pt))
  draw.line(P(310, 304), P(350, 304), stroke: st(ink, 1.5pt))
  draw.line(P(310, 312), P(350, 312), stroke: st(ink, 1.5pt))
  draw.line(P(350, 308), P(380, 296), stroke: st(ink, 0.9pt), mark: (end: "stealth", scale: 0.35, fill: ink))
  txt(360, 322, [Cc], size: 8pt)
  draw.line(P(330, 312), P(330, 360), stroke: st(ink, 1pt))

  // ================= 右侧输出支路 =================
  // I_N 电流源与 V_g、CP
  circle(470, 130, 12, fill: white, stroke: st(ink, 1.1pt))
  txt(490, 126, [I_N], size: 8pt)
  draw.line(P(470, 118), P(470, 100), stroke: st(ink, 1pt))
  draw.line(P(470, 142), P(470, 180), stroke: st(ink, 1pt))
  txt(430, 176, [V_g], size: 8pt, style: "italic")
  // I_p 支路
  circle(420, 220, 12, fill: white, stroke: st(ink, 1.1pt))
  txt(438, 214, [I_p], size: 8pt)
  draw.line(P(420, 208), P(420, 100), stroke: st(ink, 1pt))
  draw.line(P(420, 232), P(420, 250), P(470, 250), stroke: st(ink, 1pt))
  // 右侧 N6-N9 叠层
  mos(520, 250, [N6])
  mos(520, 300, [N7])
  mos(520, 350, [N8])
  mos(520, 400, [N9])
  for y in (236, 264, 286, 314, 336, 364) {
    draw.line(P(520, y), P(520, y + (if y == 236 { 0 } else { 0 })), stroke: st(ink, 1pt))
  }
  draw.line(P(470, 250), P(520, 250), stroke: st(ink, 1pt))
  draw.line(P(470, 130), P(470, 220), stroke: st(ink, 1pt))
  draw.line(P(520, 264), P(520, 286), stroke: st(ink, 1pt))
  draw.line(P(520, 314), P(520, 336), stroke: st(ink, 1pt))
  draw.line(P(520, 364), P(520, 386), stroke: st(ink, 1pt))
  draw.line(P(520, 414), P(520, 436), P(380, 436), stroke: st(ink, 1pt))
  // 负载电容 C_L
  draw.line(P(560, 330), P(590, 330), stroke: st(ink, 1pt))
  draw.line(P(590, 310), P(590, 350), stroke: st(ink, 1.4pt))
  draw.line(P(595, 310), P(595, 350), stroke: st(ink, 1.4pt))
  draw.line(P(595, 330), P(630, 330), stroke: st(ink, 1pt))
  txt(612, 350, [C_L], size: 8pt)

  // ================= 底部地线 =================
  draw.line(P(80, 436), P(630, 436), stroke: st(ink, 1.2pt))
  draw.line(P(250, 436), P(250, 452), stroke: st(ink, 1pt))
  draw.line(P(242, 452), P(258, 452), stroke: st(ink, 1.2pt))
  draw.line(P(246, 458), P(254, 458), stroke: st(ink, 1.2pt))
})