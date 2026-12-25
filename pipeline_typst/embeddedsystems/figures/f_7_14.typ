// 图 7.14 不同存储块大小下的能量分解（scratch pad / main / CPU）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 12cm, height: 12cm * 456 / 512, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(512, 456, wcm: 12)
  bg()
  // 坐标轴
  arr(60, 360, 480, 360, lw: 0.9, scale: 0.35)
  arr(60, 360, 60, 20, lw: 0.9, scale: 0.35)
  txt(70, 34, [Energy [mJ]], px: 20)
  txt(460, 380, [Size], px: 20)
  // 图例
  rect(340, 60, 380, 74, fill: rgb("#7b2f8e"), stroke: ink, lw: 0.6)
  txt(388, 67, [scratch pad], px: 17, anchor: "west")
  rect(340, 84, 380, 98, fill: rgb("#7fb3d5"), stroke: ink, lw: 0.6)
  txt(388, 91, [main memory], px: 17, anchor: "west")
  rect(340, 108, 380, 122, fill: rgb("#f2e21a"), stroke: ink, lw: 0.6)
  txt(388, 115, [CPU], px: 17, anchor: "west")
  // 柱状（堆叠：黄底 + 蓝/紫顶）
  let xs = (90, 152, 214, 276, 338, 400, 462)
  let labels = ("0", "64", "128", "256", "512", "1024", "2048")
  let h = (300, 250, 130, 105, 100, 90, 88)
  for i in range(7) {
    let x = xs.at(i)
    let hh = h.at(i)
    // CPU 黄色底
    let cpu = hh * 0.45
    rect(x, 360 - cpu, x + 34, 360, fill: rgb("#f2e21a"), stroke: ink, lw: 0.6)
    // 上部蓝色/紫色
    rect(x, 360 - hh, x + 34, 360 - cpu, fill: (if i < 2 { rgb("#7b2f8e") } else { rgb("#7fb3d5") }), stroke: ink, lw: 0.6)
    txt(x + 17, 376, labels.at(i), px: 15)
  }
})
