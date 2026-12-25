// 图 5.30 150°C 下瞬时 FIT 率随时间的浴盆/威布尔曲线
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 527 / 751, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(751, 527, wcm: 12)
  bg()
  // 坐标轴：x log 10^0..10^10，y log 0.01..1000
  let x0 = 90
  let x1 = 700
  let y0 = 430
  let y1 = 40
  arr(x0, y0, x1, y0, lw: 0.9, scale: 0.35)
  arr(x0, y0, x0, y1, lw: 0.9, scale: 0.35)
  // 网格与刻度
  for i in range(11) {
    let x = x0 + i * 61
    ln(x, y1, x, y0, stroke: rgb("#bbbbbb"), lw: 0.5)
    txt(x, y0 + 20, if i == 0 { "1" } else { $10^#(i)$ }, px: 15)
  }
  txt(400, y0 + 54, [Time (Hours) at 150°C], px: 20)
  for i in range(6) {
    let y = y0 - i * 78
    ln(x0, y, x1, y, stroke: rgb("#bbbbbb"), lw: 0.5)
    txt(x0 - 12, y, if i == 0 { "0.01" } else { $10^(#(i - 2))$ }, px: 15, anchor: "east")
  }
  txt(30, 40, [Instantaneous FIT Rate], px: 20, angle: 90deg)
  // 六条曲线（不同失效机制/条件）
  let curves = (
    (red, ((x0 + 150, y0), (x0 + 250, 200), (x0 + 330, 80), (x0 + 410, 190), (x0 + 520, 360))),
    (rgb("#2b5fb0"), ((x0 + 280, y0), (x0 + 340, 250), (x0 + 420, 60), (x0 + 500, 110), (x0 + 580, 340))),
    (rgb("#8e44ad"), ((x0 + 400, y0), (x0 + 460, 320), (x0 + 540, 120), (x0 + 620, 90), (x0 + 700, 260))),
    (rgb("#17a2b8"), ((x0 + 430, y0), (x0 + 500, 280), (x0 + 580, 80), (x0 + 650, 60), (x0 + 720, 200))),
    (rgb("#e67e22"), ((x0 + 340, y0), (x0 + 400, 330), (x0 + 480, 160), (x0 + 560, 100), (x0 + 640, 60))),
    (rgb("#2ca02c"), ((x0 + 240, y0), (x0 + 330, 300), (x0 + 420, 150), (x0 + 510, 170), (x0 + 600, 250))),
  )
  for c in curves {
    curve(c.at(1), stroke: c.at(0), lw: 0.9)
  }
  // 虚线部分
  pl(((x0 + 460, 320), (x0 + 560, 200)), stroke: rgb("#e67e22"), lw: 0.8, dash: (4pt, 2pt))
  pl(((x0 + 520, 380), (x0 + 610, 250)), stroke: red, lw: 0.8, dash: (4pt, 2pt))
})
