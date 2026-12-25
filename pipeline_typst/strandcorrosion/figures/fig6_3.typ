// 图 6.3 截面应变分布（预应力混凝土梁正截面应力—应变协调关系）
#set page(width: 10.5cm, height: 6.32cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(10.5, 6.32)

  // ---------- 截面 ----------
  let x0 = 0.8
  let y0 = 0.75
  let w = 2.65
  let h = 4.75
  rect((x0, y0), (x0 + w, y0 + h), fill: luma(247), stroke: 0.9pt + ink)
  // 受压区（顶部灰色阴影）
  rect((x0, y0 + h - 1.15), (x0 + w, y0 + h), fill: luma(200), stroke: none)
  // 箍筋轮廓
  rect((x0 + 0.12, y0 + 0.12), (x0 + w - 0.12, y0 + h - 0.12), fill: none, stroke: 0.5pt + ink)
  // 上部受压钢筋 A's
  dot(x0 + 0.45, y0 + h - 0.55, r: 0.08, fill: ink)
  dot(x0 + w - 0.45, y0 + h - 0.55, r: 0.08, fill: ink)
  // 下部受拉钢筋 As
  for xx in (0.42, 0.8, 1.85, 2.23) {
    dot(x0 + xx, y0 + 0.38, r: 0.06, fill: ink)
  }
  // 预应力钢绞线 A_p
  dot(x0 + w / 2, y0 + 1.15, r: 0.085, fill: ink)
  // 中性轴（水平虚线）
  let yna = y0 + 2.75
  line((x0 - 0.3, yna), (x0 + w + 0.35, yna), stroke: (paint: ink, thickness: 0.6pt, dash: "dashed"))
  lbl(x0 + 0.55, yna - 0.22, [中性轴], size: 6.6pt)
  // 受压区文字
  lbl(x0 + 0.65, y0 + h - 0.3, [$A'_s$], size: 7.6pt, style: "italic")
  lbl(x0 + w / 2, y0 + h - 0.92, [受压区], size: 6.6pt)
  lbl(x0 + w / 2, y0 + 1.55, [$A_p$], size: 7.6pt, style: "italic")
  lbl(x0 + w / 2, y0 + 0.92, [受拉区], size: 6.6pt)
  lbl(x0 + w / 2, y0 + 0.58, [$A_s$], size: 7.6pt, style: "italic")

  // 截面高度 h 与中和轴高度 h_x 尺寸线
  line((x0 - 0.5, y0), (x0 - 0.5, y0 + h), stroke: 0.55pt + ink)
  line((x0 - 0.58, y0), (x0 - 0.42, y0), stroke: 0.55pt + ink)
  line((x0 - 0.58, y0 + h), (x0 - 0.42, y0 + h), stroke: 0.55pt + ink)
  content((x0 - 0.68, y0 + h / 2), anchor: "center", text(size: 7.6pt, style: "italic", trot([$h$])))
  line((x0 + w + 0.25, y0 + h), (x0 + w + 0.25, yna), stroke: 0.55pt + ink)
  line((x0 + w + 0.17, y0 + h), (x0 + w + 0.33, y0 + h), stroke: 0.55pt + ink)
  line((x0 + w + 0.17, yna), (x0 + w + 0.33, yna), stroke: 0.55pt + ink)
  content((x0 + w + 0.42, (y0 + h + yna) / 2), anchor: "center", text(size: 7.6pt, style: "italic", trot([$h_x$])))

  // ---------- 右侧应变分布 ----------
  let xb = 5.7
  // 应变图：三角形，顶部最大压应变，底部拉应变
  let ytop = y0 + h
  let ybot = y0 + 0.15
  let xna = xb + 0.95
  // 压应变（左侧负）与拉应变（右侧正）
  let xca = xb + 0.35
  let xta = xb + 2.35
  // 应变三角形：顶压应变点 (xca, ytop)，底部拉应变点 (xta, ybot)，中性轴交点 (xna, yna)
  line((xna, ytop), (xca, ytop), stroke: 0.9pt + ink)
  line((xca, ytop), (xna, yna), (xta, ybot), (xna, ybot), stroke: 0.8pt + ink)
  // 竖轴
  line((xna, ytop + 0.25), (xna, ybot - 0.25), stroke: 0.55pt + ink)
  // 压应变标注
  lbl(xca - 0.28, ytop + 0.15, [$ε'_(c s, i)$], size: 7.4pt, style: "italic")
  // 中性轴处
  lbl(xna + 0.12, yna + 0.32, [$ε_(c p, i)$], size: 7.4pt, style: "italic")
  // 受拉钢筋应变
  line((xna, y0 + 0.38), (xb + 2.05, y0 + 0.38), stroke: 0.5pt + ink)
  lbl(xb + 2.55, y0 + 0.32, [$ε_(s, i)$], size: 7.4pt, style: "italic")
  line((xna, yna), (xta, ybot), stroke: 0.8pt + ink)
  // 底部拉应变
  lbl(xta + 0.12, ybot - 0.1, [$ε_(c p, i)$], size: 7.4pt, style: "italic")
})
