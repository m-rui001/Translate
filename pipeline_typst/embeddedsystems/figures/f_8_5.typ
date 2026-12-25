// 图 8.5 扫描链/内建自测试网络：多路器、D 触发器与串行输入输出
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 622 / 620, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(620, 622, wcm: 12)
  bg()
  // 左侧 network 矩形
  rect(70, 60, 150, 500, fill: rgb("#f4f4f4"), stroke: ink, lw: 0.9)
  txt(110, 530, [network], px: 19)
  // 串行输入
  txt(70, 610, [serial input], px: 18)
  arr(110, 596, 110, 560, lw: 0.8, scale: 0.3)
  // 四个多路器与 DFF
  let rows = (80, 200, 320, 440)
  for i in range(4) {
    let y = rows.at(i)
    // MUX 梯形
    pl(((240, y - 20), (300, y - 30), (300, y + 30), (240, y + 20)), close: true, fill: white, stroke: ink, lw: 0.8)
    txt(275, y, [0\n1], px: 16)
    arr(150, y - 12, 238, y - 12, lw: 0.7, scale: 0.25)
    arr(150, y + 12, 238, y + 12, lw: 0.7, scale: 0.25)
    // DFF
    rect(340, y - 30, 410, y + 30, fill: white, stroke: ink, lw: 0.8)
    txt(375, y - 8, [DFF], px: 17)
    txt(358, y + 14, [D], px: 14)
    arr(300, y, 338, y, lw: 0.7, scale: 0.25)
    arr(410, y, 460, y, lw: 0.7, scale: 0.25)
    txt(470, y, [z#(i + 1)], px: 18, style: "italic")
    // 反馈线
    pl(((460, y), (520, y), (520, rows.at(calc.min(i + 1, 3)))), lw: 0.7)
  }
  // 各输入 z 标签
  txt(140, 62, $z_1$, px: 18, style: "italic")
  txt(140, 82, $z_2$, px: 18, style: "italic")
  txt(420, 30, [serial output], px: 18)
  arr(430, 40, 430, 48, lw: 0.8, scale: 0.3)
  pl(((410, 80), (430, 80), (430, 40)), lw: 0.8)
  // 左侧竖排公式
  txt(46, 120, [$z_1 plus z_2 plus ... plus z_n$], px: 17, angle: 90deg)
  txt(28, 200, [$gamma$], px: 18, style: "italic")
  txt(46, 240, [$z_1$], px: 17, style: "italic")
  // 选择信号 normal/test mode
  txt(265, 560, [normal mode/], px: 17)
  txt(265, 584, [test mode], px: 17)
  arr(275, 545, 275, 520, lw: 0.8, scale: 0.3)
  pl(((275, 520), (275, 300)), lw: 0.6, dash: (3pt, 2pt))
  // 时钟
  txt(430, 510, [clock], px: 18)
  arr(430, 498, 430, 478, lw: 0.8, scale: 0.3)
})
