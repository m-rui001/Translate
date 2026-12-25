// =====================================================================
//  图 ch13_fig07 —— 阈值开关/张弛振荡电路
//  (a) 由晶体管 M1、M2、电阻 R_D/R_L/R、电容 C、可调电阻 Knob 与
//      信号输出构成的锁存/开关电路；
//  (b) 基于比较器（Multivibrator）的张弛振荡器，含 V_ext、R_ext、C_ext
//  原图：figures/ch13_fig07.png（685×1201）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 1201, wcm: 11.0)
#let (P, rect, circle, txt, ln, arr, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.u)
#set page(width: 11.0cm, height: 1201 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

// 电阻（锯齿线）
#let res(x, y, horiz: true, len: 42, label: none) = {
  let pts = ()
  if horiz {
    for i in range(7) {
      pts.push((x + i * len / 6, y + (if calc.rem(i, 2) == 0 { -7 } else { 7 })))
    }
  } else {
    for i in range(7) {
      pts.push((x + (if calc.rem(i, 2) == 0 { -7 } else { 7 }), y + i * len / 6))
    }
  }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.2pt))
  if label != none { txt(if horiz { x + len / 2 } else { x - 22 }, if horiz { y - 18 } else { y + len / 2 }, label, size: 10pt) }
}
// 电容（两条平行线）
#let cap(x, y, horiz: false) = {
  if horiz {
    draw.line(P(x - 4, y - 14), P(x - 4, y + 14), stroke: st(ink, 1.8pt))
    draw.line(P(x + 4, y - 14), P(x + 4, y + 14), stroke: st(ink, 1.8pt))
  } else {
    draw.line(P(x - 16, y - 4), P(x + 16, y - 4), stroke: st(ink, 1.8pt))
    draw.line(P(x - 16, y + 4), P(x + 16, y + 4), stroke: st(ink, 1.8pt))
  }
}

#context canvas({
  draw.rect(P(0, 0), P(685, 1201), fill: white, stroke: none)

  // ================= (a) =================
  txt(8, 22, [a], size: 13pt)
  // 顶部 V_DD 电源线
  draw.line(P(80, 60), P(560, 60), stroke: st(ink, 1.4pt))
  txt(80, 34, [V_DD], size: 11pt)
  draw.line(P(205, 60), P(205, 108), stroke: st(ink, 1.2pt))
  draw.line(P(380, 60), P(380, 108), stroke: st(ink, 1.2pt))
  // 竖向电阻
  res(205, 118, horiz: false)
  res(380, 118, horiz: false)
  txt(182, 140, [R_D], size: 10pt)
  // Knob 可调电阻与节点
  txt(170, 205, [旋钮], size: 10pt)
  draw.line(P(205, 166), P(205, 260), stroke: st(ink, 1.2pt))
  // 晶体管 M1、M2（方框符号）
  rect(310, 240, 350, 290, fill: white, stroke: st(ink, 1.2pt))
  txt(330, 250, [M₁], size: 9pt)
  rect(420, 240, 460, 290, fill: white, stroke: st(ink, 1.2pt))
  txt(440, 250, [M₂], size: 9pt)
  txt(378, 230, [K_out], size: 9pt)
  txt(380, 204, [R_L], size: 10pt)
  res(380, 210, horiz: true, len: 42)
  // 栅极连线
  draw.line(P(205, 260), P(310, 260), stroke: st(ink, 1.1pt))
  draw.line(P(350, 260), P(420, 260), stroke: st(ink, 1.1pt))
  draw.line(P(460, 260), P(520, 260), stroke: st(ink, 1.1pt))
  // 漏极电流标注
  txt(352, 196, [I_D1], size: 10pt)
  txt(500, 196, [I_D2], size: 10pt)
  // 电阻 R（横向，反馈）
  res(540, 330, horiz: true, len: 42)
  txt(560, 356, [R], size: 10pt)
  draw.line(P(520, 260), P(520, 330), stroke: st(ink, 1.1pt))
  // 电容 C
  cap(150, 330, horiz: true)
  txt(120, 332, [C], size: 10pt)
  draw.line(P(205, 260), P(205, 330), P(162, 330), stroke: st(ink, 1.1pt))
  draw.line(P(138, 330), P(110, 330), stroke: st(ink, 1.1pt))
  // 反馈到栅极
  draw.line(P(110, 330), P(110, 420), P(330, 420), P(330, 290), stroke: st(ink, 1.0pt))
  draw.line(P(330, 290), P(330, 376), stroke: st(ink, 1.0pt))
  // 底部地线
  draw.line(P(250, 470), P(520, 470), stroke: st(ink, 1.2pt))
  draw.line(P(330, 290), P(330, 470), stroke: st(ink, 1.0pt))
  draw.line(P(440, 290), P(440, 470), stroke: st(ink, 1.0pt))
  // 信号输出
  draw.line(P(520, 440), P(600, 440), stroke: st(ink, 1.2pt))
  txt(540, 462, [信号输出], size: 10pt)
  draw.line(P(520, 440), P(520, 470), stroke: st(ink, 1.0pt))

  // ================= (b) =================
  txt(8, 540, [b], size: 13pt)
  // 供电与 V_ext 节点
  txt(60, 580, [V_ext], size: 10pt)
  draw.line(P(90, 592), P(150, 592), stroke: st(ink, 1.2pt))
  draw.line(P(150, 592), P(150, 620), stroke: st(ink, 1.2pt))
  // R_ext 竖向
  res(150, 628, horiz: false)
  txt(128, 650, [R_ext], size: 9pt)
  // 比较器方块
  rect(130, 720, 330, 840, fill: rgb("#eeeeee"), stroke: st(ink, 1.4pt))
  txt(230, 780, [多谐振荡器], size: 11pt)
  // 输入与反馈线
  draw.line(P(150, 670), P(150, 720), stroke: st(ink, 1.2pt))
  draw.line(P(150, 700), P(300, 700), P(300, 720), stroke: st(ink, 1.0pt))
  // 输出与电容反馈
  draw.line(P(330, 750), P(400, 750), stroke: st(ink, 1.2pt))
  draw.line(P(400, 750), P(400, 880), stroke: st(ink, 1.2pt))
  cap(400, 890, horiz: false)
  txt(424, 890, [C_ext], size: 10pt)
  draw.line(P(400, 900), P(400, 940), P(240, 940), P(240, 840), stroke: st(ink, 1.0pt))
  // 右侧电阻 R_ext
  res(520, 880, horiz: true, len: 46)
  txt(320, 1000, [R_ext], size: 10pt)
  draw.line(P(400, 880), P(520, 880), stroke: st(ink, 1.0pt))
  // 底部接地
  draw.line(P(250, 1000), P(570, 1000), stroke: st(ink, 1.2pt))
  draw.line(P(520, 924), P(520, 1000), stroke: st(ink, 1.0pt))
  draw.line(P(330, 1000), P(330, 840), stroke: st(ink, 1.0pt))
})