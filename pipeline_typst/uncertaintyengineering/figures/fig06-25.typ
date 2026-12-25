// =====================================================================
// 图 6.25 —— 意外系统诊断/影响评估与报告流程图
// 原图：figures/fig06-25.png（1000×330）
// 说明：方框 + 箭头；文字为原图中文。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1000
#let H = 330
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let arr(a, b, t: 1pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.45),
)
#let box(x0, y0, x1, y1, lines, size: 15pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(1pt, black))
  let n = lines.len()
  let lh = size / 1pt * 1.35
  for (i, s) in lines.enumerate() {
    draw.content(P((x0 + x1) / 2, (y0 + y1) / 2 + (i - (n - 1) / 2) * lh), text(size: size, lang: "zh", region: "cn")[#s], anchor: "center", padding: 0pt)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 方框
  box(8, 70, 156, 164, ([意外], [系统], [诊断]))
  box(200, 16, 356, 64, ([忽略],))
  box(168, 204, 312, 272, ([识别], [可能?]))
  box(388, 204, 518, 272, ([关键], [影响?]))
  box(580, 130, 736, 178, ([报告给 Y],))
  box(665, 222, 814, 270, ([报告给 X],))
  box(582, 286, 665, 326, ([报警],))  // 下方报警位置更靠右
  box(846, 222, 982, 270, ([报警],))

  // 箭头
  arr((156, 106), (200, 42))
  arr((156, 134), (168, 224))
  arr((312, 238), (388, 238))
  arr((518, 238), (580, 156))
  arr((518, 238), (665, 242))
  arr((518, 238), (640, 290))
  arr((814, 246), (846, 246))
})
