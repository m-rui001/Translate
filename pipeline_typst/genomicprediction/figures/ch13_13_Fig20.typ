// 图 13.20：基因型独热编码输入的 CNN 示意图
#import "../fig_common.typ": *
#let W = 1384
#let H = 788
#let u = 16.0 / W
#let P(x, y) = (x * u, -y * u)
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let o = rgb("#f8cbad")
  let b = rgb("#bdd7ee")
  let g = rgb("#c6e0b4")
  let y = rgb("#ffd966")
  // 上：3×3 独热矩阵
  cgridmat(P, 20, 20, 92, 78, ((1, 0, 0), (0, 1, 0), (0, 0, 1)), ((o, o, o), (o, o, o), (o, o, o)), size: 18pt)
  // 下：7×3 独热矩阵
  let m2 = ((1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 0, 0), (0, 1, 0), (0, 0, 1), (1, 0, 0))
  let c2 = range(7).map(i => (o, o, o))
  cgridmat(P, 20, 340, 92, 58, m2, c2, size: 16pt)
  // 标签 A/a/Aa 等
  draw.content(P(70, 600), text(font: sans-font, size: 15pt, "独热编码基因型"), anchor: "center", padding: 0pt)
  // 箭头链
  block-arrow(P, 330, 250, 440, 50, fill: black)
  block-arrow(P, 330, 520, 440, 50, fill: black)
  // 卷积块
  let box(x, y1, y2, lines, fill: rgb("#e8eef7")) = {
    rrect(P, x, y1, x + 180, y2, fill: fill, stroke: black, w: 1.4pt, r: 0.08)
    ctext-lines(P, x + 90, (y1 + y2) / 2 - (lines.len() - 1) * 14, lines, size: 14pt, lh: 28, font: ("Arial",))
  }
  box(450, 160, 330, ("二维卷积",))
  box(450, 430, 600, ("二维卷积",))
  box(680, 260, 430, ("展平",))
  box(900, 230, 400, ("全", "连接"))
  box(1100, 240, 390, ("输出",))
  arrow(P, 630, 245, 675, 310, w: 1.8pt, size: 7pt)
  arrow(P, 630, 515, 675, 400, w: 1.8pt, size: 7pt)
  arrow(P, 860, 345, 895, 320, w: 1.8pt, size: 7pt)
  arrow(P, 1080, 315, 1095, 315, w: 1.8pt, size: 7pt)
  // 底部输入说明
  draw.content(P(70, 720), text(font: sans-font, size: 16pt, "基因型矩阵（n × 3）"), anchor: "center", padding: 0pt)
})
