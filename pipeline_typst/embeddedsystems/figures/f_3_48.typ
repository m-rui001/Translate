// 图 3.48 差分信号驱动、双绞线与比较器接收
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 202 / 781, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(781, 202, wcm: 14)
  bg()
  // 差分驱动器
  txt(20, 34, [differential\noutput], px: 20)
  pl(((38, 54), (38, 106), (90, 80)), close: true, fill: white, stroke: ink, lw: 0.9)
  ln(20, 140, 560, 140, lw: 1.0)
  txt(70, 174, [(local) ground], px: 19)
  // 双绞线
  let x = 90
  let pts1 = ()
  let pts2 = ()
  for i in range(49) {
    let xx = 95 + i * 4.2
    let yy = 80 + 16 * calc.sin(i / 48 * 3 * 2 * PI)
    pts1.push((xx, yy - 10))
    pts2.push((xx, yy + 10))
  }
  pl(pts1, lw: 0.9)
  pl(pts2, lw: 0.9)
  // 接收比较器
  txt(300, 24, [comparator], px: 20)
  pl(((350, 56), (350, 108), (400, 82)), close: true, fill: white, stroke: ink, lw: 0.9)
  txt(362, 68, [+], px: 16)
  txt(362, 94, [−], px: 16)
  arr(350, 82, 400, 82, lw: 0.9, scale: 0.3)
  // 波形标记
  pl(((420, 60), (440, 60), (440, 40), (460, 40), (460, 60), (475, 60)), lw: 0.8)
  for (x, y) in ((160, 26), (250, 130), (490, 26), (640, 26)) {
    pl(((x, y + 6), (x, y - 6)), lw: 0.7)
  }
  ln(600, 140, 760, 140, lw: 1.0)
  txt(640, 174, [(local) ground], px: 19)
})
