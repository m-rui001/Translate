// 图 1.1 已描述物种数量按类群划分（灰阶饼图，带引线与数值）
// 原图 1376×1104 px
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 1104
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 9pt, lang: "zh", region: "cn")

// 各类群物种数（自原图标注）与灰阶填充；顺序：自 12 点方向顺时针
#let taxa = (
  ("昆虫", 1050000, "105万", rgb("#808080")),
  ("植物/藻类", 422815, "422,815", rgb("#C9C9C9")),
  ("真菌与原生生物", 141326, "141,326", rgb("#808080")),
  ("蛛形纲", 110615, "110,615", rgb("#C9C9C9")),
  ("软体动物", 80460, "80,460", rgb("#808080")),
  ("甲壳动物", 80122, "80,122", rgb("#C9C9C9")),
  ("鱼类", 35672, "35,672", rgb("#808080")),
  ("爬行动物", 11341, "11,341", rgb("#5E5E5E")),
  ("鸟类", 11158, "11,158", rgb("#C9C9C9")),
  ("两栖动物", 8250, "8,250", rgb("#C9C9C9")),
  ("哺乳动物", 6485, "6,485", rgb("#5E5E5E")),
  ("珊瑚", 2175, "2,175", rgb("#C9C9C9")),
)

// 标签位置（引线终点/文字锚点）与文字对齐方式
#let labelPos = (
  (1335, 690, "west"),
  (165, 980, "east"),
  (140, 555, "east"),
  (225, 370, "east"),
  (330, 245, "east"),
  (470, 195, "east"),
  (560, 105, "east"),
  (700, 35, "south"),
  (810, 90, "east"),
  (950, 90, "east"),
  (1125, 145, "east"),
  (1250, 185, "east"),
)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  let cx = 680
  let cy = 615
  let r = 460
  let total = 1960369.0

  // 从 12 点方向（屏幕角 -90°）顺时针累计角度
  let acc = 0.0
  for (i, (name, val, num, col)) in taxa.enumerate() {
    let a0 = -90 + 360 * acc / total
    let a1 = -90 + 360 * (acc + val) / total
    let steps = calc.max(2, int((a1 - a0) / 1.2))
    let poly = ()
    poly.push(P(cx, cy))
    for k in range(steps + 1) {
      let t = (a0 + (a1 - a0) * k / steps) * 1deg
      poly.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
    }
    draw.line(..poly, close: true, fill: col, stroke: 1.2pt + rgb("#333333"))
    acc += val
  }

  // 各标签与引线（小扇区从圆上引到上方标签群）
  let acc2 = 0.0
  for (i, (name, val, num, col)) in taxa.enumerate() {
    let mid = -90 + 360 * (acc2 + val / 2) / total
    let t = mid * 1deg
    // 圆周上指向点
    let px = cx + r * calc.cos(t)
    let py = cy + r * calc.sin(t)
    let (lx, ly, anchor) = labelPos.at(i)
    // 引线折线：先沿半径向外，再至标签
    let ex = cx + (r + 14) * calc.cos(t)
    let ey = cy + (r + 14) * calc.sin(t)
    if i == 0 {
      // 昆虫：右侧水平箭头
      draw.line(P(px + 6, py), P(1245, py), stroke: 1pt + rgb("#333333"))
    } else if i == 1 {
      // 植物/藻类：左下斜线
      draw.line(P(px - 10, py + 14), P(255, 950), stroke: 1pt + rgb("#333333"))
    } else if i == 2 {
      draw.line(P(px - 14, py + 2), P(270, 555), stroke: 1pt + rgb("#333333"))
    } else if i == 3 {
      draw.line(P(px - 14, py - 8), P(315, 370), stroke: 1pt + rgb("#333333"))
    } else if i == 4 {
      draw.line(P(px - 12, py - 12), P(410, 265), stroke: 1pt + rgb("#333333"))
    } else if i == 5 {
      draw.line(P(px - 8, py - 14), P(525, 222), stroke: 1pt + rgb("#333333"))
    } else if i == 6 {
      draw.line(P(px - 4, py - 16), P(615, 182), stroke: 1pt + rgb("#333333"))
    } else {
      // 顶部细扇区：引线竖直向上后折向文字
      let tx = lx
      let ty = ly + 62
      draw.line(P(px, py - 8), P(tx, ty), P(tx, ly + 30), stroke: 1pt + rgb("#333333"))
      // 小箭头（指向圆周）
      draw.line(P(px, py - 8), P(px - 10, py - 26), stroke: 1pt + rgb("#333333"))
      draw.line(P(px, py - 8), P(px + 10, py - 26), stroke: 1pt + rgb("#333333"))
    }
    // 文字：名称 + 数值
    let (nx, ny) = (lx, ly)
    if i == 0 {
      draw.content(P(1250, 650), anchor: "west", text(size: 10pt)[昆虫])
      draw.content(P(1250, 710), anchor: "west", text(size: 10pt)[105万])
    } else if i == 1 {
      draw.content(P(250, 950), anchor: "east", text(size: 10pt)[植物/藻类])
      draw.content(P(250, 1002), anchor: "east", text(size: 10pt)[422,815])
    } else if i == 2 {
      draw.content(P(265, 520), anchor: "east", text(size: 10pt)[真菌与原生生物])
      draw.content(P(265, 572), anchor: "east", text(size: 10pt)[141,326])
    } else if i == 3 {
      draw.content(P(310, 338), anchor: "east", text(size: 10pt)[蛛形纲])
      draw.content(P(310, 388), anchor: "east", text(size: 10pt)[110,615])
    } else if i == 4 {
      draw.content(P(405, 232), anchor: "east", text(size: 10pt)[软体动物])
      draw.content(P(405, 280), anchor: "east", text(size: 10pt)[80,460])
    } else if i == 5 {
      draw.content(P(520, 190), anchor: "east", text(size: 10pt)[甲壳动物])
      draw.content(P(520, 238), anchor: "east", text(size: 10pt)[80,122])
    } else if i == 6 {
      draw.content(P(612, 150), anchor: "east", text(size: 10pt)[鱼类])
      draw.content(P(612, 198), anchor: "east", text(size: 10pt)[35,672])
    } else {
      // 顶部标签：名称在数值上方
      draw.content(P(lx, ly + 16), anchor: "south", text(size: 10pt)[#name])
      draw.content(P(lx, ly + 54), anchor: "south", text(size: 10pt)[#num])
    }
    acc2 += val
  }
})
