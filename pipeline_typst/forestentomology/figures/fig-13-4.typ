// 图 13.4 蚂蚁—蜜露分泌半翅目昆虫—宿主植物—其他植食性昆虫的相互作用网络
// 原图 903×561 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 903
#let PH = 561
#let W = 11cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 11pt, lang: "zh", region: "cn")

// 箭头（可设置实线/虚线）
#let arr(a, b, dash: none, th: 2.2pt) = {
  let st = if dash == none { (paint: rgb("#111111"), thickness: th) } else { (paint: rgb("#111111"), thickness: th, dash: dash) }
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st,
    mark: (end: "stealth", fill: rgb("#111111"), scale: 0.75))
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // 节点文字
  draw.content(P(450, 24), anchor: "south", text(size: 17pt)[蚂蚁])
  draw.content(P(415, 260), anchor: "center", text(size: 17pt)[产蜜露的])
  draw.content(P(415, 330), anchor: "center", text(size: 17pt)[半翅目昆虫])
  draw.content(P(775, 252), anchor: "center", text(size: 15pt)[其他])
  draw.content(P(775, 312), anchor: "center", text(size: 15pt)[植食性昆虫])
  draw.content(P(490, 520), anchor: "center", text(size: 17pt)[宿主植物])

  // 蚂蚁 ↔ 半翅目（两条竖直箭头，左 + 右 +）
  arr((405, 80), (405, 225))        // 向下
  draw.content(P(378, 160), anchor: "east", text(size: 17pt)[+])
  arr((435, 225), (435, 80))        // 向上
  draw.content(P(462, 160), anchor: "west", text(size: 17pt)[+])

  // 蚂蚁 → 其他植食性昆虫（-）
  arr((470, 58), (755, 225))
  draw.content(P(632, 110), anchor: "south", text(size: 17pt)[−])

  // 其他植食性昆虫 → 宿主植物（-）
  arr((775, 350), (545, 495))
  draw.content(P(665, 420), anchor: "south", text(size: 17pt)[−])

  // 半翅目 → 宿主植物（-）
  arr((415, 365), (415, 480))
  draw.content(P(448, 430), anchor: "west", text(size: 17pt)[−])

  // 蚂蚁 → 宿主植物（左侧大弧线，虚线 +，向下）
  let arc = ()
  for k in range(30) {
    let t = k / 29
    let a = (200 - 200 * t) * 1deg  // 从左上弧到左下
    // 椭圆弧：中心 (380, 285)，x 半径 360，y 半径 230
    let ang = (200 + 140 * t) * 1deg
    let x = 400 + 355 * calc.cos(ang)
    let y = 285 + 225 * calc.sin(ang)
    arc.push(P(x, y))
  }
  // 更直接的贝塞尔大弧：从 (330,70) 经左侧到 (330,500)
  let arcpts = ()
  for k in range(31) {
    let t = k / 30
    let p0 = (330, 66)
    let pc = (-60, 285)
    let p1 = (330, 506)
    let x = (1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * pc.at(0) + t * t * p1.at(0)
    let y = (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * pc.at(1) + t * t * p1.at(1)
    arcpts.push(P(x, y))
  }
  draw.line(..arcpts, stroke: (paint: rgb("#111111"), thickness: 2.2pt, dash: "dashed"))
  // 末端箭头（指向宿主植物）
  draw.line(P(295, 488), P(330, 506), stroke: (paint: rgb("#111111"), thickness: 2.2pt, dash: "dashed"),
    mark: (end: "stealth", fill: rgb("#111111"), scale: 0.75))
  draw.content(P(40, 292), anchor: "center", text(size: 17pt)[+])
})
