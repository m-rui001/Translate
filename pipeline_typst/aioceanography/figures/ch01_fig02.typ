// =====================================================================
// 图 ch01_fig02 —— 人工智能/深度学习发展历程时间轴
// 原图 924×305，横向时间轴，7 个里程碑节点上下交错标注
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit

#let W = 924
#let H = 305
#let wcm = 14.0
#let k = kit(W, H, wcm)
#let (P, rect, circ, ell, txt, ln, arr, poly, u) = (k.P, k.rect, k.circ, k.ell, k.txt, k.ln, k.arr, k.poly, k.u)

#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

// 时间轴与节点数据：x 为时间轴像素位置，up 表示标签在上方
#let nodes = (
  (x: 72, year: "1958", 标签: "感知机", up: true),
  (x: 196, year: "1959", 标签: "XOR 问题", up: false),
  (x: 330, year: "1986", 标签: "反向传播", up: true),
  (x: 468, year: "1998", 标签: "LeNet-5", up: false),
  (x: 600, year: "2006", 标签: "深度信念网络", up: true),
  (x: 740, year: "2012", 标签: "AlexNet", up: false),
  (x: 866, year: "2016", 标签: "AlphaGo", up: true),
)

#context canvas({
  // 白色满幅底板固定包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 主时间轴（带右向箭头）
  arr((18, 152), (906, 152), stroke: 1.6pt, scale: 1.0)
  // 每个里程碑：时间点 + 竖向引线 + 年份/文字
  for n in nodes {
    circ(n.x, 152, 7, fill: rgb("#4a78b5"), stroke: 0.8pt)
    if n.up {
      ln(((n.x, 145), (n.x, 92)), stroke: 0.8pt)
      txt(n.x, 72, n.标签, size: 9.5pt, weight: "bold")
      txt(n.x, 48, n.year, size: 9pt)
    } else {
      ln(((n.x, 159), (n.x, 212)), stroke: 0.8pt)
      txt(n.x, 232, n.标签, size: 9.5pt, weight: "bold")
      txt(n.x, 258, n.year, size: 9pt)
    }
  }
})
