// 图 3.12 SAR A/D 的逐次比较过程与逼近波形
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 647 / 640, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(640, 647, wcm: 14)
  bg()
  // 上半部：SAR 框图（与图 3.11 类似）
  pl(((14, 26), (14, 80), (66, 53)), close: true, fill: white, stroke: ink, lw: 0.9)
  txt(16, 44, [+], px: 16)
  txt(16, 66, [−], px: 16)
  rect(110, 18, 430, 92, fill: white, stroke: ink, lw: 0.9)
  ln(110, 48, 430, 48, lw: 0.8)
  txt(270, 33, [control logic], px: 20)
  txt(270, 70, [successive approximation register], px: 18)
  rect(110, 126, 430, 168, fill: white, stroke: ink, lw: 0.9)
  txt(270, 147, [D/A-conversion], px: 21)
  txt(510, 70, [digital output], px: 20)
  txt(510, 98, $w(t)$, px: 20, style: "italic")
  for i in range(5) {
    arr(430, 56 + i * 6, 510, 56 + i * 10, lw: 0.7, scale: 0.25)
  }
  txt(72, 190, $V^-$, px: 20, style: "italic")
  arr(66, 53, 108, 53, lw: 0.8, scale: 0.3)
  pl(((66, 190), (66, 160), (108, 160)), lw: 0.8)
  pl(((66, 190), (66, 250), (250, 250), (250, 200)), lw: 0.8)
  arr(250, 200, 250, 196, lw: 0.8, scale: 0.25)
  txt(260, 245, [V], px: 22, style: "italic")
  arr(260, 250, 260, 215, lw: 0.8, scale: 0.3)

  // 下半部：阶梯逼近波形
  // 坐标轴
  arr(90, 580, 560, 580, lw: 1.0, scale: 0.35)
  arr(90, 580, 90, 300, lw: 1.0, scale: 0.35)
  txt(568, 572, [t], px: 20, style: "italic")
  txt(74, 306, [V], px: 20, style: "italic")
  // 刻度
  for i in range(1, 9) {
    ln(90, 580 - i * 30, 102, 580 - i * 30, lw: 0.6)
  }
  txt(76, 350, $h(t)$, px: 19, style: "italic")
  // 阶梯码字 1000, 1100, 1010, 1011
  let P(x, y) = (x, y)
  let stairs = ((160, 520), (230, 520), (230, 430), (310, 430), (310, 480), (390, 480), (390, 455), (470, 455))
  pl(stairs, lw: 0.9)
  txt(190, 540, [1000], px: 17)
  txt(262, 412, [1100], px: 17)
  txt(342, 500, [1010], px: 17)
  txt(422, 436, [1011], px: 17)
  // 参考电平 Ve
  ln(90, 500, 470, 500, stroke: red, lw: 0.8, dash: (4pt, 2pt))
  txt(84, 502, $V_e$, px: 18, style: "italic")
})
