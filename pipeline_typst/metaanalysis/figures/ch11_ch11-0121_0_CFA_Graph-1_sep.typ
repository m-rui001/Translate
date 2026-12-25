// ============================================================
// 图 11.8 睡眠问题问卷的验证性因子分析（CFA）模型图
// 原图：ch11_ch11-0121_0_CFA_Graph-1_sep.png（1456×1222）
// 两个潜变量 f_Insomnia / f_Lassitude（相关 cor）、5 个观测指标及残差方差。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1456
#let H = 1222
#let k = kit(W, H, wcm: 13.0, font: "Times New Roman")
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let arr = k.arr
#let dot = k.dot

#set page(width: 13.0cm, height: 13.0cm * H / W, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 10pt, lang: "zh", region: "cn")

// 圆形上方的自环（表示因子方差固定为 1）
#let loop-top(cx, base-y) = {
  draw.catmull(P(cx - 40, base-y), P(cx - 55, base-y - 35), P(cx - 20, base-y - 55),
    P(cx + 20, base-y - 55), P(cx + 55, base-y - 35), P(cx + 40, base-y),
    stroke: st(ink, 1.6pt))
  ln((cx - 20, base-y - 8), (cx - 40, base-y), stroke: st(ink, 1.6pt))
  ln((cx - 44, base-y - 14), (cx - 40, base-y), stroke: st(ink, 1.6pt))
  ln((cx + 20, base-y - 8), (cx + 40, base-y), stroke: st(ink, 1.6pt))
  ln((cx + 44, base-y - 14), (cx + 40, base-y), stroke: st(ink, 1.6pt))
}
// 矩形下方的残差方差自环
#let loop-bottom(cx, base-y) = {
  draw.catmull(P(cx - 30, base-y), P(cx - 45, base-y + 32), P(cx - 15, base-y + 55),
    P(cx + 15, base-y + 55), P(cx + 45, base-y + 32), P(cx + 30, base-y),
    stroke: st(ink, 1.6pt))
  ln((cx - 12, base-y + 10), (cx - 30, base-y), stroke: st(ink, 1.6pt))
  ln((cx - 34, base-y + 14), (cx - 30, base-y), stroke: st(ink, 1.6pt))
  ln((cx + 12, base-y + 10), (cx + 30, base-y), stroke: st(ink, 1.6pt))
  ln((cx + 34, base-y + 14), (cx + 30, base-y), stroke: st(ink, 1.6pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 潜变量圆 ----
  dot(430, 318, 88, fill: white, stroke: st(ink, 2.2pt))
  txt(430, 318, [$f_("Insomnia")$], size: 19pt)
  dot(1098, 318, 88, fill: white, stroke: st(ink, 2.2pt))
  txt(1098, 318, [$f_("Lassitude")$], size: 19pt)

  // ---- 因子方差自环与标签 1 ----
  loop-top(430, 232)
  txt(443, 124, [1], size: 16pt)
  loop-top(1098, 232)
  txt(1108, 124, [1], size: 16pt)

  // ---- 两因子相关双箭头弧 ----
  let arc = range(0, 40).map(i => {
    let t = i / 39
    let x = 460 + 650 * t
    let y = 200 - 62 * calc.sin(t * calc.pi)
    (x, y)
  })
  draw.line(..arc.map(p => P(p.at(0), p.at(1))), stroke: st(ink, 1.6pt))
  ln((458, 194), (472, 212), stroke: st(ink, 1.6pt))
  ln((472, 212), (485, 202), stroke: st(ink, 1.6pt))
  ln((1106, 196), (1094, 214), stroke: st(ink, 1.6pt))
  ln((1094, 214), (1080, 203), stroke: st(ink, 1.6pt))
  txt(790, 105, [$"cor"_("Ins,Las")$], size: 22pt)

  // ---- 观测指标方框 ----
  let boxes = (
    (30, 280, [Sleep Quality], [var_Q]),
    (308, 558, [Sleep Latency], [var_L]),
    (594, 844, [Sleep Efficiency], [var_E]),
    (884, 1134, [Daytime\ Dysfunction], [var_D]),
    (1160, 1410, [Hypersomnia], [var_H]),
  )
  for b in boxes {
    let (x0, x1, lab, vlab) = b
    draw.rect(P(x0, 880), P(x1, 1000), fill: rgb("#d9d9d9"), stroke: st(ink, 2.2pt))
    txt((x0 + x1) / 2, 940, lab, size: 17pt)
    let cx = (x0 + x1) / 2
    loop-bottom(cx, 1000)
    txt(cx, 1138, vlab, size: 22pt)
  }

  // ---- 因子载荷路径 ----
  arr((392, 394), (164, 878), t: 1.8pt, scale: 0.55)
  arr((430, 406), (432, 878), t: 1.8pt, scale: 0.55)
  arr((482, 396), (713, 878), t: 1.8pt, scale: 0.55)
  arr((1030, 394), (1007, 878), t: 1.8pt, scale: 0.55)
  arr((1128, 396), (1283, 878), t: 1.8pt, scale: 0.55)
})
