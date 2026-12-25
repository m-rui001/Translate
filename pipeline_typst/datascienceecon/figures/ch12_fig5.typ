// 图 12.5 基于总语料库频率的关键词集合排序与包含关系
// 原图 925×461；两行关键词框，弧形箭头表示父关键词包含关系；中间空心箭头表示排序。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 925
#let H = 461
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(15)
#let bluef = rgb("#d7e8fa")
#let blueb = rgb("#6a94c8")
#let redf = rgb("#fdd0d2")
#let redb = rgb("#d07474")
#let yelf = rgb("#fdf3cf")
#let yelb = rgb("#d8b45a")
#let purf = rgb("#e8d6ec")
#let purb = rgb("#a678b0")
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, lang: "en")
// 圆角框 + 标题 + 计数
#let kbox(x0, x1, y0, y1, bg, bd, title, cnt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 2 * u * 1cm, fill: bg, stroke: 1.3pt + bd)
  draw.content(P((x0 + x1) / 2, y0 + 22), text(size: 14pt, weight: "bold")[#title], anchor: "center")
  draw.content(P((x0 + x1) / 2, y1 - 19), text(size: 10pt)[#cnt], anchor: "center")
}
// 弧形箭头：先画二次/三次贝塞尔曲线，终点加箭头
#let bez(p0, c, p1, n: 20) = range(n + 1).map(i => {
  let t = i / n
  ((1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * c.at(0) + t * t * p1.at(0),
   (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * c.at(1) + t * t * p1.at(1))
})
#let carve(pts, arrow: true) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.1pt + ink)
  if arrow {
    let p1 = pts.at(pts.len() - 1)
    let p0 = pts.at(pts.len() - 2)
    let dx = p1.at(0) - p0.at(0)
    let dy = p1.at(1) - p0.at(1)
    let d = calc.sqrt(dx * dx + dy * dy)
    let ux = dx / d
    let uy = dy / d
    let bx = p1.at(0) - ux * 11
    let by = p1.at(1) - uy * 11
    let px = -uy * 5
    let py = ux * 5
    draw.line(P(bx + px, by + py), P(p1.at(0), p1.at(1)), P(bx - px, by - py), stroke: 1.1pt + ink)
  }
}
#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)
  // 第一行
  kbox(8, 212, 43, 113, bluef, blueb, "英国脱欧", "数量：78")
  kbox(240, 444, 43, 113, redf, redb, "经济", "数量：1800")
  kbox(469, 681, 40, 112, yelf, yelb, "欧盟经济", "数量：762")
  kbox(702, 912, 22, 129, purf, purb, "英国政治", "数量：320")
  // 上行弧线
  carve(bez((110, 43), (430, -12), (825, 22)))          // Brexit → UK_Politics 顶部
  carve(((600, 114), (560, 150), (450, 150)) + bez((450, 150), (380, 150), (350, 115)))
  carve(((790, 130), (760, 160), (660, 160)) + bez((660, 160), (600, 160), (565, 113)))
  // 中央空心向下箭头
  let ax = 458
  let poly = ((ax - 17, 170), (ax + 17, 170), (ax + 17, 222), (ax + 32, 222), (ax, 260), (ax - 32, 222), (ax - 17, 222))
  draw.line(..poly.map(p => P(p.at(0), p.at(1))), close: true, fill: white, stroke: 1.2pt + ink)
  // 第二行
  kbox(8, 212, 347, 417, redf, redb, "经济", "数量：1800")
  kbox(240, 444, 344, 414, yelf, yelb, "欧盟经济", "数量：762")
  kbox(469, 681, 344, 433, purf, purb, "英国政治", "数量：320")
  kbox(705, 909, 347, 417, bluef, blueb, "英国脱欧", "数量：78")
  // 下行弧线
  carve(((330, 418), (300, 450), (220, 450)) + bez((220, 450), (160, 450), (120, 418)))
  carve(((560, 434), (520, 455), (440, 450)) + bez((440, 450), (390, 448), (350, 415)))
  carve(((790, 418), (750, 450), (680, 450)) + bez((680, 450), (620, 450), (570, 434)))
})
