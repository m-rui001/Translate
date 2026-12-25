// ============================================================
// 图 2.19：LNG 运输船平均船龄（2000–2017）
// 原图 881×477 px；柱高由原图量取，顶部含两段时期标注箭头
// ============================================================
#import "./_chartlib.typ": *
#set page(width: 16cm, height: 8.66cm, margin: 0pt)
#set text(font: font, size: 8pt)
#let W = 881
#let H = 477

#canvas(length: 16cm / 881, {
  rect(0, 0, W, H, fill: white)
  let base = 355.0
  let top = 10.0
  let k = (base - top) / 30.0
  let nv = rgb("#1f2c5c")
  // y 轴 0–30，每 5
  for i in range(0, 7) {
    let y = base - i * 5 * k
    txt(44, y, str(i * 5), size: 8pt, fill: ink, anchor: "east")
  }
  rtxt(16, 215, "平均年限", size: 8.5pt, fill: ink, weight: "bold")
  seg(56, base, 862, base, col: rgb("#bfbfbf"), w: 0.8pt)
  // 18 根柱（2000–2017）
  let vals = (24.1, 21.0, 20.9, 24.0, 23.0, 24.6, 13.9, 21.9, 4.9, 5.9, 5.4, 5.9, 7.0, 10.4, 15.4, 11.9, 11.4, 8.0)
  let x0 = 96.0
  let dx = 44.1
  for i in range(18) {
    let xc = x0 + i * dx
    bar(xc - 11, base - vals.at(i) * k, base, 22, fill: nv)
    txt(xc, base + 14, str(2000 + i), size: 7.6pt, fill: ink)
  }
  // 上方时期箭头（浅蓝色双向箭头）
  let cb = rgb("#1f9bd8")
  arrow(108, 46, 386, 46, col: cb, w: 1.4pt, markscale: 0.35)
  arrow(386, 46, 108, 46, col: cb, w: 1.4pt, markscale: 0.35)
  txt(247, 28, "约20年", size: 9.5pt, fill: ink, weight: "bold")
  arrow(518, 164, 840, 164, col: cb, w: 1.4pt, markscale: 0.35)
  arrow(840, 164, 518, 164, col: cb, w: 1.4pt, markscale: 0.35)
  txt(679, 146, "约10年", size: 9.5pt, fill: ink, weight: "bold")
})
