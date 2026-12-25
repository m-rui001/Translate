// 图 12.3 关键词集合表示为潜在主题组合的示意
// 原图 1150×967；三朵主题云（Currencies / Economy / Environment）、彩色箭头、文档图标与权重向量。
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1150
#let H = 967
#let wcm = 14.5
#let u = wcm / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let ink = luma(15)
#let blue = rgb("#6a94c8")
#let redc = rgb("#c85a55")
#let green = rgb("#78b86a")
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 11pt, lang: "en")
// 云朵：极坐标波浪轮廓（6 瓣）填充+描边
#let cloud(cx, cy, rx, ry, col, fill) = {
  let pts = range(0, 121).map(i => {
    let a = i / 120 * 2 * calc.pi
    let w = 1 + 0.10 * calc.cos(6 * a)
    (cx + rx * w * calc.cos(a), cy + ry * w * calc.sin(a))
  })
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: 1.2pt + col)
}
// 实心箭头（折线 + 三角箭头）
#let arrow(a, b, col, w: 3pt) = {
  let dx = b.at(0) - a.at(0)
  let dy = b.at(1) - a.at(1)
  let d = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / d
  let uy = dy / d
  let bx = b.at(0) - ux * 26
  let by = b.at(1) - uy * 26
  draw.line(P(a.at(0), a.at(1)), P(bx, by), stroke: w + col)
  let px = -uy * 12
  let py = ux * 12
  draw.line(P(bx + px, by + py), P(b.at(0), b.at(1)), P(bx - px, by - py), stroke: w + col, fill: col, close: true)
}
// 折角文档图标
#let doc(x0, y0, x1, y1, title, tcol) = {
  let fold = 62
  draw.line(P(x0, y0), P(x1 - fold, y0), P(x1, y0 + fold), P(x1, y1), P(x0, y1), close: true, fill: white, stroke: 1.3pt + ink)
  draw.line(P(x1 - fold, y0), P(x1 - fold, y0 + fold), P(x1, y0 + fold), stroke: 1.3pt + ink, fill: luma(235))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 - 18), text(size: 12pt, fill: tcol)[#title], anchor: "center")
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + 18), text(size: 12pt, fill: redc)[美国经济], anchor: "center")
}
// 彩色括号向量：[ 蓝, 红, 绿 ]
#let vec(x, vals) = {
  draw.content(P(x, 810), text(size: 14pt)[\[] + text(size: 14pt, fill: blue)[#vals.at(0)] + text(size: 14pt)[,] + text(size: 14pt, fill: redc)[#vals.at(1)] + text(size: 14pt)[,] + text(size: 14pt, fill: green)[#vals.at(2)] + text(size: 14pt)[\]], anchor: "center")
}
#canvas({
  draw.rect(P(0, H), P(W, 0), fill: white, stroke: none)
  // 主题云
  cloud(165, 115, 135, 95, blue, rgb("#d6e4f5"))
  draw.content(P(165, 115), text(size: 13pt)[货币], anchor: "center")
  cloud(590, 120, 140, 98, redc, rgb("#f5c9c6"))
  draw.content(P(590, 118), text(size: 13pt)[经济], anchor: "center")
  cloud(995, 105, 135, 95, green, rgb("#d3ebcd"))
  draw.content(P(995, 105), text(size: 13pt)[环境], anchor: "center")
  // 箭头
  arrow((160, 218), (160, 440), blue)
  arrow((238, 215), (430, 442), blue)
  arrow((488, 220), (300, 440), redc)
  arrow((565, 222), (590, 440), redc)
  arrow((650, 220), (855, 440), redc)
  arrow((990, 215), (990, 435), green)
  // 文档
  doc(85, 505, 290, 750, "美联储", blue)
  doc(395, 505, 600, 750, "通货膨胀", blue)
  // 省略号
  for k in range(3) { draw.circle(P(730 + 22 * k, 640), radius: 5 * u * 1cm, fill: ink, stroke: none) }
  doc(855, 505, 1060, 750, "气候", green)
  // 权重向量
  vec(160, ("0.35", "0.5", "0.05"))
  vec(475, ("0.45", "0.5", "0.05"))
  vec(960, ("0.05", "0.5", "0.45"))
  // 底部时间轴箭头
  draw.line(P(5, 880), P(1085, 880), P(1085, 862), P(1140, 896), P(1085, 930), P(1085, 912), P(5, 912), close: true, fill: white, stroke: 1.3pt + ink)
  draw.content(P(28, 945), text(size: 12pt)[2013], anchor: "west")
  draw.content(P(1095, 945), text(size: 12pt)[2014], anchor: "east")
})
