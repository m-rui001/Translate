// 图 2.39 带权数据流图：A 与 B 之间的自环与外部输入
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 245 / 885, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(885, 245, wcm: 14)
  bg()
  // —— 左图：A -> B 与反馈 ——
  circ(40, 115, 30, fill: white, lw: 0.9)
  txt(40, 115, [A], px: 24)
  circ(282, 115, 30, fill: white, lw: 0.9)
  txt(282, 115, [B], px: 24)
  // 左上输入
  arr(0, 82, 26, 102, lw: 0.8, scale: 0.35)
  txt(12, 78, [1], px: 18)
  // A -> B
  arr(70, 115, 250, 115, lw: 0.8, scale: 0.35)
  circ(120, 115, 5, fill: black, stroke: none)
  txt(98, 96, [1], px: 18)
  txt(162, 96, [1], px: 18)
  // B -> 外部输出
  arr(312, 115, 372, 115, lw: 0.8, scale: 0.35)
  txt(340, 96, [2], px: 18)
  // 反馈弧线：B 右侧绕底部回到 A
  pl(((342, 98), (360, 98), (362, 232), (40, 232), (40, 147)), lw: 0.8)
  arr(40, 148, 40, 146, lw: 0.8, scale: 0.35)

  // —— 右图：虚线框内两节点 + 更多输入/自环 ——
  rect(410, 58, 880, 240, fill: none, stroke: ink, lw: 0.8, radius: 0.35cm)
  circ(470, 118, 30, fill: white, lw: 0.9)
  txt(470, 118, [A], px: 24)
  circ(712, 118, 30, fill: white, lw: 0.9)
  txt(712, 118, [B], px: 24)
  // 上方黑点与输入
  for i in range(3) {
    circ(440 + i * 28, 22, 5, fill: black, stroke: none)
  }
  txt(410, 22, [..], px: 18)
  arr(472, 42, 460, 88, lw: 0.8, scale: 0.35)
  txt(455, 58, [1], px: 18)
  // A 自环（权重 2）
  pl(((446, 136), (420, 150), (438, 172), (462, 150)), lw: 0.8)
  arr(458, 154, 462, 148, lw: 0.8, scale: 0.3)
  txt(438, 168, [2], px: 18)
  // A -> B
  arr(500, 118, 680, 118, lw: 0.8, scale: 0.35)
  txt(530, 99, [1], px: 18)
  txt(590, 99, [1], px: 18)
  // 左侧输入箭头
  arr(416, 138, 440, 138, lw: 0.8, scale: 0.35)
  // B 输出
  arr(742, 118, 800, 118, lw: 0.8, scale: 0.35)
  txt(770, 99, [2], px: 18)
  // 反馈大回环，底部带两个黑点
  pl(((800, 102), (825, 102), (825, 200), (445, 200), (445, 140)), lw: 0.8)
  arr(445, 142, 445, 140, lw: 0.8, scale: 0.35)
  circ(700, 200, 5, fill: black, stroke: none)
  circ(730, 200, 5, fill: black, stroke: none)
})
