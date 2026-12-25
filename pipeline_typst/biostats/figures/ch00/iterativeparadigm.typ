// 图 2 —— Tukey 迭代式数据分析流程图（原图 4071×6022，按 1/4 缩放坐标 1018×1505）
// 数据 → 表示选择 → 图形 → 形式识别？→ 简单假设 → 诊断 → 验证性分析 → 结论；
// 左侧“需要 更多 Data”与右侧“新数据”构成反馈回路。
#import "/figures/_vec_common.typ": *
#let W = 1018
#let H = 1505
#let u = 11 / W

// 平行四边形（数据框）
#let para(P, x0, y0, x1, y1, skew: 38, sw: 2.2pt) = {
  ln(P, ((x0 + skew, y0), (x1 + skew, y0), (x1, y1), (x0, y1)), closed: true, fill: white, paint: black, sw: sw)
}
// 圆角矩形
#let rbox(P, x0, y0, x1, y1, r: 26, sw: 2.2pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: black, thickness: sw), radius: r * u)
}
// 左右尖角六边形
#let vhex(P, x0, y0, x1, y1, tip: 42, sw: 2.2pt) = {
  let ym = (y0 + y1) / 2
  ln(P, ((x0 + tip, y0), (x1 - tip, y0), (x1, ym), (x1 - tip, y1), (x0 + tip, y1), (x0, ym)), closed: true, fill: white, paint: black, sw: sw)
}
// 上下尖角六边形
#let hhex(P, x0, y0, x1, y1, tip: 34, sw: 2.2pt) = {
  let xm = (x0 + x1) / 2
  ln(P, ((xm, y0), (x1, y0 + tip), (x1, y1 - tip), (xm, y1), (x0, y1 - tip), (x0, y0 + tip)), closed: true, fill: white, paint: black, sw: sw)
}

#fig(W, H, u, P => {
  let ink = black
  // ---------- 节点 ----------
  para(P, 330, 95, 625, 200, skew: 42)
  t(P, 495, 148, "数据", size: 20pt, anchor: "center")
  vhex(P, 215, 285, 745, 395, tip: 48)
  t(P, 480, 340, "展示方式", size: 17.5pt, anchor: "center")
  ln(P, ((105, 380), (225, 520), (105, 660), (-15, 520)), closed: true, fill: white, paint: ink, sw: 2.2pt)
  t(P, 105, 500, "需要", size: 14pt, anchor: "center")
  t(P, 105, 530, "更多", size: 14pt, anchor: "center")
  t(P, 105, 560, "数据", size: 14pt, anchor: "center")
  rbox(P, 315, 455, 625, 560, r: 30)
  t(P, 470, 507, "图形", size: 20pt, anchor: "center")
  hhex(P, 315, 620, 665, 780, tip: 42)
  t(P, 490, 662, "形式", size: 18pt, anchor: "center")
  t(P, 490, 700, "识别", size: 18pt, anchor: "center")
  t(P, 490, 738, "?", size: 18pt, anchor: "center")
  rbox(P, 225, 845, 760, 950, r: 34)
  t(P, 492, 897, "简单假设", size: 18.5pt, anchor: "center")
  box(P, 315, 1005, 620, 1135, fill: white, paint: ink, sw: 2.2pt)
  t(P, 467, 1070, "诊断", size: 20pt, anchor: "center")
  para(P, 265, 1195, 665, 1315, skew: 46)
  t(P, 478, 1238, "验证性", size: 16pt, anchor: "center")
  t(P, 478, 1280, "分析", size: 16pt, anchor: "center")
  para(P, 735, 1150, 955, 1235, skew: 38)
  t(P, 862, 1192, "新数据", size: 13.5pt, anchor: "center")
  rbox(P, 225, 1345, 675, 1450, r: 34)
  t(P, 450, 1397, "结论s", size: 18.5pt, anchor: "center")

  // ---------- 主流程箭头 ----------
  arrow(P, 485, 200, 485, 283, sw: 2.2pt, hs: 16)
  arrow(P, 485, 395, 485, 453, sw: 2.2pt, hs: 16)
  arrow(P, 470, 560, 470, 618, sw: 2.2pt, hs: 16)
  arrow(P, 470, 780, 470, 843, sw: 2.2pt, hs: 16)
  arrow(P, 492, 950, 492, 1003, sw: 2.2pt, hs: 16)
  arrow(P, 467, 1135, 467, 1193, sw: 2.2pt, hs: 16)
  arrow(P, 467, 1315, 467, 1343, sw: 2.2pt, hs: 16)

  // ---------- 右侧反馈：形式 识别? → 右 → 下 → 左入 诊断 ----------
  parrow(P, ((665, 700), (915, 700), (915, 1055), (622, 1055)), sw: 2.2pt, hs: 16)
  // 新数据 → 右 → 下 → 左入 诊断（与原图共用右侧通道）
  parrow(P, ((955, 1192), (985, 1192), (985, 1055), (915, 1055)), sw: 2.2pt, hs: 12)
  // 新数据 底部 → 下 → 左入 验证性 分析 右侧
  parrow(P, ((862, 1235), (862, 1320), (665, 1320)), sw: 2.2pt, hs: 16)

  // ---------- 左侧反馈 ----------
  // 需要 更多 Data 顶部 → 上 → 右 → 下入 Data
  parrow(P, ((105, 380), (105, 22), (485, 22), (485, 93)), sw: 2.2pt, hs: 16)
  // 诊断 左侧 → 左 → 上入 需要 更多 Data 底部
  parrow(P, ((315, 1055), (105, 1055), (105, 662)), sw: 2.2pt, hs: 16)
  // 验证性 分析 左侧 → 左 → 上 → 汇入 诊断 左侧通道
  parrow(P, ((265, 1255), (105, 1255), (105, 1055), (313, 1055)), sw: 2.2pt, hs: 16)
}, font: ("Times New Roman", "Noto Serif SC"))
