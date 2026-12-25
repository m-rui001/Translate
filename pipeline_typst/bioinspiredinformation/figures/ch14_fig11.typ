// =====================================================================
//  图 ch14_fig11 —— 基于同步振荡器的危险识别决策网络
//  输入层：Osc1、Osc2（浅绿）与 Osc3、Osc4（浅蓝）接收 Visual Signals；
//  同步振荡器（终末起搏器）：Sync1 传递对比线信息、Sync2 传递危险规避信息；
//  Pattern Recognition 识别明显危险，可覆盖 Sync1，经 Output 输出至运动神经元
//  原图：figures/ch14_fig11.png（685×321）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 321, wcm: 14.0)
#let (P, rect, circle, txt, ln, arr, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.u)
#set page(width: 14.0cm, height: 321 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let boxst = st(rgb("#555555"), 0.9pt)
#let blk(x, y, w, h, body, fill: white, size: 8pt, dash: none) = {
  rect(x, y, x + w, y + h, fill: fill, stroke: if dash == none { boxst } else { st(rgb("#555555"), 0.9pt, dash: dash) })
  txt(x + w / 2, y + h / 2, body, size: size)
}

#context canvas({
  draw.rect(P(0, 0), P(685, 321), fill: white, stroke: none)

  // ---------- 左侧输入层 ----------
  txt(18, 24, [输入], size: 8pt)
  txt(18, 34, [层], size: 8pt)
  rect(8, 46, 44, 236, fill: rgb("#f0f0f0"), stroke: boxst)
  txt(26, 140, [视觉信号], size: 8pt, angle: 90deg)

  // Osc1/Osc2 浅绿组
  rect(74, 30, 140, 122, fill: rgb("#c8e8d0"), stroke: none)
  // Osc3/Osc4 浅蓝组
  rect(74, 150, 140, 242, fill: rgb("#c8d8f0"), stroke: none)
  let oscbox(x, y, name, fill) = {
    circle(x + 22, y + 18, 20, fill: fill, stroke: boxst)
    txt(x + 22, y + 18, [Osc#name], size: 8pt)
  }
  oscbox(80, 42, [1], rgb("#a8d8b8"))
  oscbox(80, 90, [2], rgb("#a8d8b8"))
  oscbox(80, 160, [3], rgb("#a8c0e8"))
  oscbox(80, 206, [4], rgb("#a8c0e8"))

  // 输入到振荡器箭头
  for y in (70, 114, 190, 236) {
    arr((44, y), (78, y), col: ink, t: 0.8pt, scale: 0.4)
  }

  // ---------- Pattern Recognition ----------
  blk(180, 154, 76, 40, [模式], fill: rgb("#f8f0d8"))
  txt(218, 186, [识别], size: 8pt)
  arr((158, 174), (180, 174), col: ink, t: 0.8pt, scale: 0.4)
  txt(218, 206, [识别], size: 7pt)
  txt(218, 216, [显著], size: 7pt)
  txt(218, 226, [危险], size: 7pt)

  // ---------- Sync 振荡器 ----------
  txt(320, 24, [同步振荡器], size: 8pt)
  txt(320, 34, [（终端起搏器）], size: 8pt)
  circle(330, 92, 28, fill: white, stroke: boxst)
  txt(330, 92, [Sync1], size: 8.5pt)
  circle(330, 174, 28, fill: white, stroke: boxst)
  txt(330, 174, [Sync2], size: 8.5pt)
  // Osc1/2 -> Sync1
  arr((142, 60), (302, 78), col: ink, t: 0.8pt, scale: 0.4)
  arr((142, 108), (302, 100), col: ink, t: 0.8pt, scale: 0.4)
  // Osc3/4 -> Pattern Recognition / Sync2
  arr((142, 190), (180, 174), col: ink, t: 0.8pt, scale: 0.4)

  // 文字：contrast line / avoidance
  txt(262, 60, [信息], size: 7pt)
  txt(262, 70, [对比度], size: 7pt)
  txt(262, 80, [线], size: 7pt)
  txt(262, 200, [信息], size: 7pt)
  txt(262, 210, [障碍物上], size: 7pt)
  txt(262, 220, [规避], size: 7pt)
  // Pattern -> Sync2
  arr((256, 182), (302, 176), col: ink, t: 0.8pt, scale: 0.4)
  arr((256, 198), (302, 182), col: ink, t: 0.8pt, scale: 0.4)

  // ---------- Output ----------
  circle(476, 142, 28, fill: rgb("#f8e8e8"), stroke: st(rgb("#c04040"), 1.2pt))
  txt(476, 142, [输出], size: 8.5pt)
  arr((358, 92), (452, 128), col: ink, t: 0.8pt, scale: 0.4)
  arr((358, 174), (452, 154), col: ink, t: 0.8pt, scale: 0.4)
  // pattern 绕过 sync1 直接覆盖输出
  arr((256, 166), (452, 138), col: rgb("#c04040"), t: 0.9pt, scale: 0.4)
  txt(390, 108, [覆写], size: 7pt, fill: rgb("#c04040"))
  txt(390, 118, [Sync1 在], size: 7pt, fill: rgb("#c04040"))
  txt(390, 128, [危险], size: 7pt, fill: rgb("#c04040"))

  // 输出到运动神经元
  arr((504, 142), (560, 142), col: ink, t: 1.0pt, scale: 0.45)
  txt(566, 138, [至运动神经元的信号], size: 8pt, anchor: "west")
})