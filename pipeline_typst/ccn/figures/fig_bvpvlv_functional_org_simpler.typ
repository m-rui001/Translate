// 基底外侧杏仁核 (BLA) 与腹内侧前额叶 (vmPFC) 在 LV/PV 条件下的功能组织
#set page(width: 13cm, height: 9.15cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt)
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, ink, st
#let W = 564
#let H = 397
#let K = kit(W, H, wcm: 13.0)
#let (P, txt, arr, ln, rect) = (K.P, K.txt, K.arr, K.ln, K.rect)
#let blue = rgb("#1a3fd0")
#let red = rgb("#d32f2f")
#context canvas({
  draw.rect(P(0,0), P(W,H), fill: white, stroke: none)
  // 顶部列标题与红色分隔线
  txt(130, 26, [LV], size: 14pt)
  txt(130, 44, [（CS 驱动）], size: 7pt)
  txt(340, 26, [PV], size: 14pt)
  txt(340, 44, [（US 预期）], size: 7pt)
  // 三条水平红分隔线（Cortex / Basal Ganglia / Brain Stem 三层）
  for y in (64, 132, 240) { ln((10, y), (420, y), stroke: st(red, 2.0pt)) }
  // 左侧层次文字
  txt(14, 82, [皮层], size: 9pt, weight: "bold", anchor: "start")
  txt(14, 96, [（分布式、抽象、注意）], size: 5.5pt, anchor: "start")
  txt(14, 150, [基底神经节], size: 9pt, weight: "bold", anchor: "start")
  txt(14, 164, [（拮抗、选择）], size: 6pt, anchor: "start")
  txt(14, 258, [脑干], size: 9pt, weight: "bold", anchor: "start")
  txt(14, 272, [US, CR], size: 7pt, anchor: "start")
  // 节点
  txt(130, 84, [CS], size: 8pt)
  txt(100, 118, [BLA], size: 9pt)
  txt(270, 118, [vmPFC], size: 9pt)
  txt(90, 190, [CEA], size: 9pt)
  txt(220, 200, [VSpatch], size: 8pt)
  txt(330, 200, [VSmatrix], size: 8pt)
  txt(90, 230, [LH], size: 8pt)
  txt(150, 230, [VTA/], size: 7pt)
  txt(150, 242, [SNc], size: 7pt)
  txt(260, 230, [LHb], size: 8pt)
  // 连接（蓝箭头）
  arr((130, 92), (130, 110), col: blue, t: 0.9pt, scale: 0.4)
  arr((108, 120), (118, 132), col: blue, t: 0.9pt, scale: 0.4)
  arr((118, 132), (66, 214), col: blue, t: 0.9pt, scale: 0.4)
  arr((130, 122), (270, 122), col: blue, t: 0.9pt, scale: 0.4)
  arr((270, 124), (108, 124), col: blue, t: 0.9pt, scale: 0.4)
  arr((270, 122), (320, 190), col: blue, t: 0.9pt, scale: 0.4)
  arr((270, 124), (210, 190), col: blue, t: 0.9pt, scale: 0.4)
  arr((220, 204), (160, 220), col: blue, t: 0.9pt, scale: 0.4)
  arr((330, 204), (270, 220), col: blue, t: 0.9pt, scale: 0.4)
  arr((260, 224), (180, 224), col: blue, t: 0.9pt, scale: 0.4)
  // 粉色 VTA -> VSpatch/VSmatrix 调制
  arr((150, 216), (210, 200), col: rgb("#e91e8c"), t: 0.9pt, scale: 0.4)
  arr((150, 216), (320, 200), col: rgb("#e91e8c"), t: 0.9pt, scale: 0.4)
})
