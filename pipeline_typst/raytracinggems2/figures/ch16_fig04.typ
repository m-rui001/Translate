// ============================================================
// 图 16-4：BLAS 内的包围盒层次：左为若干三角形及其包围盒，
// 右为对应 BVH 树（叶子 0–6）。坐标沿用原图 849×277 像素。
// ============================================================
#set page(width: 849pt, height: 277pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 15pt)
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(160, 196, 40)
#let purple = rgb(150, 110, 190)
#let tri-fill = rgb(200, 200, 200)

// 画一个灰色三角形 + 编号
#let tri(pts, label, lx, ly) = {
  let pp = ()
  for q in pts { pp += (P(q.at(0), q.at(1)),) }
  draw.line(..pp, close: true, fill: tri-fill, stroke: 1pt + black)
  draw.content(P(lx, ly), anchor: "center", text(size: 15pt)[#label])
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 277), fill: white, stroke: none)

  // ---------- 左：几何 + 包围盒 ----------
  // 外层绿色大盒
  draw.rect(P(18, 26), P(452, 238), stroke: 1.8pt + green, fill: none)
  // 左上紫色盒
  draw.rect(P(30, 36), P(196, 176), stroke: 1.6pt + purple, fill: none)
  tri(((48, 60), (146, 42), (110, 112)), 0, 115, 62)
  tri(((112, 118), (182, 92), (120, 166)), 4, 146, 124)
  tri(((38, 140), (96, 130), (72, 170)), 5, 62, 160)
  // 中间盒
  draw.rect(P(204, 36), P(330, 112), stroke: 1.6pt + purple, fill: none)
  tri(((216, 52), (280, 40), (242, 98)), 3, 252, 62)
  tri(((250, 70), (320, 88), (268, 106)), 6, 286, 100)
  // 右侧盒
  draw.rect(P(336, 30), P(442, 210), stroke: 1.6pt + purple, fill: none)
  tri(((352, 44), (430, 44), (410, 112)), 1, 392, 62)
  tri(((360, 116), (430, 110), (392, 190)), 2, 394, 150)

  // ---------- 右：BVH 树 ----------
  // 根节点（绿色）
  draw.rect(P(690, 14), P(724, 44), stroke: 1.6pt + green, fill: none)
  // 四个紫色内部节点
  let nodes = ((575, 96), (640, 96), (725, 96), (800, 96))
  for (x, y) in nodes {
    draw.rect(P(x, y), P(x + 30, y + 32), stroke: 1.6pt + purple, fill: none)
  }
  // 树边
  draw.line(P(707, 44), P(590, 96), stroke: 1.2pt + black)
  draw.line(P(707, 44), P(655, 96), stroke: 1.2pt + black)
  draw.line(P(707, 44), P(740, 96), stroke: 1.2pt + black)
  draw.line(P(707, 44), P(815, 96), stroke: 1.2pt + black)
  // 叶子三角形与编号
  let leaves = (
    (520, 168, 0, 540, 196, 0), (548, 168, 4, 568, 196, 4),
    (600, 168, 1, 616, 196, 1), (628, 168, 2, 644, 196, 2),
    (690, 168, 5, 706, 196, 5), (718, 168, 6, 734, 196, 6),
    (778, 168, 3, 794, 196, 3),
  )
  for (x, y, lab, lx, ly, _) in leaves {
    let pp = ((P(x, y + 26), P(x + 12, y), P(x + 24, y + 20)))
    draw.line(..pp, close: true, fill: tri-fill, stroke: 1pt + black)
    draw.content(P(lx, ly + 10), anchor: "center", text(size: 15pt)[#lab])
  }
  // 内部节点到叶子连线
  for (nx, sx0, sx1) in ((590, 520, 548), (655, 600, 628), (740, 690, 718), (815, 778, 794)) {
    draw.line(P(nx, 128), P(sx0 + 12, 168), stroke: 1.1pt + black)
    draw.line(P(nx, 128), P(sx1 + 12, 168), stroke: 1.1pt + black)
  }

  draw.line(P(14, 260), P(836, 260), stroke: 4pt + rgb(0, 71, 49))
})
