// 图 3.1 试验梁配筋构造示意图（高强钢筋预应力混凝土梁，含截面配筋）
#set page(width: 16cm, height: 5.87cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.6pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(16, 5.87)

  // ---------- 梁纵剖面（拉筋 / 预应力度力筋 + 箍筋） ----------
  let beam(x, y, w, h, stirrup-start: 0.0) = {
    rect((x, y), (x + w, y + h), fill: luma(245), stroke: 0.7pt + ink)
    // 上、下纵向普通钢筋
    line((x + 0.15, y + h * 0.86), (x + w - 0.15, y + h * 0.86), stroke: 1.0pt + ink)
    line((x + 0.15, y + h * 0.14), (x + w - 0.15, y + h * 0.14), stroke: 1.0pt + ink)
    // 箍筋
    let n = 15
    for i in range(n) {
      let xx = x + 0.35 + i * (w - 0.7) / (n - 1)
      line((xx, y + h * 0.12), (xx, y + h * 0.88), stroke: 0.55pt + ink)
    }
    // 预应力钢绞线（虚线）
    line((x - 0.35, y + h * 0.3), (x + w - 0.1, y + h * 0.3), stroke: 0.7pt + ink, dash: "dashed")
  }
  // 下标符号用内联文字近似（避免字体缺字）

  // 公共尺寸标注
  let dim(x1, x2, y, txt) = {
    line((x1, y), (x2, y), stroke: 0.5pt + ink)
    line((x1, y - 0.1), (x1, y + 0.1), stroke: 0.5pt + ink)
    line((x2, y - 0.1), (x2, y + 0.1), stroke: 0.5pt + ink)
    lbl((x1 + x2) / 2, y + 0.24, txt, size: 7pt)
  }

  // ---------- (a) ----------------------------------------------
  let X = 0.85
  let W = 10.4
  // 0~600 / 600~1200 两段梁（断线表示截断）
  rect((X, 4.2), (X + W, 5.42), fill: luma(246), stroke: 0.7pt + ink)
  // 内部箍筋
  for i in range(16) {
    let xx = X + 0.35 + i * (W - 0.7) / 15
    line((xx, 4.26), (xx, 5.36), stroke: 0.55pt + ink)
  }
  // 上/下纵向筋
  line((X + 0.1, 4.45), (X + W - 0.1, 4.45), stroke: 1.0pt + ink)
  line((X + 0.1, 5.05), (X + W - 0.1, 5.05), stroke: 1.0pt + ink)
  // 钢绞线
  line((X - 0.3, 4.72), (X + W - 0.05, 4.72), stroke: 0.7pt + ink, dash: "dashed")
  // 左端锚具
  rect((X - 0.78, 4.56), (X - 0.62, 4.88), fill: ink, stroke: none)
  rect((X - 0.62, 4.62), (X - 0.48, 4.82), fill: ink, stroke: none)
  // 左端力筋标签（PVC 套管/钢绞线引出）
  line((X - 0.78, 4.72), (X - 1.15, 4.72), stroke: 0.6pt + ink)
  // 试件分段标注 A、B、C、D
  for (i, s) in ("A", "B", "C", "D").enumerate() {
    let xx = X + 0.35 + (i * 3 + 0.5) * (W - 0.7) / 15
    lbl(xx, 5.12, s, size: 6.6pt)
  }
  // 尺寸：600+600，以及 7×75? 水平
  dim(X, X + W / 2, 4.02, [600])
  dim(X + W / 2, X + W, 4.02, [600])
  dim(X, X + W, 3.62, [1200])
  // 截面高度与保护层
  line((X - 0.28, 4.2), (X - 0.28, 5.42), stroke: 0.45pt + ink)
  lbl(X - 0.5, 4.8, [220], size: 6.2pt)
  // 引线标签
  line((X + 1.6, 4.45), (X + 1.2, 3.28), stroke: 0.45pt + ink)
  lbl(X + 0.5, 3.18, [纵向钢筋], size: 6.4pt)
  line((X + 6.0, 4.72), (X + 6.5, 3.28), stroke: 0.45pt + ink)
  lbl(X + 7.1, 3.18, [预应力筋], size: 6.4pt)
  line((X + 9.4, 4.4), (X + 9.9, 3.28), stroke: 0.45pt + ink)
  lbl(X + 10.1, 3.18, [PVC 套管], size: 6.4pt)
  lbl(4.2, 2.72, [(a)], size: 10pt)
  lbl(4.2, 2.38, [后张法], size: 7.4pt)

  // ---------- (b) ----------------------------------------------
  rect((X, 1.25), (X + W, 2.42), fill: luma(246), stroke: 0.7pt + ink)
  for i in range(16) {
    let xx = X + 0.35 + i * (W - 0.7) / 15
    line((xx, 1.31), (xx, 2.36), stroke: 0.55pt + ink)
  }
  line((X + 0.1, 1.48), (X + W - 0.1, 1.48), stroke: 1.0pt + ink)
  line((X + 0.1, 2.1), (X + W - 0.1, 2.1), stroke: 1.0pt + ink)
  line((X - 0.3, 1.75), (X + W - 0.05, 1.75), stroke: 0.7pt + ink, dash: "dashed")
  for (i, s) in ("A", "B", "C", "D").enumerate() {
    let xx = X + 0.35 + (i * 3 + 0.5) * (W - 0.7) / 15
    lbl(xx, 2.16, s, size: 6.6pt)
  }
  dim(X, X + W / 2, 1.08, [600])
  dim(X + W / 2, X + W, 1.08, [600])
  dim(X, X + W, 0.68, [1200])
  line((X - 0.78, 1.75), (X - 1.15, 1.75), stroke: 0.6pt + ink)
  line((X + 6.0, 1.75), (X + 6.5, 0.32), stroke: 0.45pt + ink)
  lbl(X + 7.1, 0.24, [预应力筋], size: 6.4pt)
  line((X + 9.4, 2.02), (X + 9.9, 0.32), stroke: 0.45pt + ink)
  lbl(X + 10.1, 0.24, [PVC 套管], size: 6.4pt)
  lbl(4.2, 0.0, [(b)], size: 10pt)

  // ---------- 右侧截面配筋图（(a) 上截面 / (b) 下截面） ----------
  let section(cx, cy) = {
    let w = 1.05
    let h = 1.35
    rect((cx - w / 2, cy - h / 2), (cx + w / 2, cy + h / 2), fill: luma(246), stroke: 0.7pt + ink)
    // 箍筋矩形
    rect((cx - w / 2 + 0.12, cy - h / 2 + 0.12), (cx + w / 2 - 0.12, cy + h / 2 - 0.12), fill: none, stroke: 0.7pt + ink)
    // 上部 2 根普通钢筋
    dot(cx - 0.25, cy + h / 2 - 0.28, r: 0.055, fill: ink)
    dot(cx + 0.25, cy + h / 2 - 0.28, r: 0.055, fill: ink)
    // 下部 2 根普通钢筋
    dot(cx - 0.25, cy - h / 2 + 0.28, r: 0.055, fill: ink)
    dot(cx + 0.25, cy - h / 2 + 0.28, r: 0.055, fill: ink)
    // 中部钢绞线
    dot(cx, cy - 0.05, r: 0.075, fill: ink)
    // 箍筋弯钩
    line((cx - w / 2 + 0.12, cy + h / 2 - 0.05), (cx + w / 2 - 0.12, cy + h / 2 - 0.05), stroke: 0.5pt + ink)
    line((cx - w / 2 + 0.12, cy - h / 2 + 0.05), (cx + w / 2 - 0.12, cy - h / 2 + 0.05), stroke: 0.5pt + ink)
    // 引线
    line((cx + 0.38, cy + 0.38), (cx + 1.35, cy + 0.62), stroke: 0.45pt + ink)
    line((cx + 0.38, cy + 0.18), (cx + 1.35, cy + 0.34), stroke: 0.45pt + ink)
    line((cx + 0.12, cy - 0.05), (cx + 1.35, cy + 0.06), stroke: 0.45pt + ink)
    line((cx + 0.38, cy - 0.32), (cx + 1.35, cy - 0.28), stroke: 0.45pt + ink)
    lbl(cx + 1.45, cy + 0.66, [加劲钢板], anchor: "west", size: 6.5pt)
    lbl(cx + 1.45, cy + 0.38, [箍筋], anchor: "west", size: 6.5pt)
    lbl(cx + 1.45, cy + 0.10, [预应力筋], anchor: "west", size: 6.5pt)
    lbl(cx + 1.45, cy - 0.24, [纵向钢筋], anchor: "west", size: 6.5pt)
  }
  section(12.15, 4.83)
  section(12.15, 1.84)
})
