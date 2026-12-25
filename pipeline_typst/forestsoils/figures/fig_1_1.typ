// =====================================================================
// 图 1.1 —— 火炬松生产力（m³/ha·年）面积百分比分布柱状图
// 原图：figures/fig_1_1.png（624×416 px）
// 10 个生产力等级与对应面积百分比：3.8→0.4、4.5→9.7、5.2→21.0、
//   5.9→7.5、6.6→23.5、7.3→12.1、8.0→13.2、8.6→7.4、9.3→4.8、
//   >10.0→0.6；y 轴 0–25（Percentage of area），蓝柱黑边。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 624
#let H = 434
#let u = 12.0 / W
#set page(width: 12.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#111111")
#let blue = rgb("#4472c4")
#let lw = (paint: ink, thickness: 1.2pt)
#let txt(x, y, body, size: 9.5pt, anchor: "center", angle: 0deg, weight: "regular") = {
  let c = text(font: ("Arial", "Noto Sans SC"), size: size, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 坐标框（左 x=48, 右 x=614, 上 y=8, 下 y=378）
  let x0 = 48
  let x1 = 614
  let y0 = 378
  let ytop = 8
  let sy = (y0 - ytop) / 25.0
  draw.line(P(x0, ytop), P(x0, y0), P(x1, y0), P(x1, ytop), close: true, stroke: lw)
  // y 刻度（0,5,10,15,20,25）
  for v in (0, 5, 10, 15, 20, 25) {
    let yy = y0 - v * sy
    txt(36, yy, str(v), size: 10pt)
  }
  // y 轴标题
  txt(12, 190, [面积百分比], size: 10pt, angle: -90deg)

  // 柱形
  let cats = (("3.8", 0.4), ("4.5", 9.7), ("5.2", 21.0), ("5.9", 7.5), ("6.6", 23.5), ("7.3", 12.1), ("8.0", 13.2), ("8.6", 7.4), ("9.3", 4.8), (">10.0", 0.6))
  let step = (x1 - x0) / 10.0
  let bw = step * 0.28
  for (i, (lab, val)) in cats.enumerate() {
    let cx = x0 + step * (i + 0.5)
    let top = y0 - val * sy
    draw.rect(P(cx - bw / 2, top), P(cx + bw / 2, y0), fill: blue, stroke: lw)
    txt(cx, y0 + 18, lab, size: 9.5pt)
  }
  // x 轴标题
  txt(330, 418, [火炬松生产力（m³/(ha·年)）], size: 10pt)
})
