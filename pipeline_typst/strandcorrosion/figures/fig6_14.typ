// 图 6.14 试件详图（单位：mm）：梁长 1900，局部锈蚀段 1300，A-A、B-B 截面
#set page(width: 15cm, height: 5.5cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 5.5)

  // ---------- 梁立面 ----------
  let X = 1.00
  let W = 10.6
  let Y = 2.35
  let H = 1.2
  rect((X, Y), (X + W, Y + H), fill: luma(248), stroke: 0.7pt + ink)
  // 纵筋（上下各 2 根）
  line((X + 0.06, Y + H - 0.2), (X + W - 0.06, Y + H - 0.2), stroke: 0.9pt + ink)
  line((X + 0.06, Y + 0.2), (X + W - 0.06, Y + 0.2), stroke: 0.9pt + ink)
  // 箍筋
  for i in range(22) {
    let xx = X + 0.25 + i * (W - 0.5) / 21
    line((xx, Y + 0.08), (xx, Y + H - 0.08), stroke: 0.42pt + ink)
  }
  // 钢绞线（局部锈蚀段居中 1300）
  line((X - 0.25, Y + H * 0.42), (X + W, Y + H * 0.42), stroke: 0.9pt + ink, dash: "dashed")
  // 局部锈蚀段阴影
  rect((X + 1.65, Y + 0.06), (X + 1.65 + 7.3, Y + H - 0.06), fill: rgb("#f6d9c8"), stroke: (paint: red, thickness: 0.5pt, dash: "dashed"))
  // 截面 A-A、B-B 位置
  line((X + 1.65, Y - 0.3), (X + 1.65, Y + H + 0.3), stroke: (paint: ink, thickness: 0.6pt, dash: "dash-dotted"))
  lbl(X + 1.35, Y + H + 0.35, [A], size: 6.4pt)
  line((X + 8.95, Y - 0.3), (X + 8.95, Y + H + 0.3), stroke: (paint: ink, thickness: 0.6pt, dash: "dash-dotted"))
  lbl(X + 9.2, Y + H + 0.35, [B], size: 6.4pt)
  // 尺寸链：30 | 280 | 1300 | 40 | 250 = 1900
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.42pt + ink)
    line((x1, y - 0.08), (x1, y + 0.08), stroke: 0.42pt + ink)
    line((x2, y - 0.08), (x2, y + 0.08), stroke: 0.42pt + ink)
    lbl((x1 + x2) / 2, y + 0.14, txt, size: 5.6pt)
  }
  dim(X, X + 0.3, 1.55, [30])
  dim(X + 0.3, X + 1.65, 1.55, [280])
  dim(X + 1.65, X + 8.95, 1.55, [1300])
  dim(X + 8.95, X + 9.35, 1.55, [40])
  dim(X + 9.35, X + W, 1.55, [250])
  dim(X, X + W, 1.1, [1900])
  // 立面标注
  line((X + 3.5, Y + H - 0.2), (X + 3.1, Y + H + 0.72), stroke: 0.4pt + ink)
  lbl(X + 2.35, Y + H + 0.82, [φ10 变形钢筋], size: 5.6pt)
  line((X + 6.0, Y + 0.5), (X + 6.7, Y + H + 0.72), stroke: 0.4pt + ink)
  lbl(X + 6.75, Y + H + 0.82, [φ8\@160 箍筋], size: 5.6pt)
  line((X + 5.0, Y + H * 0.42), (X + 4.6, Y - 0.72), stroke: 0.4pt + ink)
  lbl(X + 3.6, Y - 0.85, [φ15.2 1×7 钢绞线], size: 5.6pt)
  line((X + 2.1, Y + 0.4), (X + 2.55, Y - 0.72), stroke: 0.4pt + ink)
  lbl(X + 1.2, Y - 0.85, [φ30 PVC 管], size: 5.6pt)

  // ---------- 截面 A-A ----------
  let sect(cx, cy, tag, w, h) = {
    rect((cx - w / 2, cy - h / 2), (cx + w / 2, cy + h / 2), fill: luma(248), stroke: 0.65pt + ink)
    rect((cx - w / 2 + 0.1, cy - h / 2 + 0.1), (cx + w / 2 - 0.1, cy + h / 2 - 0.1), fill: none, stroke: 0.5pt + ink)
    // 四角纵筋
    for (dx, dy) in ((-w / 2 + 0.25, h / 2 - 0.25), (w / 2 - 0.25, h / 2 - 0.25), (-w / 2 + 0.25, -h / 2 + 0.25), (w / 2 - 0.25, -h / 2 + 0.25)) {
      dot(cx + dx, cy + dy, r: 0.05, fill: ink)
    }
    // 中心钢绞线 + PVC 圆
    circle((cx, cy), radius: 0.32, fill: white, stroke: 0.55pt + ink)
    dot(cx, cy, r: 0.09, fill: ink)
    lbl(cx, cy - h / 2 - 0.28, tag, size: 6.4pt)
  }
  sect(12.65, 3.5, [A-A], 1.1, 1.35)
  // 尺寸 A-A：200×180
  line((12.65 - 0.55, 3.5 - 0.675 - 0.25), (12.65 + 0.55, 3.5 - 0.675 - 0.25), stroke: 0.4pt + ink)
  lbl(12.65, 3.5 - 0.675 - 0.45, [200], size: 5.6pt)
  line((12.65 - 0.55 - 0.25, 3.5 - 0.675), (12.65 - 0.55 - 0.25, 3.5 + 0.675), stroke: 0.4pt + ink)
  content((12.65 - 0.55 - 0.4, 3.5), anchor: "center", text(size: 5.6pt, trot([180])))

  sect(12.65, 1.15, [B-B], 0.95, 1.2)
  line((12.65 - 0.475, 1.15 - 0.6 - 0.25), (12.65 + 0.475, 1.15 - 0.6 - 0.25), stroke: 0.4pt + ink)
  lbl(12.65, 1.15 - 0.6 - 0.45, [180], size: 5.6pt)
  line((12.65 - 0.475 - 0.25, 1.15 - 0.6), (12.65 - 0.475 - 0.25, 1.15 + 0.6), stroke: 0.4pt + ink)
  content((12.65 - 0.475 - 0.4, 1.15), anchor: "center", text(size: 5.6pt, trot([160])))
  // A-A 引线
  lbl(14.0, 3.5, [A-A], size: 6pt)
  lbl(14.0, 1.15, [B-B], size: 6pt)
})
