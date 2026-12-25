// ============================================================
// 图 2.18：LNG 推进系统占比与各推进方式燃料消耗
// 原图 882×371 px；左饼图，右柱状图（单位 t/day）
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 6.73cm, margin: 0pt)
#set text(font: font, size: 7.5pt)
#let W = 882
#let H = 371

#canvas(length: 16cm / 882, {
  rect(0, 0, W, H, fill: white)
  let nv = rgb("#1f2c5c")
  let c1 = rgb("#16a3d9")
  let c2 = rgb("#6a2c91")
  let c3 = rgb("#1a9641")
  let gy = rgb("#a6a6a6")

  // ---------- 左：LNG 推进系统占比 ----------
  txt(148, 18, "LNG推进系统", size: 10.5pt, fill: nv, weight: "bold")
  let cx = 157.0
  let cy = 202.0
  let r = 149.0
  // 自正上方顺时针：Steam 42%、DFDE/TFDE 32%、MEGI 9%、XDF 3%、Others 14%
  wedge(cx, cy, r, -90, -90 + 151.2, nv)
  wedge(cx, cy, r, 61.2, 61.2 + 115.2, c1)
  wedge(cx, cy, r, 176.4, 176.4 + 32.4, c2)
  wedge(cx, cy, r, 208.8, 208.8 + 10.8, c3)
  wedge(cx, cy, r, 219.6, 270, gy)
  txt(268, 172, "蒸汽", size: 9pt, fill: white, weight: "bold", anchor: "west")
  txt(268, 188, "42%", size: 9pt, fill: white, weight: "bold", anchor: "west")
  txt(72, 268, "DFDE/TFDE", size: 9pt, fill: white, weight: "bold")
  txt(105, 284, "32%", size: 9pt, fill: white, weight: "bold")
  txt(37, 164, "ME-GI", size: 9pt, fill: white, weight: "bold")
  txt(44, 180, "9%", size: 9pt, fill: white, weight: "bold")
  txt(108, 92, "其他", size: 9pt, fill: white, weight: "bold")
  txt(108, 108, "14%", size: 9pt, fill: white, weight: "bold")
  txt(29, 121, "XDF", size: 8pt, fill: nv, weight: "bold")
  txt(29, 137, "3%", size: 8pt, fill: nv, weight: "bold")

  // ---------- 右：LNG 燃料消耗 ----------
  txt(654, 16, "各推进类型的LNG燃料消耗", size: 10.5pt, fill: nv, weight: "bold")
  let x0 = 404.0
  let base = 318.0
  let top = 45.0
  let k = (base - top) / 180.0
  // y 轴 0–180，每 20
  for i in range(0, 10) {
    let y = base - i * 20 * k
    txt(386, y, str(i * 20), size: 7.2pt, fill: ink, anchor: "east")
    if i == 0 { seg(x0, y, 876, y, col: rgb("#c8c8c8"), w: 0.7pt) }
  }
  rtxt(350, 190, "吨/天", size: 7.5pt, fill: ink, weight: "bold")
  let vals = (175, 129, 108, 106)
  let labs = ("蒸汽", "DFDE/TFDE", "ME-GI", "XFD")
  let bx = (426, 548, 670, 792)
  for i in range(4) {
    bar(bx.at(i), base - vals.at(i) * k, base, 34, fill: nv)
    txt(bx.at(i) + 17, base + 13, labs.at(i), size: 7.2pt, fill: ink)
  }
})
