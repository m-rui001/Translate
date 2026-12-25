// =====================================================================
// 图 8.3 —— 最小度不可区分顶点示意（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig8.3.png（264×430 px）
//
// 内容：顶点 $u,w$ 位于顶部，$s,t$ 位于中部，$r,v$ 位于底部。
// $u$ 与 $w$ 都具有最小度 $"mdeg" = 3$ 且在 $cal(G)$ 中不可区分；
// 图由上下两条水平边、左右两条竖边、中间水平边以及四条斜边组成：
//   u-w, u-s, u-t, w-s, w-t, s-t, s-r, s-v, t-r, t-v, r-v。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 264
#let H = 430
#let u = 8.5 / W
#set page(width: 8.5cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")
#let r = 25

#let pos = (
  u: (42, 44), w: (218, 42),
  s: (44, 216), t: (218, 216),
  r: (44, 388), v: (216, 388),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 全部无向边：水平边、竖边、对角边
  let edges = (
    ("u", "w"), ("u", "s"), ("u", "t"), ("w", "s"), ("w", "t"),
    ("s", "t"), ("s", "r"), ("s", "v"), ("t", "r"), ("t", "v"), ("r", "v"),
  )
  for (a, b) in edges {
    draw.line(P(..pos.at(a)), P(..pos.at(b)), stroke: 1.2pt + ink)
  }

  // 顶点与数学标签
  let labels = (u: $u$, w: $w$, s: $s$, t: $t$, r: $r$, v: $v$)
  for (k, p) in pos {
    draw.circle(P(..p), radius: r * u, fill: white, stroke: 1.2pt + ink)
    draw.content(P(..p), anchor: "center", text(size: 17pt, fill: ink, labels.at(k)))
  }
})
