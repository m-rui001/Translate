// PAM 聚类轮廓图（k=5，n=60），各簇样本的轮廓系数柱与簇汇总。原图 960×960。
#set page(width: 12cm, height: 12cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#let rot = rotate
#let u = 12.0 / 960
#let P(x, y) = (x * u, -y * u)
#let rnd(i, k) = calc.abs(calc.fract(calc.sin(i * 12.9898 + k * 78.233) * 4375453))
// 5 个簇的轮廓系数序列（从大到小，近似原图）
#let clusters = (
  (12, (0.30, 0.30, 0.29, 0.29, 0.28, 0.27, 0.27, 0.26, 0.22, 0.17, 0.14, 0.09)),
  (10, (0.29, 0.28, 0.27, 0.25, 0.23, 0.20, 0.18, 0.16, 0.13, 0.09)),
  (13, (0.28, 0.28, 0.27, 0.26, 0.24, 0.19, 0.17, 0.12, 0.11, 0.10, 0.10, -0.04, -0.05)),
  (13, (0.34, 0.30, 0.26, 0.24, 0.22, 0.20, 0.17, 0.17, 0.16, 0.10, 0.09, 0.08, 0.02)),
  (12, (0.52, 0.51, 0.50, 0.50, 0.49, 0.48, 0.46, 0.45, 0.44, 0.42, 0.41, 0.39)),
)
// 坐标：x 轴 0..1 映射到 202..728；y 每个样本条高约 9.5px，从 140 开始
#let x0 = 202
#let x1 = 728
#let ytop = 138
#let barh = 10.0
#let gap = 13.0
#let px(v) = x0 + v * (x1 - x0)

#canvas(length: 1cm, {
  import draw: *
  draw.rect(P(0, 0), P(960, 960), fill: white, stroke: none)
  // 标题与顶部说明
  draw.content(P(24, 46), text(size: 9.6pt, weight: "bold")[聚类轮廓图 cluster::pam(x = t(mat), k = 5)], anchor: "west")
  draw.content(P(186, 84), text(size: 8.9pt)[n = 60], anchor: "center")
  draw.content(P(700, 82), text(size: 8.9pt)[5 clusters C#sub[j]], anchor: "center")
  draw.content(P(642, 116), text(size: 8.1pt)[j :  n#sub[j] | ave#sub[i∈Cj] s#sub[i]], anchor: "west")
  // 簇汇总（右侧）
  let summaries = (
    ("1 :  12 | 0.22", 196),
    ("2 :  10 | 0.09", 290),
    ("3 :  13 | 0.17", 386),
    ("4 :  13 | 0.20", 484),
    ("5 :  12 | 0.44", 628),
  )
  for (s, yy) in summaries {
    draw.content(P(780, yy), text(size: 8.6pt)[#s], anchor: "west")
  }
  // 逐簇画水平条
  let y = ytop
  for (cnt, vals) in clusters {
    for v in vals {
      // 负值向左延伸；正值向右
      draw.rect(P(calc.min(0, v) * (x1 - x0) + x0, y), P(calc.max(0, v) * (x1 - x0) + x0, y + barh - 3), fill: rgb("#b0b0b0"), stroke: none)
      y += barh
    }
    y += gap
  }
  // 坐标轴（底部）
  let ybase = 850
  draw.line(P(x0, ybase), P(x1, ybase), stroke: 2pt + black)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(px(v), ybase), P(px(v), ybase - 12), stroke: 2pt + black)
    draw.content(P(px(v), ybase + 30), text(size: 8.9pt)[#v], anchor: "center")
  }
  draw.content(P((x0 + x1) / 2, 913), text(size: 9.2pt)[Silhouette width s#sub[i]], anchor: "center")
  draw.content(P(360, 946), text(size: 8.6pt)[平均轮廓宽度：0.23], anchor: "center")
})
