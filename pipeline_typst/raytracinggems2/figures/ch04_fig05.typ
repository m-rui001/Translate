// ============================================================
// 图 4-5：曲线用阶梯（橙色水平段 + 蓝色竖直段）近似
// 虚线为原始光滑曲线，紫色箭头表示顶点处的向上方向。
// 坐标沿用原图 849×219 像素。
// ============================================================
#set page(width: 849pt, height: 219pt, margin: 0pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let orange = rgb(240, 160, 30)
#let blue = rgb(40, 90, 160)
#let purple = rgb(110, 40, 130)

// 光滑曲线：中心 (415,180)，半宽 225，顶点高 75，呈抛物线形
#let curve(x) = {
  let t = (x - 415) / 225
  180 - 75 * (1 - t * t)
}
#let cpts(steps: 60) = {
  let pts = ()
  for i in range(steps + 1) {
    let x = 190 + 450 * i / steps
    pts += (P(x, curve(x)),)
  }
  pts
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 219), fill: white, stroke: none)
  // 虚线光滑曲线
  draw.line(..cpts(), stroke: (paint: black, thickness: 1.8pt, dash: "dashed"))
  // 阶梯近似：在每个采样区间画水平橙色段与蓝色竖直连接段
  let xs = (190, 248, 304, 352, 390, 415, 440, 478, 526, 582, 640)
  for i in range(xs.len() - 1) {
    let x0 = xs.at(i)
    let x1 = xs.at(i + 1)
    let mid = (x0 + x1) / 2
    let y = curve(mid)
    // 橙色水平段
    draw.line(P(x0, y), P(x1, y), stroke: 2pt + orange)
    // 蓝色竖直连接段（上一段到下一段）
    if i > 0 {
      let ym = curve((xs.at(i - 1) + x0) / 2)
      if i <= 4 {
        draw.line(P(x0, ym), P(x0, y), stroke: 2pt + blue)
      } else {
        draw.line(P(x0, ym), P(x0, y), stroke: 2pt + blue)
      }
    }
  }
  // 顶点紫色向上箭头
  draw.line(P(415, 104), P(415, 42), stroke: 2.5pt + purple, mark: (end: "stealth", scale: 0.7, fill: purple))
  // 底部绿色分隔线
  draw.line(P(14, 205), P(836, 205), stroke: 4pt + rgb(0, 71, 49))
})
