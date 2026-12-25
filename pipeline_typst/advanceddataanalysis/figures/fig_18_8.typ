// 图 18.8：室内温度与炉温的两步时间因果图（含正负作用符号）
#set page(width: 11cm, height: (11 * 538 / 559) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 559
#let H = 538
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let boxl(x, y, w, h, body, size: 10pt) = {
  draw.rect(P(x - w / 2, y - h / 2), P(x + w / 2, y + h / 2), fill: white, stroke: 0.8pt + ink)
  draw.content(P(x, y), text(size: size, fill: ink, body), anchor: "center")
}
#let arr(x1, y1, x2, y2, bool: true) = draw.line(P(x1, y1), P(x2, y2), stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
#let curve(x1, y1, x2, y2, bend: 0.22) = {
  let mx = (x1 + x2) / 2
  let my = (y1 + y2) / 2
  let dx = x2 - x1
  let dy = y2 - y1
  let cx = mx - dy * bend
  let cy = my + dx * bend
  let pts2 = ()
  for i in range(0, 31) {
    let t = i / 30
    let a = (1 - t) * (1 - t)
    let b = 2 * (1 - t) * t
    let c = t * t
    pts2.push(P(a * x1 + b * cx + c * x2, a * y1 + b * cy + c * y2))
  }
  draw.line(..pts2, stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
}
#let sign(x, y, s) = draw.content(P(x, y), text(size: 10pt, fill: ink, s), anchor: "center")
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  // 第一行
  boxl(102, 34, 190, 54, [室外温度])
  boxl(408, 34, 240, 54, [恒温器设定点])
  // 第二行
  boxl(182, 224, 186, 94, [t 时刻室内温度])
  boxl(406, 224, 150, 62, [t 时刻炉子], size: 9.5pt)
  // 第三行
  boxl(176, 454, 204, 128, [t+1 时刻室内温度], size: 10pt)
  boxl(432, 426, 168, 92, [t+1 时刻炉子], size: 10pt)
  // 箭头
  arr(102, 61, 152, 170)                 // Exterior → Interior_t
  sign(152, 112, [+])
  curve(78, 61, 102, 388, bend: -0.28)   // Exterior → Interior_{t+1}
  sign(54, 226, [+])
  arr(388, 61, 406, 190)                 // Set point → 炉子_t
  sign(400, 132, [+])
  curve(462, 61, 470, 378, bend: 0.24)   // Set point → 炉子_{t+1}
  sign(486, 226, [+])
  arr(182, 272, 182, 388)                // Interior_t → Interior_{t+1}
  sign(197, 326, [+])
  curve(190, 272, 356, 400, bend: 0.16)  // Interior_t → 炉子_{t+1}
  sign(270, 370, [+])
  arr(406, 256, 250, 398)                // 炉子_t → Interior_{t+1}
  sign(300, 332, [−])
})
