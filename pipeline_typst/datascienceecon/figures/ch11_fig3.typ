// 图 11.3 OpenIE 关系抽取结果的 CoreNLP 可视化
// 原图 1200×432；蓝色=Entity（实体），绿色=Relation（关系）；弧线及 subject/object 标签连接关系与实体。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1200
#let H = 432
#let wcm = 16.0
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(10)
#let blue = rgb("#243c8c")
#let bluef = rgb("#eef1fa")
#let green = rgb("#1e8a12")
#let greenf = rgb("#eaf5e7")
#let bluebg = rgb("#eef1fa")
#let greenbg = rgb("#f2fcf1")

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 10pt, lang: "en")

// 采样贝塞尔曲线（p0→p1 控制点 c）
#let bez(p0, c, p1, n: 24) = range(n + 1).map(i => {
  let t = i / n
  let x = (1 - t) * (1 - t) * p0.at(0) + 2 * (1 - t) * t * c.at(0) + t * t * p1.at(0)
  let y = (1 - t) * (1 - t) * p0.at(1) + 2 * (1 - t) * t * c.at(1) + t * t * p1.at(1)
  (x, y)
})
// 三次贝塞尔曲线（p0,c1,c2,p1）
#let bez4(p0, c1, c2, p1, n: 20) = range(n + 1).map(i => {
  let t = i / n
  let a = (1 - t)
  let x = a*a*a*p0.at(0) + 3*a*a*t*c1.at(0) + 3*a*t*t*c2.at(0) + t*t*t*p1.at(0)
  let y = a*a*a*p0.at(1) + 3*a*a*t*c1.at(1) + 3*a*t*t*c2.at(1) + t*t*t*p1.at(1)
  (x, y)
})
// 两次贝塞尔拼接（S 形长弧）
#let scurve(a, c1, m, c2, b, n: 16) = bez(a, c1, m, n: n) + bez(m, c2, b, n: n)

// 实体/关系圆角框，文字居中
#let labelbox(x0, x1, y0, y1, bg, stroke, txt) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: 4 * u * 1cm, fill: bg, stroke: 1.2pt + stroke)
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 10pt)[#txt], anchor: "center")
}
// 上花括号（overbrace）：两端下弯，中心向上尖
#let brace(x0, x1, y, col) = {
  let c = (x0 + x1) / 2
  let l = if x1 - x0 > 300 { 7 } else { 6.5 }
  let path = ((x0, y + 6), (x0 + 3, y), (x0 + 12, y), (c - 12, y), (c - 5, y - l), (c, y - l - 2),
              (c + 5, y - l), (c + 12, y), (x1 - 12, y), (x1 - 3, y), (x1, y + 6))
  draw.line(..path.map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + col)
}
// 箭头（在终点 p1 处画实心箭头）
#let arrowhead(p0, p1, size: 9) = {
  let dx = p1.at(0) - p0.at(0)
  let dy = p1.at(1) - p0.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let bx = p1.at(0) - ux * size
  let by = p1.at(1) - uy * size
  let px = -uy * size * 0.42
  let py = ux * size * 0.42
  draw.line(P(bx + px, by + py), P(p1.at(0), p1.at(1)), P(bx - px, by - py), stroke: 1.1pt + ink)
}
// 弧线 + 终点箭头
#let arc(pts, arrow: true) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: 1.5pt + ink)
  if arrow and pts.len() >= 2 {
    arrowhead(pts.at(pts.len() - 2), pts.at(pts.len() - 1))
  }
}

