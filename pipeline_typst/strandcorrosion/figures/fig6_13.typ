// 图 6.13 锈蚀 PC 梁单元离散示意图（沿梁长分段 + 节点锈胀压力）
#set page(width: 15.5cm, height: 4.91cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 6.8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15.5, 4.91)

  // ---------- 梁纵向离散 ----------
  let X = 0.65
  let W = 10.0
  let Y = 2.35
  let H = 1.25
  rect((X, Y), (X + W, Y + H), fill: luma(248), stroke: 0.7pt + ink)
  // 梁单元分段
  for i in range(1, 6) {
    let xx = X + i * W / 6
    line((xx, Y), (xx, Y + H), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  }
  // 钢绞线
  line((X - 0.35, Y + H * 0.42), (X + W - 0.1, Y + H * 0.42), stroke: 1.0pt + ink)
  // 下方节点压力（红色箭头）
  for i in range(6) {
    let xx = X + (i + 0.5) * W / 6
    arrow((xx, Y - 0.55), (xx, Y + 0.1), col: red, th: 0.65pt)
    lbl(xx, Y - 0.72, [$p_"i"$], size: 5.6pt, style: "italic")
  }
  // 单元编号
  for i in range(6) {
    let xx = X + (i + 0.5) * W / 6
    lbl(xx, Y + H + 0.2, [单元 #(i + 1)], size: 5.6pt)
  }
  // 节点效果（缩进）
  lbl(X + 0.5, Y + H + 0.72, [$f_(p 1) = f_(p 0) - Δ f_(p 1)$], size: 5.8pt)
  lbl(X + 2.0, Y + H + 0.72, [$f_(p 2) = f_(p 1) - Δ f_(p 2)$], size: 5.8pt)
  lbl(X + 3.7, Y + H + 0.72, [$f_(p i) = f_(p i - 1) - Δ f_(p i)$], size: 5.8pt)
  lbl(X + 5.2, Y + H + 0.72, [$f_(p n) = f_(p n - 1) - Δ f_(p n)$], size: 5.8pt)
  // 节点舱与 Δl
  for i in range(5) {
    let xx = X + (i + 1) * W / 6
    line((xx, Y - 1.15), (xx, Y - 0.82), stroke: 0.5pt + ink)
  }
  lbl(X + W / 6, Y - 1.3, [$Δ l$], size: 6pt, style: "italic")
  // 支座与锚固
  poly(((X + 0.35, Y - 0.45), (X + 0.9, Y - 0.45), (X + 0.625, Y)), fill: luma(210), col: ink, th: 0.55pt, close: true)
  lbl(X + 0.3, Y - 0.72, [支座], size: 5.6pt)
  rect((X - 0.55, Y + H * 0.42 - 0.1), (X - 0.35, Y + H * 0.42 + 0.1), fill: ink, stroke: none)
  lbl(X + 6.8, 0.55, [锈蚀梁单元离散（n 个单元）], size: 6.6pt)
  // 安全
})
