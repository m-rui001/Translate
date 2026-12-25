// =====================================================================
// 图 16.3 —— 国家为受到条约法律约束可以遵循的步骤
// 原图：figures/fig16.3.jpg（1345×544 px，书内中文版）
// 顶部“国家同意受约束”→ 批准 / 加入 两条路径 → 各自两个说明框 →
// 底部汇合为“同等法律效力”。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let px-w = 1345
#let px-h = 544
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-blue = rgb("#b4c7e0")
#let c-box = rgb("#e3e9f0")
#let c-line = rgb("#3f5f8a")
#let c-ink = rgb("#222222")

#let tcblock(cx, y0, lines, dy: 26, sz: 10.5pt) = {
  for i in range(lines.len()) {
    draw.content(P(cx, y0 + i * dy), anchor: "center", text(size: sz, fill: c-ink, lines.at(i)))
  }
}
#let line2(pts) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: (paint: c-line, thickness: 2.2pt))
#let obox(x1, y1, x2, y2, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: c-box, stroke: (paint: c-line, thickness: 1.4pt))
  tcblock((x1 + x2) / 2, (y1 + y2) / 2 - 24, lines, dy: 25, sz: 11pt)
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // 顶部标题与分支线
  draw.content(P(672, 22), anchor: "center", text(size: 12pt, fill: c-ink)[国家同意受约束])
  line2(((672, 34), (672, 66), (421, 66), (421, 96)))
  line2(((672, 66), (886, 66), (886, 96)))

  // 两个椭圆
  draw.circle(P(421, 142), radius: (L(146), L(47)), fill: c-blue, stroke: (paint: c-line, thickness: 1.4pt))
  draw.content(P(421, 142), anchor: "center", text(size: 13pt, fill: c-ink)[批准])
  draw.circle(P(886, 142), radius: (L(146), L(47)), fill: c-blue, stroke: (paint: c-line, thickness: 1.4pt))
  draw.content(P(886, 142), anchor: "center", text(size: 13pt, fill: c-ink)[加入])

  // 左侧分支与两个框
  line2(((305, 160), (305, 402)))
  line2(((305, 232), (334, 232)))
  line2(((305, 378), (334, 378)))
  obox(334, 186, 598, 278, ([仅进行谈判的国家], [并签署了条约], [可以批准它]))
  obox(334, 322, 598, 412, ([允许国内政治], [首先的要求], [遇见]))
  // 右侧分支与两个框
  line2(((768, 160), (768, 402)))
  line2(((768, 232), (797, 232)))
  line2(((768, 378), (797, 378)))
  obox(797, 186, 1060, 278, ([非签署方可以加入], [通过“加入”]))
  obox(797, 322, 1060, 412, ([通常发生在], [条约已签订], [生效]))

  // 底部汇合
  line2(((555, 412), (555, 444), (842, 444), (842, 412)))
  line2(((700, 444), (700, 488)))
  draw.content(P(672, 512), anchor: "center", text(size: 12pt, fill: c-ink)[同等法律效力])
})
