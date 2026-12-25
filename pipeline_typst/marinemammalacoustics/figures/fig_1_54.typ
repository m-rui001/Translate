// 图 1.54：墨西哥湾钻井平台补给船的模拟航迹（平台位置分布）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1052
#let H = 913
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 散点/竖线图：墨西哥湾钻井平台位置（Eastings/Northings）
  let x0 = 112
  let x1 = 1010
  let y0 = 45
  let y1 = 800
  let fx(v) = x0 + (v + 400) / 900 * (x1 - x0)
  let fy(v) = y1 - (v - 2900) / 650 * (y1 - y0)
  box(P, x0, y0, x1, y1, fill: white, stroke: luma(30), sw: 0.9pt)
  for v in rstep(-400, 501, 100) {
    let xx = fx(v)
    ln(P, ((xx, y0), (xx, y1)), paint: luma(210), thick: 0.5pt)
    ln(P, ((xx, y1), (xx, y1 + 9)), thick: 0.8pt)
    tx(P, xx, y1 + 26, str(v), size: 8pt)
  }
  for v in rstep(2900, 3501, 100) {
    let yy = fy(v)
    ln(P, ((x0, yy), (x1, yy)), paint: luma(210), thick: 0.5pt)
    ln(P, ((x0, yy), (x0 - 9, yy)), thick: 0.8pt)
    tx(P, x0 - 15, yy, str(v), size: 8pt, anchor: "east")
  }
  tx(P, 561, y1 + 60, "东向坐标", size: 11pt)
  tx(P, 42, 430, "北向坐标", size: 11pt, rot: -90deg)
  tx(P, 561, 18, "墨西哥湾钻井平台位置", size: 12pt)
  // 平台密集区（红色圆圈 + 蓝色竖线）
  for i in range(0, 130) {
    let ex = -390 + i * 6.7 + 18 * calc.sin(i * 1.7)
    let ny = 3150 + 120 * (calc.sin(i * 0.11 + 0.5)) + 40 * calc.sin(i * 0.47) + if ex > 360 { 120 * calc.exp(-calc.pow((ex - 450) / 35, 2)) } else { 0 }
    if ny > 2905 and ny < 3480 {
      let xx = fx(ex)
      let yy = fy(ny)
      let top = fy(ny + 90 + 55 * calc.abs(calc.sin(i * 0.33)))
      ln(P, ((xx, yy), (xx, top)), paint: rgb("#1f3d9c").lighten(25%), thick: 0.5pt)
      circ(P, xx, yy, 5.6, fill: white, stroke: darkred, sw: 0.7pt)
    }
  }
  // 紫色星形边界（外缘平台）
  let star = ((fx(-390), fy(3010)), (fx(-300), fy(3090)), (fx(-180), fy(3170)), (fx(-40), fy(3240)), (fx(120), fy(3300)), (fx(260), fy(3330)), (fx(390), fy(3380)), (fx(450), fy(3360)), (fx(500), fy(3300)))
  curve(P, star, n: 6, paint: rgb("#7a3f9d"), thick: 0.9pt)
  for pt in star {
    // 五角星用交叉线近似
    circ(P, pt.at(0), pt.at(1), 6.5, fill: white, stroke: rgb("#7a3f9d"), sw: 0.7pt)
    ln(P, ((pt.at(0) - 4, pt.at(1) - 4), (pt.at(0) + 4, pt.at(1) + 4)), paint: rgb("#7a3f9d"), thick: 0.7pt)
    ln(P, ((pt.at(0) - 4, pt.at(1) + 4), (pt.at(0) + 4, pt.at(1) - 4)), paint: rgb("#7a3f9d"), thick: 0.7pt)
  }
  // 外围孤立点与连线
  let iso = ((-390, 2940), (-385, 2990), (-370, 3010), (-185, 2910), (-150, 3010), (-140, 3030), (95, 3020), (210, 3040), (300, 3020), (470, 3130), (500, 3150))
  for i in range(0, iso.len() - 1) {
    let a = iso.at(i)
    let b = iso.at(i + 1)
    ln(P, ((fx(a.at(0)), fy(a.at(1))), (fx(b.at(0)), fy(b.at(1)))), paint: rgb("#8a4aa0"), thick: 0.7pt)
  }
  for pt in iso {
    circ(P, fx(pt.at(0)), fy(pt.at(1)), 5.5, fill: white, stroke: darkred, sw: 0.7pt)
  }
})
