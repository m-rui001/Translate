// =====================================================================
//  图 ch17_fig08 —— 基于忆阻器的突触可塑性（LTP/LTD）与阻态切换
//  (a) 忆阻交叉阵列（pre/post 电极 + 忆阻层）及单器件结构；
//  (b) LTP 诱导前为高阻态 R_HRS，诱导后为低阻态 R_LRS；
//  (c) LTP/LTD 脉冲序列与响应示意
//  原图：figures/ch17_fig08.png（685×215）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 215, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, pl, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.pl, kit.u)
#set page(width: 14.0cm, height: 215 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

#let bluec = rgb("#2f6fb0")
#let redc = rgb("#c04040")
#let bluef = rgb("#c8dff0")
#let orangef = rgb("#f0c8a0")

#context canvas({
  draw.rect(P(0, 0), P(685, 215), fill: white, stroke: none)

  // ================= (a) 器件/阵列示意 =================
  txt(4, 14, [(a)], size: 9pt)
  // 交叉阵列：水平 pre 线和竖直 post 线，交叉点为忆阻单元
  for i in range(4) {
    draw.line(P(16 + i * 26, 28), P(16 + i * 26, 118), stroke: st(rgb("#555555"), 1.2pt))
  }
  for j in range(3) {
    draw.line(P(8, 46 + j * 24), P(110, 46 + j * 24), stroke: st(rgb("#555555"), 1.2pt))
  }
  for i in range(4) {
    for j in range(3) {
      rect(16 + i * 26 - 5, 46 + j * 24 - 5, 16 + i * 26 + 5, 46 + j * 24 + 5, fill: orangef, stroke: st(ink, 0.6pt))
    }
  }
  txt(10, 132, [前], size: 6.5pt)
  txt(94, 132, [后], size: 6.5pt)
  txt(62, 152, [突触阵列], size: 6.5pt)

  // 单个器件结构（中央）
  rect(140, 34, 220, 60, fill: bluef, stroke: st(bluec, 1pt))
  rect(140, 60, 220, 92, fill: rgb("#b0c8e0"), stroke: st(rgb("#3a6a9a"), 1pt))
  rect(140, 92, 220, 120, fill: bluef, stroke: st(bluec, 1pt))
  txt(180, 48, [电极], size: 6.5pt)
  txt(180, 80, [忆阻], size: 6.5pt)
  txt(180, 90, [层], size: 6.5pt)
  txt(180, 110, [电极], size: 6.5pt)
  txt(140, 138, [前], size: 6pt)
  txt(204, 138, [后], size: 6pt)

  // ================= (b) 阻态 R_HRS / R_LRS =================
  txt(250, 14, [(b)], size: 9pt)
  // 左：LTP 诱导前，高阻态
  txt(300, 34, [LTP 诱导前], size: 7pt)
  rect(268, 50, 356, 108, fill: rgb("#e8e8e8"), stroke: st(ink, 1pt), radius: 4pt)
  rect(286, 66, 322, 92, fill: rgb("#c8c8c8"), stroke: st(rgb("#666666"), 0.8pt))
  rect(304, 66, 340, 92, fill: rgb("#b0b0b0"), stroke: st(rgb("#666666"), 0.8pt))
  txt(392, 66, [高阻态], size: 6.5pt)
  txt(392, 78, [R = R_HRS], size: 7pt, style: "italic")
  txt(392, 94, [R_HRS], size: 7pt)
  // 右：LTP 诱导后，低阻态
  txt(510, 34, [LTP 诱导后], size: 7pt)
  rect(478, 50, 566, 108, fill: rgb("#e8f0f8"), stroke: st(ink, 1pt), radius: 4pt)
  rect(496, 66, 532, 92, fill: rgb("#5a8ab8"), stroke: st(rgb("#2a4a6a"), 0.8pt))
  rect(514, 66, 550, 92, fill: rgb("#4878a8"), stroke: st(rgb("#2a4a6a"), 0.8pt))
  txt(602, 66, [低阻态], size: 6.5pt)
  txt(602, 78, [R = R_LRS], size: 7pt, style: "italic")
  txt(602, 94, [R_LRS], size: 7pt)
  // 小电阻符号与电流箭头
  for x in (284, 496) {
    arr((x - 8, 70), (x - 8, 88), col: ink, t: 0.7pt, scale: 0.3)
  }

  // ================= (c) 脉冲协议 =================
  txt(250, 140, [(c)], size: 9pt)
  // 左：LTP 诱导前（弱脉冲，幅度小）
  txt(300, 158, [LTP 前], size: 6.5pt)
  let x0 = 260
  for i in range(5) {
    let x = x0 + i * 12
    draw.line(P(x, 184), P(x, 166), stroke: st(bluec, 1.2pt))
  }
  // 箭头
  arr((330, 176), (356, 176), col: ink, t: 0.9pt, scale: 0.35)
  // 右：LTP 后（强脉冲，幅度大）
  txt(430, 158, [LTP 后], size: 6.5pt)
  for i in range(5) {
    let x = 390 + i * 12
    draw.line(P(x, 184), P(x, 152), stroke: st(redc, 1.4pt))
  }
  // 时间轴 t
  draw.line(P(258, 192), P(470, 192), stroke: st(ink, 0.8pt), mark: (end: "stealth", scale: 0.35, fill: ink))
  txt(478, 192, [t], size: 7pt, style: "italic")
  // 单器件响应曲线（极小插图）
  let px = 520
  let py = 170
  draw.line(P(px, py - 24), P(px, py + 24), stroke: st(ink, 0.7pt))
  draw.line(P(px, py + 24), P(px + 120, py + 24), stroke: st(ink, 0.7pt))
  pl(((px + 4, py + 16), (px + 20, py - 8), (px + 36, py + 4), (px + 60, py - 10), (px + 90, py - 4), (px + 112, py - 12)), stroke: st(bluec, 0.9pt))
  txt(px + 60, py + 36, [响应], size: 6pt)
})