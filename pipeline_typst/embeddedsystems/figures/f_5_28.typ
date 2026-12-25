// 图 5.28 失效率浴盆曲线（早夭、随机失效、磨损失效）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 238 / 513, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(513, 238, wcm: 12)
  bg()
  arr(30, 210, 490, 210, lw: 0.9, scale: 0.35)
  arr(30, 210, 30, 20, lw: 0.9, scale: 0.35)
  txt(498, 218, $t$, px: 21, style: "italic")
  txt(40, 26, $lambda(t)$, px: 21, style: "italic")
  // 浴盆曲线：先陡降、后平坦、再上升
  let pts = ()
  for i in range(61) {
    let x = 40 + i / 60 * 440
    let y = if i < 18 {
      190 - 140 * calc.exp(-i / 5) - 0
    } else if i < 45 {
      72 + 6 * calc.sin(i / 4)
    } else {
      72 - 50 * calc.pow((i - 45) / 15, 2)
    }
    pts.push((x, y))
  }
  curve(pts, lw: 1.1)
  // 三阶段标注
  txt(90, 26, [1st phase], px: 18, angle: 90deg)
  txt(240, 160, [2nd phase], px: 20)
  txt(380, 160, [3rd phase], px: 20)
  ln(180, 70, 180, 210, lw: 0.7, dash: (3pt, 2pt))
  ln(300, 70, 300, 210, lw: 0.7, dash: (3pt, 2pt))
  // 断轴符号
  ln(300, 200, 320, 220, lw: 0.9)
  ln(310, 200, 330, 220, lw: 0.9)
})
