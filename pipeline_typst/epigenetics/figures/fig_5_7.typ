// 图 5.7：基因组印记是 mea 突变体中观察到的母源效应种子流产的原因
// a、b 为开裂角果照片；c 为胚乳细胞核原位杂交显微图像；底部为 MEA 等位基因示意。
// 保留原始实验图像与基因符号，覆盖英文栏目名/亲本标注并加中文图例。
#set page(width: 13cm, height: (13 * 910 / 1511) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1511
#let H = 910
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")

#place(top + left, image("fig_5_7.png", width: 13cm, height: (13 * 773 / 1511) * 1cm))

#context canvas({
  import draw: *
  draw.rect(P(0, 0), P(W, H), fill: none, stroke: none)

  // ===== 面板 c 顶部标题条：覆盖 “endosperm nuclei” =====
  draw.rect(P(756, 0), P(W, 84), fill: rgb("#d3e2f1"), stroke: none)
  draw.content(P(778, 46), text(size: 14pt, weight: "bold", fill: ink)[c], anchor: "west")
  draw.content(P(1100, 46), text(size: 10.5pt, weight: "bold", fill: ink)[胚乳细胞核], anchor: "center")
  draw.content(P(1290, 48), text(size: 8pt, fill: rgb("#333333"))[（原位杂交）], anchor: "west")

  // ===== 覆盖 a、b 下方英文亲本标注，写入中文 =====
  draw.rect(P(55, 624), P(758, 773), fill: rgb("#ffffff"), stroke: none)

  draw.content(P(238, 660), text(size: 8.5pt, fill: ink)[母本 ♀：mea/MEA], anchor: "center")
  draw.content(P(238, 704), text(size: 8.5pt, fill: ink)[父本 ♂：野生型], anchor: "center")
  draw.content(P(588, 660), text(size: 8.5pt, fill: ink)[母本 ♀：野生型], anchor: "center")
  draw.content(P(588, 704), text(size: 8.5pt, fill: ink)[父本 ♂：mea/MEA], anchor: "center")

  // ===== 底部新增中文图例条 =====
  draw.rect(P(0, 773), P(W, H), fill: rgb("#f6f8fb"), stroke: none)
  draw.line(P(0, 773), P(W, 773), stroke: 0.8pt + rgb("#c5ccd6"))
  draw.content(P(60, 796), text(size: 7.4pt, fill: rgb("#222222"))[白色箭头指示 MEA 位点的新生转录本。], anchor: "west")
  draw.content(P(60, 836), text(size: 7.2pt, fill: rgb("#222222"))[底部示意：三个 MEA 等位基因中仅两个母源拷贝（蓝绿色）活跃转录，父源拷贝（红色）不转录（斜线圆）。], anchor: "west")
  draw.content(P(60, 876), text(size: 7.2pt, fill: rgb("#222222"))[竖条为 MEA 印记控制元件（MEA-ICE）；2 × 3n 表示等位基因剂量。], anchor: "west")
})
