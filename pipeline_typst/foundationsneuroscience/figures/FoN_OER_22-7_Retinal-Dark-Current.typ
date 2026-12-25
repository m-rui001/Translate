// ============================================================
//  图：视网膜暗电流（FoN_OER_22-7_Retinal-Dark-Current，1281x571）
//  视杆细胞外段放大：视紫红质（Opsin）经转导蛋白（Transducin）
//  激活 PDE，降低 cGMP，使 CNG 通道关闭；暗时通道开放，Na+/Ca2+ 内流。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 571 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#let MB = rgb("#8a8ac8")
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 571), fill: white, stroke: none)

  // 左侧视杆细胞（紫色）
  draw.rect(P(30, 40), P(55, 230), fill: rgb("#9a5aa8"), stroke: 1.6pt + rgb("#4a2a56"), radius: 0.06)
  for i in range(10) { draw.line(P(31, 54 + i * 14), P(54, 54 + i * 14), stroke: 0.8pt + rgb("#4a2a56")) }
  draw.circle(P(42, 280), radius: (12 * u, 28 * u), fill: rgb("#9a5aa8"), stroke: 1.6pt + rgb("#4a2a56"))
  draw.line(P(42, 308), P(42, 380), stroke: 2pt + rgb("#4a2a56"))
  draw.circle(P(42, 395), radius: 0.10, fill: rgb("#9a5aa8"), stroke: 1.4pt + rgb("#4a2a56"))
  // 放大引线
  draw.line(P(55, 60), P(130, 70), stroke: 1.2pt + black)
  draw.line(P(55, 230), P(130, 330), stroke: 1.2pt + black)

  // 放大框
  draw.rect(P(130, 60), P(1180, 460), fill: white, stroke: 1.8pt + black)

  // 水平膜双层（左侧，上方）
  let mb-y = 215
  for i in range(0, 42) {
    let x = 160 + i * 12
    // 上排头 + 尾
    draw.circle(P(x, mb-y - 14), radius: 0.045, fill: white, stroke: 0.8pt + MB)
    draw.line(P(x, mb-y - 8), P(x, mb-y), stroke: 0.7pt + MB)
    // 下排
    draw.circle(P(x, mb-y + 14), radius: 0.045, fill: white, stroke: 0.8pt + MB)
    draw.line(P(x, mb-y + 8), P(x, mb-y), stroke: 0.7pt + MB)
  }
  // 视紫红质（Opsin，紫色跨膜蛋白）
  draw.rect(P(250, 155), P(310, 270), fill: rgb("#b48ac8"), stroke: 1.4pt + rgb("#5a3a66"), radius: 0.10)
  T(P(195, 295), [视蛋白], size: 9pt)
  // 转导蛋白（Transducin）：Gα（青绿）+ Gβ（紫）
  draw.circle(P(350, 245), radius: 0.24, fill: rgb("#3fb8c0"), stroke: 1.2pt + black)
  T(P(350, 245), [G#sub[α]], size: 8pt)
  draw.circle(P(400, 245), radius: 0.22, fill: rgb("#8a5aa8"), stroke: 1.2pt + black)
  T(P(400, 245), [G#sub[β]], size: 8pt)
  draw.circle(P(320, 285), radius: 0.12, fill: rgb("#2f8f9a"), stroke: 1pt + black)
  T(P(320, 322), [GDP], size: 7.5pt)
  T(P(390, 355), [转导蛋白], size: 9pt)

  // PDE（棕色跨膜块）
  draw.rect(P(520, 150), P(560, 270), fill: rgb("#a8763a"), stroke: 1.4pt + black, radius: 0.10)
  T(P(540, 130), [PDE], size: 9.5pt)
  // cGMP（绿色小三角）
  T(P(645, 180), [cGMP], size: 9.5pt)
  for (x, y) in ((680, 235), (710, 210), (730, 260), (700, 280), (745, 230), (725, 300)) {
    draw.line(..(P(x, y - 10), P(x + 10, y + 8), P(x - 10, y + 8)), close: true, fill: rgb("#3fb84f"), stroke: 0.9pt + black)
  }

  // 右侧竖排膜双层 + CNG 通道（蓝色）
  let mx = 980
  for i in range(0, 28) {
    let y = 90 + i * 12
    draw.circle(P(mx - 14, y), radius: 0.045, fill: white, stroke: 0.8pt + MB)
    draw.line(P(mx - 8, y), P(mx, y), stroke: 0.7pt + MB)
    draw.circle(P(mx + 14, y), radius: 0.045, fill: white, stroke: 0.8pt + MB)
    draw.line(P(mx + 8, y), P(mx, y), stroke: 0.7pt + MB)
  }
  // 两个通道（开口，绿色箭头内流）
  for cy in (160, 350) {
    draw.rect(P(945, cy - 40), P(1015, cy + 40), fill: rgb("#4f8fd8"), stroke: 1.4pt + DBLUE, radius: 0.10)
    draw.line(P(955, cy), P(1005, cy), stroke: 1pt + rgb("#1f3f7a"))
    // 通道中央开口
    draw.rect(P(968, cy - 22), P(992, cy + 22), fill: white, stroke: 1pt + DBLUE, radius: 0.05)
    // 绿色箭头向内（向左）
    ARR(P(1010, cy), P(930, cy), stroke: 2.4pt + rgb("#2f9b3f"), scale: 0.5)
  }
  // Na+ / Ca2+ 标签
  T(P(1085, 150), [Na#super[+]], size: 8.5pt, anchor: "start")
  T(P(1085, 180), [Ca#super[2+]], size: 8.5pt, anchor: "start")
  ARR(P(1080, 165), P(1020, 158), stroke: 1pt + black, scale: 0.4)
  T(P(1085, 340), [Na#super[+]], size: 8.5pt, anchor: "start")
  T(P(1085, 370), [Ca#super[2+]], size: 8.5pt, anchor: "start")
  ARR(P(1080, 355), P(1020, 348), stroke: 1pt + black, scale: 0.4)
})
