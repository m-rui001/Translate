// 图 5.31 故障树：五个致因经 AND/OR 门组合
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 290 / 576, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(576, 290, wcm: 14)
  bg()
  // 左侧五个致因框
  let causes = (
    (14, "[TCP/IP port open + OS bug]"),
    (68, "[No firewall used]"),
    (122, "[PC connected to internet]"),
    (176, "[User receives mail]"),
    (230, "[Attachment has virus]"),
  )
  for c in causes {
    box(10, c.at(0), 210, c.at(0) + 30, c.at(1), px: 16)
  }
  // 两个 AND 门
  box(270, 55, 325, 115, [&], px: 24)
  box(270, 170, 325, 245, [&], px: 24)
  txt(297, 132, [AND], px: 18)
  // OR 门 >=1
  box(390, 120, 450, 190, [≥1], px: 24)
  txt(420, 208, [OR], px: 18)
  // 连线：前三个致因到上 AND
  arr(210, 29, 268, 70, lw: 0.8, scale: 0.25)
  arr(210, 83, 268, 85, lw: 0.8, scale: 0.25)
  arr(210, 137, 268, 100, lw: 0.8, scale: 0.25)
  // 后两个到下 AND
  arr(210, 191, 268, 200, lw: 0.8, scale: 0.25)
  arr(210, 245, 268, 225, lw: 0.8, scale: 0.25)
  // AND -> OR
  arr(325, 85, 388, 140, lw: 0.8, scale: 0.25)
  arr(325, 205, 388, 175, lw: 0.8, scale: 0.25)
  // 顶部/底部省略号
  txt(420, 24, [......], px: 22)
  txt(420, 268, [......], px: 22)
  // 输出
  arr(450, 155, 550, 155, lw: 0.9, scale: 0.35)
  txt(480, 250, [top event], px: 18)
})
