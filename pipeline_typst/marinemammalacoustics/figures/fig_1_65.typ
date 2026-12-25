// 图 1.65：太平洋导弹靶场阵列周围海域的俯视图与鲸位置估计
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 562
#let H = 542
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 3 个上下排列的子图 (a)(b)(c)
  let panels = ((y0: 22, y1: 180, tag: "(a) 双曲线定位", loc: "定位：(415.2 E, 2452.0 N)"), (y0: 198, y1: 356, tag: "(b) 距离无关模型", loc: "定位：(415.4 E, 2452.0 N)"), (y0: 374, y1: 532, tag: "(c) 距离相关模型", loc: "定位：(415.0 E, 2452.0 N)"))
  let x0 = 72
  let x1 = 540
  for pn in panels {
    let (y0, y1) = (pn.y0, pn.y1)
    box(P, x0, y0, x1, y1, fill: white, stroke: luma(60), sw: 0.7pt)
    tx(P, x0, y0 - 4, pn.tag, size: 7.5pt, anchor: "west")
    // 水听器（* 0–5）
    let hyd = ((400, 45) , (400, 115), (410, 90), (415, 130), (430, 100), (445, 140))
    for (k, (xx, yy)) in hyd.enumerate() {
      tx(P, x0 + xx * 0.35 + 10, y1 - yy * 0.9, "* " + str(k), size: 6.5pt, anchor: "west")
    }
    // 时差等值线（双曲线族）
    for k in range(0, 5) {
      let yy = y0 + 20 + k * 28
      curve(P, ((x0 + 10, yy), (x0 + 120, yy - 10), (x0 + 260, yy + 4), (x0 + 440, yy - 8)), n: 8, paint: luma(150), thick: 0.6pt)
    }
    // 定位星标/十字
    circ(P, x0 + 300, y0 + 78, 4, fill: red, stroke: none)
    ln(P, ((x0 + 290, y0 + 78), (x0 + 310, y0 + 78)), paint: red, thick: 0.8pt)
    ln(P, ((x0 + 300, y0 + 68), (x0 + 300, y0 + 88)), paint: red, thick: 0.8pt)
    tx(P, x0 + 12, y1 - 12, pn.loc, size: 6.5pt, anchor: "west")
    // 轴刻度
    for (k, v) in enumerate(("395", "400", "405", "410", "415", "420", "425")) {
      let xx = x0 + k / 6 * (x1 - x0)
      ln(P, ((xx, y1), (xx, y1 + 4)), thick: 0.5pt)
      if k == 0 or k == 6 { tx(P, xx, y1 + 14, v, size: 6pt) }
    }
  }
  tx(P, 300, 540, "UTM 东向 (km)", size: 8pt)
  tx(P, 22, 280, "UTM 北向 (km)", size: 8pt, rot: -90deg)
  // 经纬度轴标签
  for (k, v) in enumerate(("2435", "2440", "2445", "2450", "2455", "2460", "2465")) {
    let yy = 532 - k / 6 * (532 - 22)
    tx(P, 64, yy, v, size: 6pt, anchor: "east")
  }
})
