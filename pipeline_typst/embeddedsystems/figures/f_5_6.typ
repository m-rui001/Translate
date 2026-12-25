// 图 5.6 4 路组相联缓存：地址划分、行选择与 LRU 替换
#import "@preview/cetz:0.5.3": canvas, draw
#import "../figkit.typ": *
#set page(width: 14cm, height: 14cm * 401 / 695, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")

#canvas({
  let (u, P, fs, bg, rect, ell, circ, ln, pl, arr, arc, txt, box, axis_h, axis_v, double_v, curve) = kit(695, 401, wcm: 14)
  bg()
  // 顶部地址字段
  txt(110, 24, [address], px: 21)
  let fields = ((40, 110, "Tag"), (110, 180, "Index"), (180, 250, "Offset"))
  for f in fields {
    rect(f.at(0), 40, f.at(1), 76, fill: white, stroke: ink, lw: 0.8)
    txt((f.at(0) + f.at(1)) / 2, 58, f.at(2), px: 19)
  }
  // Index 向下箭头到缓存阵列
  arr(145, 76, 145, 96, lw: 0.8, scale: 0.25)
  // 4 路缓存行
  let y0 = 100
  for i in range(4) {
    let y = y0 + i * 28
    rect(40, y, 560, y + 24, fill: (if i == 1 { rgb("#e8f0fe") } else { white }), stroke: ink, lw: (if i == 1 { 1.3 } else { 0.7 }))
  }
  // 左侧路标签
  txt(20, 150, [4-way], px: 19)
  txt(20, 174, [set], px: 19)
  txt(20, 198, [associative], px: 19)
  txt(20, 222, [cache], px: 19)
  // 行号
  for i in range(4) {
    let y = y0 + i * 28 + 12
    for j in range(8) {
      ln(160 + j * 50, y - 12, 160 + j * 50, y + 12, lw: 0.5)
    }
  }
  // 高亮行说明
  txt(390, 94, [LRU-based eviction row shown in bold], px: 18)
  arr(430, 112, 430, 128, lw: 0.8, scale: 0.3)
  // 四个比较器
  for i in range(4) {
    let x = 200 + i * 90
    let y = 240
    rect(x - 18, y - 16, x + 18, y + 16, fill: white, stroke: ink, lw: 0.8)
    txt(x, y, [=], px: 20)
    arr(x, 212, x, 222, lw: 0.7, scale: 0.25)
    arr(x, y + 16, x, 280, lw: 0.7, scale: 0.25)
  }
  // 输出总线
  pl(((170, 290), (500, 290)), lw: 0.9)
  arr(500, 290, 538, 290, lw: 0.9, scale: 0.35)
  // Tag 向下到比较器
  ln(75, 76, 75, 240, lw: 0.8)
  pl(((75, 240), (182, 240)), lw: 0.8)
})
