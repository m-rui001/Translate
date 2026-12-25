#import "../_vec_common.typ": *
// 训练集/测试集划分示意：X 与 Y 矩阵按样本分为 l（训练）与 v（测试）
#fig(1093, 1195, 10.5 / 1093, P => {
  draw.rect(P(0, 0), P(1093, 1195), fill: rgb("#4a6741"), stroke: none)
  let serif = ("Georgia", "Times New Roman")
  // 绿色 X_l 大块
  draw.rect(P(30, 190), P(530, 820), fill: rgb("#3fd040"), stroke: none)
  draw.content(P(280, 505), anchor: "center", text(font: serif, style: "italic", size: 54pt)[X#sub[l]])
  // 紫色 X_v 大块
  draw.rect(P(30, 880), P(530, 1040), fill: rgb("#6a2a9a"), stroke: none)
  draw.content(P(280, 960), anchor: "center", text(font: serif, style: "italic", size: 54pt)[X#sub[v]])
  // 橙色 Y_l 竖条
  draw.rect(P(640, 130), P(800, 820), fill: rgb("#f07020"), stroke: none)
  draw.content(P(720, 475), anchor: "center", text(font: serif, style: "italic", size: 54pt)[Y#sub[l]])
  // 红色 Y_v 竖条
  draw.rect(P(640, 880), P(800, 1040), fill: rgb("#f02020"), stroke: none)
  draw.content(P(720, 960), anchor: "center", text(font: serif, style: "italic", size: 54pt)[Y#sub[v]])
  // 上方花括号（绿）与 X 标签
  draw.line(P(30, 160), P(530, 160), stroke: (paint: rgb("#2fa83a"), thickness: 8pt))
  draw.line(P(30, 160), P(60, 130), stroke: (paint: rgb("#2fa83a"), thickness: 8pt))
  draw.line(P(530, 160), P(500, 130), stroke: (paint: rgb("#2fa83a"), thickness: 8pt))
  draw.line(P(280, 160), P(280, 120), stroke: (paint: rgb("#2fa83a"), thickness: 8pt))
  draw.content(P(280, 80), anchor: "center", text(font: serif, size: 30pt, fill: rgb("#2fa83a"))[X])
  // 下方花括号（紫）与 X 标签
  draw.line(P(30, 1070), P(530, 1070), stroke: (paint: rgb("#5a2a8a"), thickness: 8pt))
  draw.line(P(30, 1070), P(60, 1100), stroke: (paint: rgb("#5a2a8a"), thickness: 8pt))
  draw.line(P(530, 1070), P(500, 1100), stroke: (paint: rgb("#5a2a8a"), thickness: 8pt))
  draw.line(P(280, 1070), P(280, 1110), stroke: (paint: rgb("#5a2a8a"), thickness: 8pt))
  draw.content(P(280, 1150), anchor: "center", text(font: serif, size: 30pt, fill: rgb("#5a2a8a"))[X])
  // 顶部 Y 标签（黄）
  draw.content(P(720, 80), anchor: "center", text(font: serif, size: 30pt, fill: rgb("#f5d020"))[Y])
  // 底部 Y 标签（红）
  draw.content(P(720, 1150), anchor: "center", text(font: serif, size: 30pt, fill: rgb("#f02020"))[Y])
  // 右侧花括号：training（橙）与 test（红）
  draw.line(P(830, 130), P(850, 130), P(850, 475), P(870, 475), P(850, 475), P(850, 820), P(830, 820),
    stroke: (paint: rgb("#f5b020"), thickness: 8pt))
  draw.content(P(900, 475), anchor: "west", text(font: serif, style: "italic", size: 32pt)[training])
  draw.line(P(830, 880), P(850, 880), P(850, 960), P(870, 960), P(850, 960), P(850, 1040), P(830, 1040),
    stroke: (paint: rgb("#f02020"), thickness: 8pt))
  draw.content(P(900, 960), anchor: "west", text(font: serif, style: "italic", size: 32pt)[测试])
})
