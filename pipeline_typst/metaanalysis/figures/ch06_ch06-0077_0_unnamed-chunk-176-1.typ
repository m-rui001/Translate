// ============================================================
// 图 6.6 帷幕图（drape plot）：各研究与合并效应的 p 值函数
// 原图：ch06_ch06-0077_0_unnamed-chunk-176-1.png（2304×1536）
// 灰线为 18 项研究的 p 值曲线，红色粗线为合并效应，蓝色为 95% 区域；
// 三条虚线对应 p=0.1/0.05/0.01 与右侧置信水平 90%/95%/99%。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 2304
#let H = 1536
#let k = kit(W, H, wcm: 14.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln

#set page(width: 14.0cm, height: 14.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.6pt, lang: "zh", region: "cn")

// 研究：(名称, 均值, 标准误)
#let studies = (
  ("Kuhlmann et al.", 0.1036, 0.1947), ("de Vibe et al.", 0.1825, 0.1178),
  ("Hintz et al.", 0.2840, 0.1680), ("Cavanagh et al.", 0.3549, 0.1964),
  ("Lever Taylor et al.", 0.3884, 0.2308), ("Frazier et al.", 0.4219, 0.1448),
  ("Rasanen et al.", 0.4262, 0.2579), ("Ratanasiripong", 0.5154, 0.3513),
  ("Hazlett-Stevens & Oren", 0.5287, 0.2105), ("Phang et al.", 0.5407, 0.2443),
  ("Warnecke et al.", 0.6000, 0.2490), ("Song & Lindquist", 0.6126, 0.2267),
  ("Frogeli et al.", 0.6300, 0.1960), ("Call et al.", 0.7091, 0.2608),
  ("Gallego et al.", 0.7249, 0.2247), ("Kang et al.", 1.2751, 0.3372),
  ("Shapiro et al.", 1.4797, 0.3153), ("DanitzOrsillo", 1.7912, 0.3456),
)
// 坐标映射：x∈[-0.32,2.55] → [150,2130]；p∈[0,1] → [1320,147]
#let px(x) = 420 + x * 835
#let py(p) = 1320 - p * 1173
// 双侧 p 值函数（logistic 近似正态尾）
#let pval(x, mu, se) = 2 / (1 + calc.exp(1.7 * calc.abs(x - mu) / se))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 绘图区边框 ----
  draw.rect(P(150, 147), P(2130, 1320), fill: none, stroke: st(ink, 0.8pt))

  // ---- 18 项研究的 p 值曲线 ----
  let xmin = -0.32
  let xmax = 2.55
  let npts = 240
  for s in studies {
    let (nm, mu, se) = s
    let shade = calc.min(1.0, 0.35 + se * 2.2)
    let pts = range(npts + 1).map(i => {
      let x = xmin + i * (xmax - xmin) / npts
      (px(x), py(pval(x, mu, se)))
    })
    draw.line(..pts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb(0, 0, 0, 55%), 0.5pt))
    // 峰值处旋转标签
    txt(px(mu) - 8, py(1.0) + 10, nm, size: 6.4pt, angle: 45deg, anchor: "south-east")
  }

  // ---- 蓝色置信区域 + 红色合并曲线 ----
  let smu = 0.58
  let sse = 0.102
  // 95% CI 边界 x = 0.38, 0.78；蓝色区域覆盖 x∈[0.16,1.0] 下包络
  let fillpts = range(160).map(i => {
    let x = 0.16 + i * 0.84 / 159
    let q = pval(x, smu, sse)
    (px(x), py(q))
  })
  let fillpoly = ((px(0.16), py(0)),) + fillpts + ((px(1.0), py(0)),)
  draw.line(..fillpoly.map(p => P(p.at(0), p.at(1))), fill: rgb("#9fd4e8"), stroke: none, close: true)
  // 合并曲线（粗红）
  let redpts = range(npts + 1).map(i => {
    let x = -0.35 + i * 2.8 / npts
    (px(x), py(pval(x, smu, sse)))
  })
  draw.line(..redpts.map(p => P(p.at(0), p.at(1))), stroke: st(rgb("#e00000"), 2.2pt))

  // ---- 水平虚线 p=0.1/0.05/0.01 ----
  for (p, lab, rlab) in ((0.1, [p = 0.1], [90%-CI]), (0.05, [p = 0.05], [95%-CI]), (0.01, [p = 0.01], [99%-CI])) {
    let y = py(p)
    draw.line(P(150, y), P(2130, y), stroke: st(ink, 0.8pt), dash: (3pt, 2.5pt))
    txt(165, y - 12, lab, size: 7.2pt, anchor: "west")
    txt(2115, y - 12, rlab, size: 7.2pt, anchor: "east")
  }

  // ---- 竖直零线 ----
  ln((px(0), 147), (px(0), 1320), stroke: st(ink, 0.8pt))

  // ---- 坐标刻度 ----
  for x in (0.0, 0.5, 1.0, 1.5, 2.0, 2.5) {
    ln((px(x), 1320), (px(x), 1334), stroke: st(ink, 0.8pt))
    txt(px(x), 1362, str(x), size: 8.6pt)
  }
  for i in range(0, 6) {
    let p = i * 0.2
    ln((150, py(p)), (136, py(p)), stroke: st(ink, 0.8pt))
    txt(120, py(p), str(p), size: 8.0pt, angle: -90deg)
    // 右侧置信水平 1-p
    ln((2130, py(p)), (2144, py(p)), stroke: st(ink, 0.8pt))
    txt(2165, py(p), str(1.0 - p), size: 8.0pt, angle: 90deg)
  }
  txt(48, 730, [P-value], size: 9.5pt, angle: -90deg)
  txt(2285, 730, [Confidence level], size: 9.5pt, angle: 90deg)
  txt(1140, 1435, [Standardised Mean Difference], size: 9.5pt)
})
