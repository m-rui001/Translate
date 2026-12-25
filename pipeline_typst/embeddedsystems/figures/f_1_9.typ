// 图 1.9 SpecC 工具的设计流程（简化）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 285 / 1031, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(1031, 285, wcm: 14)
  bg()
  let bcol = rgb("#3b6fb6")
  let gcol = rgb("#d0d0d0")
  let sc = rgb("#555555")

  // 四列：规范模型、体系结构模型、通信模型、实现模型
  let cols = (
    (20, 245, "specification\nmodel", "simulation,\narchitecture\nexploration,\nevaluation, validation"),
    (258, 500, "architecture\nmodel", "simulation,\ncommunication\nsynthesis,\nevaluation, validation"),
    (513, 755, "communication\nmodel", "simulation,\nsoftware compilation,\nevaluation, validation"),
    (768, 975, "implementation\nmodel", "simulation,\nhardware completion,\nevaluation, validation"),
  )
  for c in cols {
    box(c.at(0), 8, c.at(1), 58, c.at(2), fill: white, stroke: sc, lw: 0.7, px: 16)
    // 蓝色菱形/下箭头标记
    pl(((c.at(0) + 24, 58), ((c.at(0) + c.at(1)) / 2, 70), (c.at(1) - 24, 58)), close: true, fill: bcol, stroke: none)
    txt((c.at(0) + c.at(1)) / 2, 118, c.at(3), px: 14)
    // 底部圆角验证框
    box(c.at(0) + 22, 218, c.at(1) - 22, 250, [validation], fill: rgb("#f4f4f4"), stroke: sc, lw: 0.5, px: 14, radius: 0.1cm)
    ln((c.at(0) + c.at(1)) / 2, 180, (c.at(0) + c.at(1)) / 2, 216, lw: 0.5)
  }

  // 右侧竖排 refinement 及上下箭头
  txt(1005, 150, [refinement], px: 15, angle: 90deg)
  arr(990, 200, 990, 60, lw: 0.6, scale: 0.4)
  arr(990, 120, 990, 250, lw: 0.6, scale: 0.4)
})
