// 图 13.3  P 值的证据性描述语（半几何尺度与对数尺度对照）
// 原图顶部带入了上一幅图的英文图注，此处按 y >= 180 px 裁剪
#set page(width: 15cm, height: 8.66cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1409
#let Y0 = 180
#let PXH = 993 - Y0
#let u = W / PXW
// 裁掉顶部重复图注后，y 偏移到新原点
#let P(x, y) = (x * u, -(y - Y0) * u)
#let fs(px) = px * u * 28.3465 * 1pt

// 左刻度：0（y=930）到 1（y=343），每 0.1 约 58.7 px
#let yL(v) = 930 - v * 587

#context canvas({
  import draw: *
  rect(P(0, Y0), P(PXW, Y0 + PXH), fill: white, stroke: none)

  // 标题
  content(P(770, 250), text(size: fs(33))[反对原假设的证据强度的粗略分级])

  // ================= 左：P 值（单尾）线性刻度 =================
  line(P(508, 334), P(508, 955), stroke: (paint: black, thickness: 1.0pt))
  for i in range(0, 21) {
    let v = i / 20
    let y = yL(v)
    let major = calc.even(i)
    let len = if major { 15 } else { 8 }
    line(P(508, y), P(508 + len, y), stroke: (paint: black, thickness: if major { 1.1pt } else { 0.8pt }))
  }
  let left-labels = ("0.0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8", "0.9", "1.0")
  for (i, s) in left-labels.enumerate() {
    content(P(490, yL(i / 10)), anchor: "east", text(size: fs(33))[#s])
  }
  content(P(335, 598), align(center, text(size: fs(34))[P 值]))
  content(P(325, 640), align(center, text(size: fs(34))[（单尾）]))
  content(P(538, 636), anchor: "west", text(size: fs(33))[无])

  // 底部重叠的小字（原图即如此重叠）
  content(P(533, 830), anchor: "west", text(size: fs(30))[微不足道])
  content(P(533, 862), anchor: "west", text(size: fs(30))[弱])
  content(P(533, 894), anchor: "west", text(size: fs(30))[中等])
  content(P(533, 926), anchor: "west", text(size: fs(30))[强])

  // ================= 右：对数刻度 =================
  line(P(975, 334), P(975, 955), stroke: (paint: black, thickness: 1.0pt))
  // 每十年 122.4 px
  for d in range(0, 6) {
    let y0 = 343 + d * 122.4
    line(P(975, y0), P(975 + 16, y0), stroke: (paint: black, thickness: 0.6pt))
    for k in range(2, 10) {
      let frac = calc.log(k) / calc.log(10)
      let y = y0 + frac * 122.4
      line(P(975, y), P(975 + 8, y), stroke: (paint: black, thickness: 0.6pt))
    }
  }
  let dec-labels = ("1", "0.1", "0.01", "0.001", "0.0001", "0.00001")
  for (d, s) in dec-labels.enumerate() {
    content(P(960, 343 + d * 122.4), anchor: "east", text(size: fs(33))[#s])
  }
  let desc = ("无", "微不足道", "弱", "中等", "强")
  for (i, s) in desc.enumerate() {
    content(P(1002, 365 + i * 122.4), anchor: "west", text(size: fs(33))[#s])
  }
})
