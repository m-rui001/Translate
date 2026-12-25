// ============================================================
//  图：视网膜神经节细胞（FoN_OER_22-10_Retinal-Ganglion-Cells，1281x1076）
//  左：OFF 通路（感光细胞→OFF 双极细胞→OFF 中心神经节细胞）；
//  右：ON 通路（感光细胞→ON 双极细胞→ON 中心神经节细胞），
//  各配暗/光下的膜电位示意曲线。
// ============================================================
#import "_lib.typ": *
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 16cm, height: 16 * 1076 / 1281 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#let u = 16 / 1281
#let P(x, y) = (x * u, -y * u)
#context canvas({
  import draw: *
  rect(P(0, 0), P(1281, 1076), fill: white, stroke: none)

  // ---------- 左列（OFF 通路） ----------
  T(P(180, 35), [光感受器], size: 10pt, weight: "bold")
  mini-graph(u, 90, 80, w: 150, h: 120, kind: "step-down")
  for cx in (420, 500) { photorec(u, cx, 50, 330, col: rgb("#3f7fc0")) }

  T(P(150, 290), [OFF 双极细胞], size: 10pt, weight: "bold")
  mini-graph(u, 90, 330, w: 150, h: 120, kind: "step-down")
  for cx in (420, 500) { bipolar(u, cx, 360, 640, col: rgb("#3fa55a")) }

  T(P(170, 610), [OFF 中心神经节细胞], size: 10pt, weight: "bold")
  mini-graph(u, 90, 660, w: 150, h: 140, kind: "spikes-high")
  for cx in (420, 500) { ganglion(u, cx, 690, 1010, col: rgb("#e08a2e")) }

  // 细胞层间突触连接（示意）
  for cx in (420, 500) {
    draw.bezier(P(cx, 330), P(cx, 355), P(cx, 340), P(cx, 350), stroke: 1.2pt + black)
    draw.bezier(P(cx, 640), P(cx, 690), P(cx, 660), P(cx, 680), stroke: 1.2pt + black)
  }

  // ---------- 右列（ON 通路） ----------
  T(P(780, 35), [光感受器], size: 10pt, weight: "bold")
  mini-graph(u, 690, 80, w: 150, h: 120, kind: "step-down")
  for cx in (980, 1060) { photorec(u, cx, 50, 330, col: rgb("#3f7fc0")) }

  T(P(780, 290), [ON 双极细胞], size: 10pt, weight: "bold")
  mini-graph(u, 690, 330, w: 150, h: 120, kind: "step-up")
  for cx in (980, 1060) { bipolar(u, cx, 360, 640, col: rgb("#3fa55a")) }

  T(P(790, 610), [ON 中心神经节细胞], size: 10pt, weight: "bold")
  mini-graph(u, 690, 660, w: 150, h: 140, kind: "spikes-low")
  for cx in (980, 1060) { ganglion(u, cx, 690, 1010, col: rgb("#e08a2e")) }

  for cx in (980, 1060) {
    draw.bezier(P(cx, 330), P(cx, 355), P(cx, 340), P(cx, 350), stroke: 1.2pt + black)
    draw.bezier(P(cx, 640), P(cx, 690), P(cx, 660), P(cx, 680), stroke: 1.2pt + black)
  }
})
