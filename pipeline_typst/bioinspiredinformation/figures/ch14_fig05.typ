// =====================================================================
//  图 ch14_fig05 —— 开关式/同步振荡器网络模型
//  刺激 Stim 1 激活 "ON" Oscillator，Stim 2 激活 "OFF" Oscillator；
//  两者相互抑制并共同驱动 "Sync" Oscillator（同步指令输出）
//  原图：figures/ch14_fig05.png（685×477）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let kit = kit(685, 477, wcm: 13.0)
#let (P, rect, circle, txt, ln, arr, u) = (kit.P, kit.rect, kit.circle, kit.txt, kit.ln, kit.arr, kit.u)
#set page(width: 13.0cm, height: 477 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 13pt, lang: "zh", region: "cn")

#context canvas({
  draw.rect(P(0, 0), P(685, 477), fill: white, stroke: none)

  // 三个圆形振荡器节点
  let on = (220, 130)
  let off = (220, 330)
  let sync = (470, 220)
  // 输入刺激文字
  txt(42, 120, [刺激 1], size: 14pt)
  arr((120, 130), (168, 130), col: ink, t: 1.2pt, scale: 0.5)
  txt(42, 320, [刺激 2], size: 14pt)
  arr((120, 330), (168, 330), col: ink, t: 1.2pt, scale: 0.5)

  circle(on.at(0), on.at(1), 62, fill: white, stroke: st(ink, 1.8pt))
  txt(on.at(0), on.at(1) - 6, ["ON"], size: 15pt)
  txt(on.at(0), on.at(1) + 14, [振荡器], size: 13pt)

  circle(off.at(0), off.at(1), 62, fill: white, stroke: st(ink, 1.8pt))
  txt(off.at(0), off.at(1) - 6, ["OFF"], size: 15pt)
  txt(off.at(0), off.at(1) + 14, [振荡器], size: 13pt)

  circle(sync.at(0), sync.at(1), 62, fill: white, stroke: st(ink, 1.8pt))
  txt(sync.at(0), sync.at(1) - 6, ["Sync"], size: 15pt)
  txt(sync.at(0), sync.at(1) + 14, [振荡器], size: 13pt)

  // ON <-> OFF 相互抑制（左右弧线）
  draw.line(P(174, 176), P(130, 230), P(174, 286), stroke: st(ink, 1.2pt), smooth: true, mark: (end: "stealth", scale: 0.45, fill: ink))
  draw.line(P(174, 286), P(130, 230), P(174, 176), stroke: st(ink, 1.2pt), smooth: true, mark: (end: "stealth", scale: 0.45, fill: ink))
  // 右侧同类互连线（OFF 侧）
  draw.line(P(266, 176), P(300, 230), P(266, 286), stroke: st(ink, 1.2pt), smooth: true, mark: (end: "stealth", scale: 0.45, fill: ink))

  // ON -> Sync（上弧）
  draw.line(P(274, 100), P(370, 70), P(432, 170), stroke: st(ink, 1.4pt), smooth: true, mark: (end: "stealth", scale: 0.5, fill: ink))
  // OFF -> Sync（下弧）
  draw.line(P(274, 360), P(370, 380), P(432, 270), stroke: st(ink, 1.4pt), smooth: true, mark: (end: "stealth", scale: 0.5, fill: ink))
})