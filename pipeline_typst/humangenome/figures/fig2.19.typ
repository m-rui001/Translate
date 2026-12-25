// 图 2.19 —— 家系中的期望时间 T_k：有 k 条谱系时的平均等待时间
// 原图 873×1568（页面截图：细分阶段树 + 正文 + 式 2.20）
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 873
#let H = 1568
#let wcm = 9.5
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let rd = rgb("#e0403a")
  // 顶部六个树阶段小图
  txt(18, 24, "谱系：", size: 6pt, anchor: "west", font: ("Segoe Print", "Arial"))
  for (i, kk) in (6, 5, 4, 3, 2, 1).enumerate() {
    txt(70 + i * 150, 42, "K = " + str(kk), size: 6pt, font: ("Segoe Print", "Arial"))
    let cx = 60 + i * 150
    let n = if kk == 6 { 5 } else { 5 }
    for j in range(5) {
      let x = cx + j * 16
      circle(x, 145, 4, stroke: st(rd, 2pt))
      ln((x, 141), (x, 120), stroke: st(rd, 2pt))
    }
    if kk <= 5 { ln((cx + 16, 120), (cx + 32, 120), stroke: st(rd, 2pt)); ln((cx + 16, 120), (cx + 16, 105), stroke: st(rd, 2pt)); ln((cx + 32, 120), (cx + 32, 105), stroke: st(rd, 2pt)) }
    if i < 5 { arr((cx + 85, 115), (cx + 135, 115), col: ink, t: 1.4pt, scale: 0.5) }
  }
  // 正文
  let body1 = "接下来需要建模溯祖事件之间的等待时间。记 Tₖ 为树上\n存在 k 条谱系时的世代数（m 为当前样本数，k 从 1 到 m，\n表示过去某时刻的不同谱系数）。前面已说明 T₂ 服从指数\n分布，均值为 2N 个世代。k 更大时又如何呢？"
  txt(5, 226, body1, size: 6.7pt, anchor: "north-west")
  // 精细树
  txt(230, 340, "谱系", size: 6pt, font: ("Segoe Print", "Arial"))
  txt(250, 370, "#", size: 6pt, font: ("Segoe Print", "Arial"))
  txt(520, 340, "平均", size: 6pt, font: ("Segoe Print", "Arial"))
  txt(520, 370, "等待", size: 6pt, font: ("Segoe Print", "Arial"))
  txt(555, 400, "时间", size: 6pt, font: ("Segoe Print", "Arial"))
  let ys = (410, 480, 620, 750, 850, 910)
  let xs = (320, 370, 420, 470, 500, 540)
  // 树干
  ln((335, 930), (335, 850), stroke: st(rd, 3pt)); ln((390, 930), (390, 850), stroke: st(rd, 3pt))
  ln((335, 850), (390, 850), stroke: st(rd, 3pt)); ln((362, 850), (362, 750), stroke: st(rd, 3pt))
  ln((440, 930), (440, 900), stroke: st(rd, 3pt)); ln((480, 930), (480, 900), stroke: st(rd, 3pt))
  ln((440, 900), (480, 900), stroke: st(rd, 3pt))
  ln((362, 750), (470, 750), stroke: st(rd, 3pt)); ln((470, 750), (470, 900), stroke: st(rd, 3pt))
  ln((362, 750), (362, 640), stroke: st(rd, 3pt))
  ln((362, 640), (420, 640), stroke: st(rd, 3pt)); ln((420, 640), (420, 750), stroke: st(rd, 3pt))
  ln((390, 640), (390, 500), stroke: st(rd, 3pt))
  ln((390, 500), (600, 500), stroke: st(rd, 3pt)); ln((600, 500), (600, 930), stroke: st(rd, 3pt))
  // 叶
  for x in (320, 370, 440, 480, 500, 540) { circle(x, 930, 5, stroke: st(rd, 2pt)) }
  // 标签
  txt(280, 560, "2", size: 6.9pt, font: ("Segoe Print", "Arial"))
  txt(270, 640, "3", size: 6.9pt, font: ("Segoe Print", "Arial"))
  txt(270, 720, "4", size: 6.9pt, font: ("Segoe Print", "Arial"))
  txt(260, 790, "5", size: 6.9pt, font: ("Segoe Print", "Arial"))
  txt(255, 860, "6", size: 6.9pt, font: ("Segoe Print", "Arial"))
  txt(670, 560, "2N", size: 6.3pt, font: ("Segoe Print", "Arial"))
  txt(640, 660, "2N/3", size: 6.3pt, font: ("Segoe Print", "Arial"))
  txt(640, 750, "2N/6", size: 6.3pt, font: ("Segoe Print", "Arial"))
  txt(640, 830, "2N/10", size: 6.3pt, font: ("Segoe Print", "Arial"))
  txt(640, 900, "2N/15", size: 6.3pt, font: ("Segoe Print", "Arial"))
  // 下方文字
  txt(5, 1000, "从 k 条谱系变为 k − 1 条谱系需要多久？", size: 7.4pt, anchor: "west")
  txt(5, 1052, "为此需要计算 k 条谱系中任意两条合并为单一祖先所需的时间。", size: 7.4pt, anchor: "west")
  txt(5, 1094, "关键在于：从 k 条谱系中可构成的配对数量很多。具体而言：", size: 7.4pt, anchor: "west")
  // 公式
  txt(370, 1330, "k(k − 1)", size: 8.6pt)
  ln((305, 1350), (430, 1350), stroke: st(ink, 1.2pt))
  txt(368, 1380, "2", size: 8.6pt)
  txt(450, 1360, "种可能配对。", size: 7.7pt, anchor: "west")
  txt(780, 1360, "(2.20)", size: 7.7pt, anchor: "west")
  txt(5, 1445, "由于共有 k(k − 1)/2 种可能发生溯祖事件的方式，首次溯祖的", size: 7.4pt, anchor: "west")
  txt(5, 1487, "等待时间因此缩短了一个因子。", size: 7.4pt, anchor: "west")
})
