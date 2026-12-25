// 图 2.9 —— 新突变的遗传漂变模拟（2N=100，200 个突变；原图为含正文的页面裁剪）
// 原图 877×707
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 877
#let H = 707
#let wcm = 11.0
#let k = kit(W, H, wcm: wcm)
#let (P, rect, circle, ln, arr, pl, curve, txt, u) = (k.P, k.rect, k.circle, k.ln, k.arr, k.pl, k.curve, k.txt, k.u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 9pt)
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  txt(2, 14, "这一近似可简化数学推导，通常也是很好的近似¹⁴⁴。", size: 9.5pt, anchor: "west")
  txt(2, 42, "在此假设下，每个新突变在群体中只有一份拷贝，", size: 9.5pt, anchor: "west")
  txt(2, 70, "起始等位基因频率为 p₀ = 1/(2N)。新等位基因随后漂变，", size: 9.5pt, anchor: "west")
  txt(2, 98, "直至丢失或固定：", size: 9.5pt, anchor: "west")
  // 小示意图
  let hand = ("Segoe Print", "Comic Sans MS", "Arial")
  txt(30, 175, "新", size: 8pt, anchor: "west", font: hand)
  txt(30, 202, "突变", size: 8pt, anchor: "west", font: hand)
  arr((110, 192), (170, 192), col: ink, t: 1.4pt, scale: 0.45)
  txt(180, 180, "p₀ = 1", size: 8.5pt, anchor: "west")
  ln((225, 192), (245, 192), stroke: st(ink, 1.2pt))
  txt(250, 208, "2N", size: 8pt)
  curve(((180, 235), (215, 252), (260, 247)), stroke: st(ink, 1.2pt))
  txt(180, 272, "起始", size: 7.5pt)
  txt(195, 302, "频率", size: 7.5pt)
  arr((300, 192), (340, 192), col: ink, t: 1.4pt, scale: 0.45)
  txt(355, 192, "p₁ → p₂ → p₃", size: 8.5pt)
  arr((490, 183), (550, 160), col: ink, t: 1.2pt, scale: 0.45)
  arr((490, 202), (550, 232), col: ink, t: 1.2pt, scale: 0.45)
  txt(565, 152, "0（丢失）", size: 8pt)
  txt(565, 238, "1（固定）", size: 8pt)
  curve(((380, 235), (445, 258), (540, 252)), stroke: st(ink, 1.2pt))
  txt(520, 285, "漂变", size: 7.5pt)
  // 正文
  let body = "下图展示了在 100 个个体的群体中，于不同时间引入的 200 个突变的\n演化过程。可以看到，多数突变保持稀有并迅速丢失；但少数突变会\n漂变到较常见，在本例中最终有一个达到固定。"
  txt(2, 340, body, size: 9.2pt, anchor: "north-west")
  // 图表标题与顶部可见部分
  txt(438, 490, "2N = 100", size: 10pt, weight: "bold")
  rect(110, 525, 870, 700, stroke: st(ink, 1pt))
  txt(260, 555, "等位基因达到固定", size: 9pt)
  // 轴与轨迹
  ln((135, 525), (135, 700), stroke: st(ink, 1pt))
  txt(90, 640, "等位基因频率", size: 10pt, angle: 90deg)
  let blue = rgb("#b83a3a")
  let purple = rgb("#7a3fa0")
  let green = rgb("#2a9d2a")
  // 红色固定轨迹
  curve(((135, 700), (160, 680), (175, 700), (190, 660), (200, 700), (215, 640), (230, 660), (245, 690), (260, 650), (275, 672), (290, 620), (300, 660), (315, 650), (330, 600), (345, 660), (355, 690), (370, 660), (385, 610), (400, 560), (420, 548), (440, 535), (650, 530), (860, 528)), stroke: st(blue, 0.8pt), dash: "dashed")
  // 紫色与绿色片段
  curve(((300, 700), (315, 670), (330, 690), (345, 660), (360, 680), (375, 650), (390, 700)), stroke: st(purple, 1pt))
  curve(((760, 700), (775, 660), (790, 680), (805, 650), (820, 670), (835, 700)), stroke: st(green, 1pt))
})
