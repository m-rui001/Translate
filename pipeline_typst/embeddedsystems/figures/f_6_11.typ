// 图 6.11 任务图与消息依赖（M5、M3）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 644 / 452, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(452, 644, wcm: 12)
  bg()
  let n = (
    (1, 190, 30), (2, 60, 140), (3, 160, 160), (4, 250, 160), (5, 350, 160), (6, 430, 150),
    (7, 120, 270), (8, 225, 300), (9, 360, 280), (10, 250, 380),
  )
  let edges = ((1, 2), (1, 3), (1, 4), (1, 5), (1, 6), (2, 7), (2, 8), (3, 8), (4, 8), (4, 9), (5, 9), (5, 8), (6, 9), (7, 10), (8, 10), (9, 10), (7, 8), (8, 9))
  for e in edges {
    let a = n.at(e.at(0) - 1)
    let b = n.at(e.at(1) - 1)
    let dx = b.at(1) - a.at(1)
    let dy = b.at(2) - a.at(2)
    let d = calc.sqrt(dx * dx + dy * dy)
    arr(a.at(1) + dx / d * 20, a.at(2) + dy / d * 20, b.at(1) - dx / d * 20, b.at(2) - dy / d * 20, lw: 0.7, scale: 0.26)
  }
  for p in n {
    circ(p.at(1), p.at(2), 20, fill: white, lw: 0.9)
    txt(p.at(1), p.at(2), str(p.at(0)), px: 17)
  }
  // 下方任务图
  circ(70, 540, 26, fill: white, lw: 0.9); txt(70, 540, $tau_1$, px: 18)
  circ(190, 500, 26, fill: white, lw: 0.9); txt(190, 500, $tau_2$, px: 18)
  circ(340, 510, 26, fill: white, lw: 0.9); txt(340, 510, $tau_3$, px: 18)
  arr(96, 532, 164, 508, lw: 0.8, scale: 0.3)
  arr(216, 508, 314, 510, lw: 0.8, scale: 0.3)
  txt(130, 510, [M5], px: 16)
  txt(255, 494, [M3], px: 16)
  // 底部时间轴
  for (x, lab) in ((40, $tau_1$), (180, $tau_2$), (330, $tau_3$)) {
    arr(x, 630, x + 80, 630, lw: 0.8, scale: 0.3)
    txt(x, 610, lab, px: 16)
  }
})
