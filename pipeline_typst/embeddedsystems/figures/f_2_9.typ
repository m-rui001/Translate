// 图 2.9 总线访问调度矩阵（时间片分配与彩色通信路径）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 664 / 1033, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1033, 664, wcm: 14)
  bg()
  // 网格：12 行 × 24 列（列表示时间片）
  let x0 = 60
  let y0 = 50
  let cw = 38
  let rh = 44
  for i in range(25) {
    ln(x0 + i * cw, y0, x0 + i * cw, y0 + rh * 12, lw: 0.4)
  }
  for j in range(13) {
    ln(x0, y0 + j * rh, x0 + cw * 24, y0 + j * rh, lw: 0.4)
  }
  // 顶部列号 0,2,...,24
  for i in range(13) {
    txt(x0 + i * 2 * cw + cw, y0 - 10, str(i * 2), px: 12)
  }
  // 左侧行号 0,2,...,12
  for j in range(13) {
    txt(x0 - 14, y0 + j * rh - 20, str(j), px: 12)
  }
  // 彩色通信路径：红、蓝、绿折线
  let col1 = rgb("#d62728")
  let col2 = rgb("#2b5fb0")
  let col3 = rgb("#2ca02c")
  let r1 = ((60, 50), (160, 150), (280, 90), (400, 240), (560, 130), (720, 300), (900, 180))
  let r2 = ((160, 50), (60, 210), (240, 360), (420, 250), (620, 420), (800, 300), (960, 460))
  let r3 = ((60, 360), (220, 250), (400, 430), (600, 300), (760, 500), (900, 360), (980, 520))
  let b1 = ((60, 570), (200, 460), (380, 600), (560, 480), (740, 620), (900, 500))
  let b2 = ((300, 50), (360, 180), (520, 90), (660, 220), (820, 120), (960, 250))
  pl(r1, stroke: col1, lw: 0.9)
  pl(r2, stroke: col1, lw: 0.9)
  pl(r3, stroke: col1, lw: 0.9)
  pl(b1, stroke: col2, lw: 0.9)
  pl(b2, stroke: col2, lw: 0.9)
  pl(((100, 620), (300, 520), (480, 610), (640, 540), (820, 640), (960, 580)), stroke: col3, lw: 0.9)
})
