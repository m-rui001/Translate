// =====================================================================
// 图 10.10 —— Rho 非依赖性转录终止（CeTZ 手工重绘）
// 原图：fig_10.10.png（850×457 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 850
#let H = 457
#let u = 14 / W
#set page(width: 14cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let blue = rgb("#1A2FBA")
#let green = rgb("#12922B")
#let brown = rgb("#9C6B3E")
// 一段双螺旋：沿 x 方向两条正弦曲线
#let helix(x0, x1, y, amp, freq, phase) = {
  let n = 80
  let st = 2pt
  for k in range(2) {
    let ph = phase + k * 3.14159
    let prev = (x0, y + amp * calc.sin(ph))
    for i in range(1, n + 1) {
      let x = x0 + (x1 - x0) * i / n
      let ny = y + amp * calc.sin(ph + (x - x0) / (x1 - x0) * freq * 2 * 3.14159)
      draw.line(P(prev.at(0), prev.at(1)), P(x, ny), stroke: st)
      prev = (x, ny)
    }
  }
}
#canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.content(P(425, 30), text(size: 12.65pt, weight: "bold", fill: ink)[Rho 非依赖型], anchor: "center")
  draw.content(P(425, 78), text(size: 12.65pt, weight: "bold", fill: ink)[转录终止], anchor: "center")
  // 左右两段双螺旋
  helix(0, 212, 270, 34, 5, 0)
  helix(650, 850, 270, 34, 5, 0)
  // 转录泡：上下两条蓝线
  draw.bezier(P(210, 270), P(300, 160), P(520, 160), P(650, 270), stroke: 2pt)
  draw.bezier(P(210, 270), P(300, 390), P(520, 390), P(650, 270), stroke: 2pt)
  // RNA 聚合酶（棕色梯形）
  draw.line(P(485, 152), P(548, 152), P(552, 230), P(485, 228), close: true, fill: brown, stroke: 1pt)
  // 新生的 RNA 转录本（绿色曲线 + 发夹茎环）
  draw.bezier(P(505, 208), P(470, 230), P(455, 260), P(440, 290), stroke: stroke(paint: green, thickness: 2.2pt))
  // 发夹：两条反向平行短链形成茎，顶端是环
  draw.bezier(P(440, 290), P(455, 315), P(485, 310), P(480, 270), stroke: stroke(paint: green, thickness: 2.2pt))
  draw.circle(P(478, 268), radius: 14 * u, fill: none, stroke: stroke(paint: green, thickness: 2.2pt))
  // 茎上的互补横档
  for i in range(3) {
    draw.line(P(444 + i * 7, 288 + i * 5), P(474 - i * 4, 284 + i * 5), stroke: stroke(paint: green, thickness: 1pt))
  }
  // 转录本向左下延伸
  draw.bezier(P(440, 290), P(390, 320), P(330, 370), P(250, 385), stroke: stroke(paint: green, thickness: 2.2pt))
  draw.bezier(P(250, 385), P(190, 395), P(140, 410), P(75, 420), stroke: stroke(paint: green, thickness: 2.2pt))
  // 标签
  draw.content(P(165, 382), text(size: 8.93pt, weight: "bold", fill: green, rotate(-24deg, reflow: true)[转录物]), anchor: "center")
  draw.content(P(618, 128), text(size: 8.93pt, weight: "bold", fill: brown)[RNA聚合酶], anchor: "center")
  // 黑色箭头指向发夹
  draw.line(P(610, 390), P(505, 295), stroke: 1.8pt)
  draw.line(P(510, 310), P(505, 295), P(520, 294), stroke: 1.8pt)
  // 底部说明文字
  draw.content(P(490, 372), text(size: 7.81pt, weight: "bold", fill: ink)[内部互补], anchor: "center")
  draw.content(P(490, 396), text(size: 7.81pt, weight: "bold", fill: ink)[靠近3’端的序列], anchor: "center")
  draw.content(P(490, 420), text(size: 7.81pt, weight: "bold", fill: ink)[transcript folds, forms #text(fill: green)[发夹]], anchor: "center")
  draw.content(P(490, 444), text(size: 7.81pt, weight: "bold", fill: ink)[#text(fill: green)[环路] to act as termination signal], anchor: "center")
})
