// =====================================================================
//  图 ch14_fig07 —— 程控单结晶体管（2N6027）张弛振荡器
//  (a) 电路：电源 V、R1/R2/R3/R4、电容 C1、2N6027（门极 G、阳极 A）、
//      输出 V_A、V_G；(b) V_A 锯齿波与 V_G 窄脉冲时序
//  原图：figures/ch14_fig07.png（685×298）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 298, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 298 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

// 电阻矩形
#let resv(x, y, h: 34, label: none) = {
  rect(x - 7, y, x + 7, y + h, fill: white, stroke: st(ink, 1.1pt))
  if label != none { txt(x - 14, y + h / 2, label, size: 8pt) }
}
#let capv(x, y, label: none) = {
  draw.line(P(x - 12, y), P(x + 12, y), stroke: st(ink, 1.6pt))
  draw.line(P(x - 12, y + 7), P(x + 12, y + 7), stroke: st(ink, 1.6pt))
  if label != none { txt(x - 22, y + 3, label, size: 8pt) }
}

#context canvas({
  draw.rect(P(0, 0), P(685, 298), fill: white, stroke: none)

  // ================= (a) 电路 =================
  txt(8, 18, [(a)], size: 11pt)
  // 主回路：V 左侧电源
  circle(60, 140, 18, fill: white, stroke: st(ink, 1.2pt))
  txt(60, 132, [+], size: 9pt)
  txt(60, 150, [−], size: 9pt)
  txt(28, 134, [V], size: 10pt, style: "italic")
  // 顶部电源轨
  draw.line(P(60, 122), P(60, 44), P(300, 44), stroke: st(ink, 1.2pt))
  draw.line(P(60, 158), P(60, 230), P(340, 230), stroke: st(ink, 1.2pt))
  // R1 竖向
  draw.line(P(120, 44), P(120, 68), stroke: st(ink, 1.2pt))
  resv(120, 68, h: 38)
  txt(104, 78, [R1], size: 8pt)
  draw.line(P(120, 106), P(120, 140), stroke: st(ink, 1.2pt))
  // C1 竖向到地
  draw.line(P(120, 140), P(120, 164), stroke: st(ink, 1.2pt))
  capv(120, 164)
  txt(92, 172, [C1], size: 8pt)
  draw.line(P(120, 171), P(120, 198), P(160, 198), stroke: st(ink, 1.2pt))
  // V_A 输出节点
  txt(70, 186, [V_A], size: 9pt)
  draw.line(P(60, 186), P(120, 186), stroke: st(ink, 1.0pt))
  // R2 顶部到晶体管集电极
  draw.line(P(240, 44), P(240, 68), stroke: st(ink, 1.2pt))
  resv(240, 68, h: 38)
  txt(254, 78, [R2], size: 8pt)
  draw.line(P(240, 106), P(240, 130), stroke: st(ink, 1.2pt))
  // 2N6027 晶体管（圆 + 引线）
  circle(200, 150, 24, fill: white, stroke: st(ink, 1.4pt))
  txt(200, 148, [2N6027], size: 8pt)
  txt(230, 136, [A], size: 8pt)
  txt(230, 164, [G], size: 8pt)
  draw.line(P(240, 130), P(222, 138), stroke: st(ink, 1.2pt))
  draw.line(P(222, 162), P(240, 162), stroke: st(ink, 1.2pt))
  // 门极 R4/R3
  draw.line(P(240, 162), P(280, 162), stroke: st(ink, 1.2pt))
  draw.line(P(280, 162), P(280, 180), stroke: st(ink, 1.2pt))
  resv(280, 180, h: 32)
  txt(264, 190, [R4], size: 8pt)
  draw.line(P(280, 212), P(280, 230), stroke: st(ink, 1.2pt))
  // 右侧 R3 从 R2 节点到地
  draw.line(P(240, 130), P(340, 130), stroke: st(ink, 1.2pt))
  draw.line(P(340, 130), P(340, 150), stroke: st(ink, 1.2pt))
  resv(340, 150, h: 38)
  txt(356, 160, [R3], size: 8pt)
  draw.line(P(340, 188), P(340, 230), stroke: st(ink, 1.2pt))
  // V_G 标注
  draw.line(P(240, 162), P(240, 196), stroke: st(ink, 1.0pt))
  txt(214, 204, [V_G], size: 9pt)
  // 接地
  draw.line(P(190, 240), P(210, 240), stroke: st(ink, 1.2pt))
  draw.line(P(196, 246), P(204, 246), stroke: st(ink, 1.2pt))
  draw.line(P(200, 230), P(200, 240), stroke: st(ink, 1.2pt))

  // ================= (b) 波形 =================
  txt(380, 18, [(b)], size: 11pt)
  // 上：V_A 锯齿
  let x0 = 430
  let x1 = 660
  draw.line(P(x0, 60), P(x0, 120), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(x0, 120), P(x1, 120), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(x0 - 14, 54, [V_A], size: 8pt)
  txt(x1, 134, [t], size: 8pt)
  // 锯齿波（3 个周期）
  let pts = ()
  for i in range(3) {
    let a = x0 + i * 70
    pts += ((a, 116), (a + 62, 68), (a + 64, 68), (a + 64, 118))
  }
  pl(pts, stroke: st(rgb("#2f6fb0"), 1.1pt))
  for i in range(3) {
    let a = x0 + i * 70
    draw.line(P(a + 62, 68), P(a + 64, 118), stroke: st(rgb("#2f6fb0"), 0.7pt))
  }

  // 下：V_G 窄脉冲
  draw.line(P(x0, 175), P(x0, 235), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  draw.line(P(x0, 235), P(x1, 235), stroke: st(ink, 1pt), mark: (end: "stealth", scale: 0.4, fill: ink))
  txt(x0 - 14, 170, [V_G], size: 8pt)
  txt(x1, 250, [t], size: 8pt)
  for i in range(3) {
    let a = x0 + i * 70 + 62
    let pts = ((a, 232), (a + 5, 180), (a + 10, 232), (a + 60, 232))
    pl(pts, stroke: st(rgb("#2f6fb0"), 1.1pt))
  }
})