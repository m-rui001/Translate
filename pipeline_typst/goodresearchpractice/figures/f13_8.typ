// 图 13.8  推断示意图：现实世界系统 → 数据 → 统计模型 → 样本/总体之间的推断循环
#set page(width: 15cm, height: 10.06cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 15
#let PXW = 1417
#let PXH = 950
#let u = W / PXW
#let P(x, y) = (x * u, -y * u)
#let fs(px) = px * u * 28.3465 * 1pt

#let c-fill = rgb(222, 237, 230)
#let c-line = rgb(90, 90, 90)
#let c-box = rgb(242, 242, 242)
#let c-frame = rgb(190, 190, 190)

#let oval(cx, cy, rx, ry, body, sz: 36) = {
  draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: c-fill, stroke: (paint: c-line, thickness: 1.0pt))
  draw.content(P(cx, cy), text(size: fs(sz))[#body])
}

#let arrow-head(tip, dir, col: black, len: 22, w: 13, thick: 1.5pt) = {
  let dx = dir.at(0)
  let dy = dir.at(1)
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  let px = -uy
  let py = ux
  draw.line(P(tip.at(0), tip.at(1)),
    P(tip.at(0) - ux * len + px * w, tip.at(1) - uy * len + py * w),
    P(tip.at(0) - ux * len - px * w, tip.at(1) - uy * len - py * w),
    close: true, fill: col, stroke: none)
}

#context canvas({
  import draw: *
  rect(P(0, 0), P(PXW, PXH), fill: white, stroke: none)

  // 顶部残留说明（原图左上）
  content(P(15, 20), anchor: "north-west", text(size: fs(30))[使用统计模型])

  // 两个浅灰圆角框
  rect(P(358, 2), P(1004, 255), fill: c-box, stroke: (paint: c-frame, thickness: 1.0pt), radius: 0.15)
  rect(P(355, 330), P(970, 865), fill: c-box, stroke: (paint: c-frame, thickness: 1.0pt), radius: 0.15)

  // 椭圆节点
  oval(560, 102, 145, 68, "研究的现实系统")
  oval(850, 168, 58, 28, "数据")
  oval(620, 640, 145, 155, "总体", sz: 38)
  oval(860, 680, 68, 30, "样本")

  // 上方实线曲箭头：现实世界 → 数据
  draw.bezier(P(660, 128), P(790, 160), P(730, 110), P(775, 140), stroke: (paint: black, thickness: 1.7pt))
  arrow-head((790, 160), (1, 0.6))
  // 数据 → 期望推断
  draw.bezier(P(895, 135), P(800, 44), P(920, 95), P(860, 48), stroke: (paint: black, thickness: 1.7pt))
  arrow-head((800, 44), (-1, 0))
  content(P(820, 55), text(size: fs(30), style: "italic")[期望推断])

  // 虚线：现实世界 → 总体；现实世界 → 样本
  draw.line(P(610, 165), P(620, 432), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 4pt)))
  arrow-head((620, 432), (0, 1))
  draw.bezier(P(648, 150), P(858, 652), P(770, 300), P(845, 450), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 4pt)))
  arrow-head((858, 652), (0, 1))
  content(P(650, 335), text(size: fs(30))[假定等价])
  // 虚线：数据 → 样本
  draw.bezier(P(852, 198), P(862, 650), P(860, 340), P(868, 520), stroke: (paint: black, thickness: 1.4pt, dash: (7pt, 4pt)))
  arrow-head((862, 650), (0, 1))

  // 样本 → 总体：Inference 曲箭头
  draw.bezier(P(822, 712), P(684, 812), P(760, 790), P(705, 825), stroke: (paint: black, thickness: 1.7pt))
  arrow-head((684, 812), (-1, -0.1))
  content(P(830, 815), text(size: fs(30), style: "italic")[推断])
  // 总体 → 样本：Sampling 曲箭头
  draw.bezier(P(685, 530), P(790, 668), P(760, 515), P(815, 600), stroke: (paint: black, thickness: 1.7pt))
  arrow-head((790, 668), (-1, 0.7))
  content(P(755, 505), text(size: fs(30), style: "italic")[抽样])

  // 右侧大虚线曲箭头：总体 → 期望推断
  draw.bezier(P(720, 800), P(945, 88), P(1000, 720), P(985, 250), stroke: (paint: black, thickness: 1.5pt, dash: (8pt, 5pt)))
  arrow-head((945, 88), (-0.3, -1))
  content(P(1010, 350), anchor: "north-west", text(size: fs(30))[假定相关])

  // 底部标题
  content(P(750, 895), text(size: fs(42))[统计模型])
})
