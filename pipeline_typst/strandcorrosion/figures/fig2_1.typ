// 图 2.1 张拉装置：a 钢绞线张拉钢架；b 张拉释放装置（照片以灰阶示意近似，中部为带尺寸钢架立面）
#set page(width: 15cm, height: 3.96cm, margin: 0pt)
#import "figlib.typ": *
#set text(font: cjk, size: 8pt, lang: "zh", region: "cn")
#context canvas({
  whitebg(15, 3.96)

  // ---------- (a) 张拉钢架照片（灰阶示意） ----------
  rect((0.2, 1.05), (3.9, 3.55), fill: luma(238), stroke: 0.5pt + lgray)
  // 台面与钢架立柱
  rect((0.35, 1.0), (3.75, 1.35), fill: luma(190), stroke: 0.5pt + gray)
  for xx in (0.65, 3.35) {
    rect((xx, 1.35), (xx + 0.14, 3.2), fill: luma(160), stroke: 0.4pt + gray)
  }
  // 顶部横梁与千斤顶
  rect((0.55, 2.95), (3.55, 3.18), fill: luma(170), stroke: 0.4pt + gray)
  rect((1.55, 2.55), (2.35, 2.97), fill: luma(140), stroke: 0.4pt + gray)
  line((1.95, 1.35), (1.95, 2.55), stroke: 1.1pt + gray)
  lbl(2.05, 0.55, [(a)], size: 10pt)

  // ---------- 中部：钢架立面尺寸图 ----------
  let fx = 4.35
  let fy = 0.95
  // 上横梁、下横梁、两侧立柱
  rect((fx, fy + 2.1), (fx + 4.9, fy + 2.32), fill: none, stroke: 0.9pt + ink)
  rect((fx, fy), (fx + 4.9, fy + 0.22), fill: none, stroke: 0.9pt + ink)
  rect((fx, fy + 0.22), (fx + 0.22, fy + 2.1), fill: none, stroke: 0.9pt + ink)
  rect((fx + 4.68, fy + 0.22), (fx + 4.9, fy + 2.1), fill: none, stroke: 0.9pt + ink)
  // 内部反力架/加载横梁
  rect((fx + 0.55, fy + 1.25), (fx + 4.35, fy + 1.42), fill: none, stroke: 0.8pt + ink)
  rect((fx + 2.0, fy + 1.42), (fx + 2.75, fy + 2.1), fill: none, stroke: 0.8pt + ink)
  // 钢绞线与锚具
  line((fx + 0.35, fy + 0.75), (fx + 4.55, fy + 0.75), stroke: 0.8pt + ink)
  rect((fx + 0.22, fy + 0.62), (fx + 0.42, fy + 0.88), fill: none, stroke: 0.7pt + ink)
  rect((fx + 4.48, fy + 0.62), (fx + 4.68, fy + 0.88), fill: none, stroke: 0.7pt + ink)
  // 尺寸标注
  line((fx - 0.28, fy), (fx - 0.28, fy + 2.32), stroke: 0.45pt + ink)
  line((fx - 0.36, fy), (fx - 0.2, fy), stroke: 0.45pt + ink)
  line((fx - 0.36, fy + 2.32), (fx - 0.2, fy + 2.32), stroke: 0.45pt + ink)
  lbl(fx - 0.5, fy + 1.16, [310], size: 6pt)
  line((fx + 0.3, fy - 0.25), (fx + 0.3, fy + 1.1), stroke: 0.45pt + ink)
  lbl(fx + 0.55, fy + 0.55, [270], size: 6pt)
  lbl(fx + 2.45, fy + 2.55, [160], size: 6pt)
  lbl(fx + 0.75, fy - 0.2, [30], size: 6pt)
  lbl(fx + 2.2, fy - 0.2, [10], size: 6pt)
  lbl(fx + 4.1, fy - 0.2, [20], size: 6pt)

  // ---------- (b) 张拉释放装置照片（灰阶示意） ----------
  rect((10.1, 1.0), (14.8, 3.55), fill: luma(240), stroke: 0.5pt + lgray)
  // 竖向反力架与油压千斤顶
  rect((10.55, 1.0), (11.0, 3.25), fill: luma(175), stroke: 0.4pt + gray)
  rect((12.1, 1.0), (13.9, 1.3), fill: luma(175), stroke: 0.4pt + gray)
  rect((11.65, 1.3), (12.35, 2.55), fill: luma(150), stroke: 0.4pt + gray)
  line((11.0, 1.95), (14.4, 1.95), stroke: 1.0pt + gray)
  rect((14.1, 1.75), (14.45, 2.15), fill: luma(140), stroke: 0.4pt + gray)
  // 油管
  line((12.0, 1.3), (12.0, 2.95), (11.3, 2.95), stroke: 0.6pt + gray)
  lbl(12.45, 0.55, [(b)], size: 10pt)
})