#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)

  // ---------- 文本高亮底色 ----------
  draw.rect(P(11, 185), P(66, 226), fill: bluebg, stroke: none)
  draw.rect(P(168, 185), P(615, 226), fill: greenbg, stroke: none)
  draw.rect(P(344, 185), P(532, 226), fill: bluebg, stroke: none)
  draw.rect(P(623, 185), P(737, 226), fill: bluebg, stroke: none)
  draw.rect(P(798, 185), P(996, 226), fill: bluebg, stroke: none)
  draw.rect(P(91, 385), P(578, 426), fill: bluebg, stroke: none)
  draw.rect(P(607, 385), P(693, 426), fill: bluebg, stroke: none)
  draw.rect(P(789, 385), P(941, 426), fill: greenbg, stroke: none)
  draw.rect(P(993, 385), P(1094, 426), fill: greenbg, stroke: none)

  // ---------- 词句文本 ----------
  draw.content(P(10, 205), text(size: 12.5pt)[VW], anchor: "west")
  draw.content(P(170, 205), text(size: 12.5pt)[purchased], anchor: "west")
  draw.content(P(344, 205), text(size: 12.5pt)[Rolls-Royce], anchor: "west")
  draw.content(P(543, 205), text(size: 12.5pt)[from], anchor: "west")
  draw.content(P(623, 205), text(size: 12.5pt)[Vickers], anchor: "west")
  draw.content(P(750, 205), text(size: 12.5pt)[on], anchor: "west")
  draw.content(P(798, 205), text(size: 12.5pt)[28], anchor: "west")
  draw.content(P(848, 205), text(size: 12.5pt)[7 月], anchor: "west")
  draw.content(P(921, 205), text(size: 12.5pt)[1998], anchor: "west")
  draw.content(P(1010, 205), text(size: 12.5pt)[.], anchor: "west")

  draw.content(P(4, 407), text(size: 12.5pt)[从], anchor: "west")
  draw.content(P(93, 407), text(size: 12.5pt)[7 月], anchor: "west")
  draw.content(P(168, 407), text(size: 12.5pt)[1998], anchor: "west")
  draw.content(P(255, 407), text(size: 12.5pt)[until], anchor: "west")
  draw.content(P(330, 407), text(size: 12.5pt)[12 月], anchor: "west")
  draw.content(P(500, 407), text(size: 12.5pt)[2002], anchor: "west")
  draw.content(P(591, 407), text(size: 12.5pt)[,], anchor: "west")
  draw.content(P(607, 407), text(size: 12.5pt)[BMW], anchor: "west")
  draw.content(P(789, 407), text(size: 12.5pt)[continued], anchor: "west")
  draw.content(P(952, 407), text(size: 12.5pt)[to], anchor: "west")
  draw.content(P(992, 407), text(size: 12.5pt)[supply], anchor: "west")

  // ---------- 花括号 ----------
  brace(170, 533, 97, green)
  brace(170, 615, 137, green)
  brace(170, 335, 177, green)
  brace(6, 70, 177, blue)
  brace(344, 532, 177, blue)
  brace(622, 738, 177, blue)
  brace(798, 996, 177, blue)
  brace(91, 244, 378, blue)
  brace(91, 578, 378, blue)
  brace(607, 693, 378, blue)
  brace(789, 941, 378, green)
  brace(992, 1101, 378, green)

  // ---------- 框 ----------
  labelbox(2, 77, 143, 172, bluef, blue, "实体")
  labelbox(399, 475, 143, 172, bluef, blue, "实体")
  labelbox(641, 718, 143, 172, bluef, blue, "实体")
  labelbox(860, 936, 143, 172, bluef, blue, "实体")
  labelbox(296, 405, 63, 91, greenf, green, "关系")
  labelbox(337, 445, 103, 132, greenf, green, "关系")
  labelbox(199, 308, 143, 172, greenf, green, "关系")
  labelbox(129, 206, 345, 373, bluef, blue, "实体")
  labelbox(298, 373, 345, 373, bluef, blue, "实体")
  labelbox(611, 688, 345, 373, bluef, blue, "实体")
  labelbox(809, 919, 345, 373, greenf, green, "关系")
  labelbox(992, 1101, 345, 373, greenf, green, "关系")

  // ---------- 第一行弧线 ----------
  // 顶部 subject：R_B 左侧 → 顶部绕行 → E_VW 顶部
  arc(scurve((337, 115), (318, 40), (280, 12), (120, 12), (75, 30), n: 14) + bez((75, 30), (70, 70), (76, 138)))
  // 顶部 object：R_A 顶部 → 右行 → E_RR 顶部
  arc(((350, 63), (360, 36), (495, 36)) + bez((495, 36), (478, 60), (472, 140)))
  // 中左 subject：R_C 左侧 → E_VW 右侧
  arc(scurve((197, 157), (185, 130), (175, 138), (120, 140), (77, 143)))
  // 左下 subject：R_C 左侧 → E_VW 右侧（上一条路）
  arc(bez((199, 150), (145, 110), (77, 133)))
  // 右上 object：R_A 右侧 → E_Date 顶部
  arc(((405, 76), (520, 78), (590, 78)) + bez((590, 78), (780, 78), (855, 145)))
  // 第二个 object（x505–582）：R_B 右侧 → E_V
  arc(((445, 115), (470, 115), (505, 117), (560, 122), (640, 143)))

  // ---------- 第二行弧线 ----------
  // 长 object：Entity1（左）↔ R1 左侧
  arc(((209, 348), (230, 300)) + bez4((230, 300), (300, 258), (780, 258), (808, 345)))
  // object 2：Entity2 ↔ R1 左侧
  arc(((374, 347), (400, 310)) + bez4((400, 310), (500, 293), (700, 293), (809, 345)))
  // subject：BMW Entity 右侧 ← R1 左侧（经由 label）
  arc(((731, 330), (690, 330), (690, 340), (688, 355)))
  // subject：R1/R2 之间
  arc(((809, 345), (860, 315), (882, 318)) + bez4((882, 318), (930, 330), (980, 350), (990, 358)))
  // 右侧 object：R2 右侧 → 右缘
  arc(((1101, 358), (1120, 341), (1160, 320), (1196, 317)))

  // ---------- 标签文字 ----------
  draw.content(P(208, 12), text(size: 9.5pt)[subject], anchor: "center")
  draw.content(P(345, 36), text(size: 9.5pt)[object], anchor: "center")
  draw.content(P(632, 77), text(size: 9.5pt)[object], anchor: "center")
  draw.content(P(543, 117), text(size: 9.5pt)[object], anchor: "center")
  draw.content(P(188, 117), text(size: 9.5pt)[subject], anchor: "center")
  draw.content(P(139, 143), text(size: 9.5pt)[subject], anchor: "center")
  draw.content(P(508, 270), text(size: 9.5pt)[object], anchor: "center")
  draw.content(P(592, 294), text(size: 9.5pt)[object], anchor: "center")
  draw.content(P(840, 318), text(size: 9.5pt)[subject], anchor: "center")
  draw.content(P(749, 342), text(size: 9.5pt)[subject], anchor: "center")
  draw.content(P(1152, 342), text(size: 9.5pt)[object], anchor: "center")
})
