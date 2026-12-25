// ============================================================
// 图 5.4 不同 I² 估计方法下的森林图对比（逐一剔除研究）
// 原图：ch05_ch05-0236_0_forestesi2_col_sep.png（1060×412）
// 左图按效应量排序，右图按 I² 排序；绿色带为 0.4–0.8，虚线为总体效应。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink, gridc

#let W = 1060
#let H = 412
#let k = kit(W, H, wcm: 12.0)
#let P = k.P
#let txt = k.txt
#let ln = k.ln
#let dot = k.dot
#let vline = k.vline
#let hline = k.hline

#set page(width: 12.0cm, height: 12.0cm * H / W, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.2pt, lang: "zh", region: "cn")

// 每行：名称、点估计、CI 下限、CI 上限、I²
#let left-rows = (
  ("剔除 DanitzOrsillo", 0.51, 0.37, 0.65, 48),
  ("剔除 Shapiro et al.", 0.52, 0.37, 0.68, 55),
  ("剔除 Kang et al.", 0.54, 0.38, 0.70, 60),
  ("剔除 Gallego et al.", 0.57, 0.39, 0.74, 64),
  ("剔除 Call et al.", 0.57, 0.40, 0.74, 64),
  ("剔除 Frogeli et al.", 0.57, 0.40, 0.75, 64),
  ("剔除 Song & Lindquist", 0.57, 0.40, 0.75, 65),
  ("剔除 Warncke et al.", 0.58, 0.40, 0.75, 65),
  ("剔除 Ratanasiripong", 0.58, 0.41, 0.75, 65),
  ("剔除 Phang et al.", 0.58, 0.40, 0.75, 65),
  ("剔除 Hazlett-Stevens & Oren", 0.58, 0.40, 0.76, 65),
  ("剔除 Rasanen et al.", 0.58, 0.41, 0.76, 65),
  ("剔除 Lever Taylor et al.", 0.59, 0.41, 0.76, 65),
  ("剔除 Frazier et al.", 0.59, 0.41, 0.77, 65),
  ("剔除 Cavanagh et al.", 0.59, 0.42, 0.77, 64),
  ("剔除 Hintz et al.", 0.60, 0.42, 0.77, 64),
  ("剔除 Kuhlmann et al.", 0.60, 0.44, 0.77, 61),
  ("剔除 de Vibe et al.", 0.61, 0.44, 0.77, 58),
)
#let right-rows = (
  ("剔除 DanitzOrsillo", 0.51, 0.37, 0.65, 48),
  ("剔除 Shapiro et al.", 0.52, 0.37, 0.68, 55),
  ("剔除 de Vibe et al.", 0.61, 0.44, 0.77, 58),
  ("剔除 Kang et al.", 0.54, 0.38, 0.70, 60),
  ("剔除 Kuhlmann et al.", 0.60, 0.44, 0.77, 61),
  ("剔除 Hintz et al.", 0.60, 0.42, 0.77, 64),
  ("剔除 Gallego et al.", 0.57, 0.39, 0.74, 64),
  ("剔除 Call et al.", 0.57, 0.40, 0.74, 64),
  ("剔除 Frogeli et al.", 0.57, 0.40, 0.75, 64),
  ("剔除 Cavanagh et al.", 0.59, 0.42, 0.77, 64),
  ("剔除 Song & Lindquist", 0.57, 0.40, 0.75, 65),
  ("剔除 Warncke et al.", 0.58, 0.40, 0.75, 65),
  ("剔除 Frazier et al.", 0.59, 0.41, 0.77, 65),
  ("剔除 Lever Taylor et al.", 0.59, 0.41, 0.76, 65),
  ("剔除 Phang et al.", 0.58, 0.40, 0.76, 65),
  ("剔除 Hazlett-Stevens & Oren", 0.58, 0.40, 0.76, 65),
  ("剔除 Rasanen et al.", 0.58, 0.41, 0.76, 65),
  ("剔除 Ratanasiripong", 0.58, 0.41, 0.75, 65),
)

// 绘制一个森林图面板
#let panel(x0, title, rows) = {
  let ytop = 45
  let dy = 15.8
  let xscale = 270
  let xp(v) = x0 + (v - 0.4) * xscale
  // 绿色置信带 0.4–0.8
  draw.rect(P(xp(0.4), 40), P(xp(0.8), 40 + rows.len() * dy + 2), fill: rgb("#9be59b"), stroke: none)
  // 标题
  txt(x0 + 120, 20, title, size: 9pt, weight: "bold")
  // 行
  for i in range(rows.len()) {
    let (name, est, lo, hi, i2) = rows.at(i)
    let y = ytop + i * dy
    txt(x0 - 20, y, name, size: 5.6pt, anchor: "east")
    ln((xp(lo), y), (xp(hi), y), stroke: st(rgb("#111111"), 0.8pt))
    ln((xp(lo), y - 2.2), (xp(lo), y + 2.2), stroke: st(rgb("#111111"), 0.8pt))
    ln((xp(hi), y - 2.2), (xp(hi), y + 2.2), stroke: st(rgb("#111111"), 0.8pt))
    dot(xp(est), y, 2.2, fill: rgb("#1a3ae0"))
    txt(xp(0.8) + 8, y, [$hat(theta) = #est [#lo–#hi]; I^2 = #i2%$], size: 5.2pt, anchor: "west")
  }
  // 竖直虚线（总体效应）
  vline(xp(0.58), 42, 40 + rows.len() * dy, col: rgb("#333333"), t: 0.6pt, dash: (2pt, 2pt))
  // 坐标轴
  ln((xp(0.4), 40 + rows.len() * dy + 4), (xp(1.0), 40 + rows.len() * dy + 4), stroke: st(ink, 0.7pt))
  for t in (0.4, 0.6, 0.8, 1.0) {
    ln((xp(t), 40 + rows.len() * dy + 4), (xp(t), 40 + rows.len() * dy + 9), stroke: st(ink, 0.7pt))
    txt(xp(t), 40 + rows.len() * dy + 20, str(t), size: 7pt)
  }
  txt(x0 + 120, 395, [效应量（随机效应模型）], size: 8pt)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  panel(215, [按效应量排序], left-rows)
  panel(745, [按 $I^2$ 排序], right-rows)
})
