// =====================================================================
// 图 5.13 —— 转录过程中 DNA 超螺旋的动态变化（示意图）
// 原图：pipeline_typst/bacterialgenomes/figures/fig5.13.png（1240×517）
// 转录前方（上游）形成负超螺旋、后方（下游）形成正超螺旋；
// 两端黑色球体为超螺旋扩散屏障，中间绿色椭圆为核心 RNA 聚合酶。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 16
#let u = W / 1243
#set page(width: W * 1cm, height: 517 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh")
#let P(x, y) = (x * u, -y * u * 0.933)

// 螺旋线圈：沿竖直方向交替左右摆动的正弦曲线
#let coil(xc, y0, y1, amp, n, col) = {
  let prev = none
  for i in range(n + 1) {
    let t = i / n
    let yy = y0 + (y1 - y0) * t
    let xx = xc + amp * calc.sin(t * 5 * 360deg)
    if prev != none {
      draw.line(P(..prev), P(xx, yy), stroke: 2pt + col)
    }
    prev = (xx, yy)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1243, 554), fill: white, stroke: none)
  let blue = rgb("#5b9bd5")

  // 顶部标题（两行）
  draw.content(P(392, 26), text(size: 8.2pt, weight: "bold")[欠旋、负超螺旋 DNA], anchor: "center")
  draw.content(P(805, 26), text(size: 8.2pt, weight: "bold")[过旋、正超螺旋 DNA], anchor: "center")

  // 左右扩散屏障（同心圆近似球体明暗）
  let barrier(cx, cy) = {
    draw.circle(P(cx, cy), radius: 13pt, fill: rgb("#222222"), stroke: none)
    draw.circle(P(cx - 3, cy - 3), radius: 9pt, fill: rgb("#4a4a4a"), stroke: none)
    draw.circle(P(cx - 9, cy - 8), radius: 5pt, fill: rgb("#8a8a8a"), stroke: none)
  }
  barrier(226, 372)
  barrier(986, 372)

  // DNA 双链：左侧负超螺旋与右侧正超螺旋
  coil(400, 130, 372, 24, 20, blue)
  coil(800, 130, 372, 24, 20, blue)
  draw.line(P(255, 372), P(398, 372), stroke: 2pt + blue)
  draw.line(P(412, 372), P(505, 372), stroke: 2pt + blue)
  draw.line(P(690, 372), P(788, 372), stroke: 2pt + blue)
  draw.line(P(812, 372), P(957, 372), stroke: 2pt + blue)

  // 核心 RNA 聚合酶：浅黄绿椭圆 + 绿色外圈 + 蓝色内圈
  draw.circle(P(595, 372), radius: (30pt, 14pt), fill: rgb("#dfe9b8"), stroke: 2.5pt + rgb("#2f9e37"))
  draw.circle(P(595, 372), radius: (23pt, 10pt), fill: none, stroke: 1.8pt + rgb("#5b9bd5"))
  draw.content(P(595, 458), text(size: 8.2pt, weight: "bold", fill: rgb("#2f9e37"))[核心 RNA 聚合酶], anchor: "center")

  // 转录方向标注与粗箭头
  draw.content(P(575, 205), text(size: 8.2pt, weight: "bold")[转录方向], anchor: "center")
  draw.rect(P(535, 262), P(658, 271), fill: black, stroke: none)
  draw.line(P(650, 258), P(662, 266.5), P(650, 274), stroke: 2.6pt + black)

  // 左右说明文字
  draw.content(P(24, 340), text(size: 8.2pt, weight: "bold")[超螺旋扩散的\n上游屏障], anchor: "west")
  draw.content(P(1035, 340), text(size: 8.2pt, weight: "bold")[超螺旋扩散的\n下游屏障], anchor: "west")
})
