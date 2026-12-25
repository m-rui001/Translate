// 图 4.1 拉拔试件与加载装置：a 试件示意；b 试件照片（灰阶示意近似）；c 加载架示意
#set page(width: 15cm, height: 5.58cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 7.4pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 5.58)

  // ---------- (a) 拉拔试件示意 ----------
  // 反力架/传力柱
  let x0 = 0.4
  let y0 = 2.9
  // 顶部横梁与两侧立柱（门式架）
  rect((x0, y0 + 1.65), (x0 + 5.2, y0 + 1.95), fill: luma(220), stroke: 0.7pt + ink)
  rect((x0 + 0.35, y0 - 0.1), (x0 + 0.68, y0 + 1.65), fill: luma(220), stroke: 0.7pt + ink)
  rect((x0 + 4.55, y0 - 0.1), (x0 + 4.88, y0 + 1.65), fill: luma(220), stroke: 0.7pt + ink)
  // 混凝土试件块（居中）
  rect((x0 + 1.35, y0 + 0.1), (x0 + 3.85, y0 + 1.5), fill: luma(242), stroke: 0.7pt + ink)
  for i in range(16) {
    dot(x0 + 1.55 + calc.rem(i * 0.53, 2.1), y0 + 0.32 + calc.rem(i * 0.41, 1.0), r: 0.025, fill: luma(90))
  }
  // 中心钢绞线穿过试件，上端伸出
  line((x0 + 2.6, y0 + 2.75), (x0 + 2.6, y0 - 0.35), stroke: 1.0pt + ink, dash: "dashed")
  // 上端夹持/千斤顶与荷载
  rect((x0 + 2.35, y0 + 1.98), (x0 + 2.85, y0 + 2.42), fill: luma(190), stroke: 0.6pt + ink)
  arrow((x0 + 2.6, y0 + 2.95), (x0 + 2.6, y0 + 2.45), th: 0.85pt)
  lbl(x0 + 2.65, y0 + 3.08, [$P$], size: 9pt, style: "italic")
  // 底部支座与锚固
  rect((x0 + 1.25, y0 - 0.5), (x0 + 3.95, y0 - 0.32), fill: luma(215), stroke: 0.6pt + ink)
  // 引线标注
  line((x0 + 1.4, y0 + 0.9), (x0 + 0.55, y0 + 0.42), stroke: 0.4pt + ink)
  lbl(x0 + 0.1, y0 + 0.25, [试件], anchor: "west", size: 6.8pt)
  line((x0 + 2.6, y0 + 2.2), (x0 + 3.9, y0 + 2.3), stroke: 0.4pt + ink)
  lbl(x0 + 3.95, y0 + 2.3, [钢绞线], anchor: "west", size: 6.8pt)
  lbl(x0 + 2.6, y0 - 0.9, [(a)], size: 10pt)

  // ---------- (b) 试件照片（灰阶示意） ----------
  rect((5.55, y0 - 0.15), (9.55, y0 + 2.45), fill: luma(238), stroke: 0.5pt + lgray)
  // 两块混凝土块夹持照片
  rect((5.95, y0 + 0.5), (7.35, y0 + 1.95), fill: luma(200), stroke: 0.5pt + mgray)
  rect((7.75, y0 + 0.5), (9.15, y0 + 1.95), fill: luma(205), stroke: 0.5pt + mgray)
  line((5.6, y0 + 1.2), (9.5, y0 + 1.2), stroke: 1.0pt + gray)
  rect((6.8, y0 + 2.05), (8.3, y0 + 2.5), fill: luma(170), stroke: 0.4pt + gray)
  lbl(7.55, y0 - 0.55, [(b)], size: 10pt)

  // ---------- (c) 加载装置示意（反力架 + 千斤顶 + 试件） ----------
  let cx = 10.35
  let cy = 1.15
  // 反力架台座
  rect((cx, cy - 0.15), (cx + 4.3, cy + 0.18), fill: luma(215), stroke: 0.7pt + ink)
  rect((cx + 0.25, cy + 0.18), (cx + 0.55, cy + 2.35), fill: luma(215), stroke: 0.7pt + ink)
  rect((cx + 3.75, cy + 0.18), (cx + 4.05, cy + 2.35), fill: luma(215), stroke: 0.7pt + ink)
  rect((cx + 0.25, cy + 2.35), (cx + 4.05, cy + 2.65), fill: luma(215), stroke: 0.7pt + ink)
  // 试件置于台座上
  rect((cx + 1.15, cy + 0.2), (cx + 3.15, cy + 1.05), fill: luma(242), stroke: 0.7pt + ink)
  // 千斤顶
  rect((cx + 1.75, cy + 1.95), (cx + 2.55, cy + 2.35), fill: luma(185), stroke: 0.6pt + ink)
  line((cx + 2.15, cy + 1.05), (cx + 2.15, cy + 1.95), stroke: 1.0pt + ink, dash: "dashed")
  // 力传感器/位移计
  rect((cx + 1.85, cy + 1.45), (cx + 2.45, cy + 1.75), fill: luma(205), stroke: 0.5pt + ink)
  // 油管
  line((cx + 2.55, cy + 2.15), (cx + 3.35, cy + 2.15), (cx + 3.35, cy + 1.6), stroke: 0.7pt + ink)
  lbl(cx + 2.15, cy + 3.0, [千斤顶], size: 6.8pt)
  lbl(cx + 2.15, cy - 0.55, [(c)], size: 10pt)
})
