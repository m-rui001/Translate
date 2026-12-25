// =====================================================================
//  图 ch14_fig08 —— 两个相同的张弛振荡器通过耦合元件（Coupling Element）
//  相互连接的电路：上下两组振荡器各含电源、晶体管、电阻与电容，
//  右侧蓝色框内为两个串联耦合电容。
//  原图：figures/ch14_fig08.png（685×1097）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 1097, wcm: 10.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 10.0cm, height: 1097 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let glow = rgb("#3a8ac0")

// 画一个振荡器单元（左上角 (ox, oy)），返回右侧耦合输出点 y 坐标
#let unit(ox, oy, tag) = {
  // 电源圆
  circle(ox + 46, oy + 70, 20, fill: white, stroke: st(ink, 1.2pt))
  txt(ox + 46, oy + 62, [+], size: 9pt)
  txt(ox + 46, oy + 80, [−], size: 9pt)
  txt(ox + 12, oy + 66, [V], size: 10pt, style: "italic")
  // 上轨
  draw.line(P(ox + 46, oy + 50), P(ox + 46, oy + 10), P(ox + 220, oy + 10), stroke: st(ink, 1.2pt))
  // 下轨
  draw.line(P(ox + 46, oy + 90), P(ox + 46, oy + 150), P(ox + 220, oy + 150), stroke: st(ink, 1.2pt))
  // 左支路竖线、电阻
  draw.line(P(ox + 70, oy + 10), P(ox + 70, oy + 40), stroke: st(ink, 1.2pt))
  rect(ox + 63, oy + 40, ox + 77, oy + 80, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(ox + 70, oy + 80), P(ox + 70, oy + 130), stroke: st(ink, 1.2pt))
  // 晶体管（圆）
  circle(ox + 110, oy + 95, 22, fill: white, stroke: st(ink, 1.4pt))
  txt(ox + 110, oy + 93, [Q], size: 9pt)
  draw.line(P(ox + 70, oy + 110), P(ox + 70, oy + 95), P(ox + 88, oy + 95), stroke: st(ink, 1.2pt))
  // 右支路电阻与 LED/输出
  draw.line(P(ox + 200, oy + 10), P(ox + 200, oy + 40), stroke: st(ink, 1.2pt))
  rect(ox + 193, oy + 40, ox + 207, oy + 80, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(ox + 200, oy + 80), P(200 * 0 + ox + 200, oy + 110), stroke: st(ink, 1.2pt))
  circle(ox + 200, oy + 124, 12, fill: white, stroke: st(ink, 1.2pt))
  draw.line(P(ox + 200, oy + 136), P(ox + 200, oy + 150), stroke: st(ink, 1.2pt))
  // 中间支路电容/电阻
  draw.line(P(ox + 110, oy + 10), P(ox + 110, oy + 55), stroke: st(ink, 1.2pt))
  rect(ox + 103, oy + 55, ox + 117, oy + 80, fill: white, stroke: st(ink, 1.1pt))
  draw.line(P(ox + 110, oy + 80), P(ox + 110, oy + 73), stroke: st(ink, 1.2pt))
  // 耦合输出线（右侧）
  draw.line(P(ox + 220, oy + 124), P(ox + 260, oy + 124), stroke: st(glow, 1.2pt))
  txt(ox + 100, oy + 190, tag, size: 10pt, weight: "bold")
}

#context canvas({
  draw.rect(P(0, 0), P(685, 1097), fill: white, stroke: none)

  // 上方振荡器单元 (a)
  unit(20, 30, [a])
  // 下方振荡器单元 (b)
  unit(20, 470, [b])

  // 耦合元件（蓝色半透明大框）
  rect(440, 90, 650, 940, fill: rgb("#dce8f4"), stroke: st(glow, 1.0pt))
  txt(545, 520, [耦合], size: 11pt, angle: 90deg)
  txt(565, 520, [元件], size: 11pt, angle: 90deg)

  // 上耦合电容与连线
  draw.line(P(280, 154), P(450, 154), stroke: st(ink, 1.2pt))
  draw.line(P(450, 154), P(450, 300), stroke: st(ink, 1.2pt))
  draw.line(P(436, 300), P(464, 300), stroke: st(ink, 1.8pt))
  draw.line(P(436, 312), P(464, 312), stroke: st(ink, 1.8pt))
  draw.line(P(450, 312), P(450, 470), stroke: st(ink, 1.2pt))
  draw.line(P(450, 470), P(500, 470), stroke: st(ink, 1.2pt))
  // 下耦合电容与连线
  draw.line(P(280, 594), P(450, 594), stroke: st(ink, 1.2pt))
  draw.line(P(450, 594), P(450, 740), stroke: st(ink, 1.2pt))
  draw.line(P(436, 740), P(464, 740), stroke: st(ink, 1.8pt))
  draw.line(P(436, 752), P(464, 752), stroke: st(ink, 1.8pt))
  draw.line(P(450, 752), P(450, 910), stroke: st(ink, 1.2pt))
  draw.line(P(450, 910), P(500, 910), stroke: st(ink, 1.2pt))
  // 两电容之间的耦合连线
  draw.line(P(450, 470), P(560, 470), P(560, 594), P(450, 594), stroke: st(ink, 1.1pt))

  // 下方标注
  txt(342, 1050, [C], size: 9pt)
  txt(340, 840, [(b)], size: 10pt)
})