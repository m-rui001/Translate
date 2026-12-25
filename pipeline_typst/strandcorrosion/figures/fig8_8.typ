// 图 8.8 PD 组灌浆条件（单位：cm）：全灌浆区 0~90 与未灌浆区 90~180，A-A / B-B 截面
#set page(width: 15.0cm, height: 3.0cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.0)
  let X = 0.8
  let W = 10.4
  let Y = 1.35
  let H = 0.9
  // 梁轮廓
  rect((X, Y), (X + W, Y + H), fill: white, stroke: 0.55pt + ink)
  // 全灌浆区（左半跨）绿色
  rect((X + 0.02, Y + 0.02), (X + W / 2, Y + H - 0.02), fill: rgb("#b8dfc4"), stroke: none)
  rect((X, Y), (X + W, Y + H), stroke: 0.55pt + ink, fill: none)
  // 顶部钢筋与底部钢绞线
  line((X, Y + H - 0.14), (X + W, Y + H - 0.14), stroke: 0.55pt + ink)
  line((X, Y + H * 0.42), (X + W, Y + H * 0.42), stroke: 1.4pt + luma(170))
  line((X, Y + H * 0.42), (X + W, Y + H * 0.42), stroke: 0.55pt + ink)
  // 箍筋
  for i in range(11) {
    let xx = X + 0.25 + i * (W - 0.5) / 10
    line((xx, Y + 0.05), (xx, Y + H - 0.05), stroke: 0.35pt + luma(160))
  }
  // 端部锚具
  for xx in (X - 0.25, X + W) {
    rect((xx, Y + H * 0.42 - 0.1), (xx + 0.25, Y + H * 0.42 + 0.1), fill: luma(180), stroke: 0.45pt + ink)
  }
  // 标注：全灌浆区 / 未灌浆区
  lbl(X + W * 0.24, Y + H + 0.35, [全灌浆区], size: 6.4pt)
  lbl(X + W * 0.75, Y + H + 0.35, [未灌浆区], size: 6.4pt)
  line((X + W * 0.5, Y + H + 0.1), (X + W * 0.5, Y + H + 0.25), stroke: 0.45pt + ink)
  // 观测截面
  for (pos, s) in ((0.12, "A"), (0.82, "B")) {
    line((X + pos * W, Y - 0.15), (X + pos * W, Y + H + 0.15), stroke: (paint: ink, thickness: 0.45pt, dash: "dash-dotted"))
    lbl(X + pos * W, Y + H + 0.45, [s], size: 5.8pt)
    lbl(X + pos * W, Y - 0.32, [s], size: 5.8pt)
  }
  // 长度尺寸 90 | 90
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.4pt + ink)
    line((x1, y - 0.07), (x1, y + 0.07), stroke: 0.4pt + ink)
    line((x2, y - 0.07), (x2, y + 0.07), stroke: 0.4pt + ink)
    lbl((x1 + x2) / 2, y + 0.12, txt, size: 5.6pt)
  }
  dim(X, X + W / 2, 0.55, [90])
  dim(X + W / 2, X + W, 0.55, [90])
  // 右侧截面 A-A / B-B
  for (cx, tag, y0) in ((12.35, "A-A", Y + 0.05), (13.95, "B-B", Y + 0.05)) {
    rect((cx - 0.33, y0), (cx + 0.33, y0 + 0.85), fill: white, stroke: 0.55pt + ink)
    rect((cx - 0.25, y0 + 0.08), (cx + 0.25, y0 + 0.77), fill: none, stroke: 0.45pt + ink)
    dot(cx - 0.15, y0 + 0.68, r: 0.035, fill: ink)
    dot(cx + 0.15, y0 + 0.68, r: 0.035, fill: ink)
    dot(cx - 0.15, y0 + 0.15, r: 0.03, fill: ink)
    dot(cx + 0.15, y0 + 0.15, r: 0.03, fill: ink)
    circle((cx, y0 + 0.32), radius: 0.11, fill: white, stroke: 0.45pt + ink)
    dot(cx, y0 + 0.32, r: 0.04, fill: ink)
    lbl(cx, y0 - 0.25, [tag], size: 6pt)
  }
  lbl(12.35, Y + H + 0.45, [150], size: 5.4pt)
  content((11.75, Y + 0.5), anchor: "center", text(size: 5.2pt, trot([220])))
})
