// 检测器与神经元的类比：三角整合单元、树突输入、输出/轴突
#set page(width: 13cm, height: 7.56cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let K = kit(552, 321, wcm: 13.0)
#let (P, txt, ln, arr, curve, circle) = (K.P, K.txt, K.ln, K.arr, K.curve, K.circle)
#let unit(cx, base_y, top_y, label, notes) = {
  draw.line(P(cx - 60, base_y), P(cx + 60, base_y), P(cx, top_y), close: true, fill: rgb("#a070e0"), stroke: st(ink, 1.2pt))
  // 输入箭头（红）
  for dx in (-70, -45, 45, 70) {
    arr((cx + dx, base_y + 55), (cx + dx, base_y + 4), col: rgb("#e53935"), t: 1.4pt, scale: 0.45)
  }
  // 输出/轴突红线向上
  arr((cx, top_y - 4), (cx, top_y - 55), col: rgb("#e53935"), t: 1.4pt, scale: 0.45)
  txt(cx, base_y + 78, label, size: 10pt)
}
#context canvas({
  draw.rect(P(0,0), P(552,321), fill: white, stroke: none)
  // Detector
  unit(150, 190, 120, [检测器], ())
  txt(30, 60, [输出], size: 8pt, anchor: "start")
  arr((100, 62), (146, 62), t: 0.8pt, scale: 0.35)
  txt(20, 130, [整合], size: 8pt, anchor: "start")
  arr((112, 140), (130, 155), t: 0.8pt, scale: 0.35)
  txt(280, 165, [输入], size: 8pt)
  // Neuron
  unit(420, 190, 120, [神经元], ())
  txt(480, 50, [轴突], size: 8pt)
  arr((462, 60), (424, 60), t: 0.8pt, scale: 0.35)
  txt(360, 120, [胞体], size: 7pt)
  txt(360, 132, [(membrane], size: 7pt)
  txt(360, 144, [potential)], size: 7pt)
  arr((418, 130), (428, 150), t: 0.8pt, scale: 0.3)
  txt(300, 210, [树突], size: 8pt)
  txt(300, 226, [突触], size: 8pt)
  arr((340, 220), (365, 205), t: 0.7pt, scale: 0.3)
  // 绿色小点标记（输入）与蓝线
  for (x, y) in ((80, 186), (105, 186), (195, 186), (220, 186), (350, 186), (375, 186), (465, 186), (490, 186)) {
    circle(x, y, 3, fill: rgb("#4caf50"))
  }
})
