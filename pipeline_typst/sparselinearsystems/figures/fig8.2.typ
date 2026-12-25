// =====================================================================
// 图 8.2 —— 不可区分顶点示意（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig8.2.png（503×252 px）
//
// 内容：说明定理 8.1 的图。顶点 $u=(252,210)$ 与 $w=(252,4)$ 在 $cal(G)$
// 中不可区分；$u$ 与 $w$ 均与 $r$、$v''$ 以及彼此相邻，即
// $"adj"_cal(G)(u) = {r, w, v''}$、$"adj"_cal(G)(w) = {r, u, v''}$。
// 另有顶点 $s,t$（只与 $v''$ 相连）与 $v'$（只与 $r$ 相连）。
// 注：原图顶部截去了一部分，顶点 $w$ 与 $v'$ 的圆在画布顶部被裁剪，
// 这里按原图位置绘制（圆心贴近 y=4），以保持像素对照关系。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 503
#let H = 252
#let u = 11 / W
#set page(width: 11cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")
#let r = 26

#let pos = (
  s: (44, 54), t: (44, 158),
  vpp: (174, 108), w: (252, 4), u: (252, 210),
  r: (460, 106), vp: (458, 4),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 所有无向边（先画边，再用白色圆覆盖圆心部分）
  for (a, b) in (
    ("s", "vpp"), ("t", "vpp"), ("vpp", "w"), ("vpp", "u"),
    ("w", "u"), ("w", "r"), ("u", "r"), ("r", "vp"),
  ) {
    draw.line(P(..pos.at(a)), P(..pos.at(b)), stroke: 1.3pt + ink)
  }

  // 顶点：圆 + 数学标签
  let labels = (
    s: $s$, t: $t$, vpp: $v''$, w: $w$, u: $u$, r: $r$, vp: $v'$,
  )
  for (k, p) in pos {
    let rr = if k == "vp" { 30 } else { r }
    draw.circle(P(..p), radius: rr * u, fill: white, stroke: 1.3pt + ink)
    draw.content(P(..p), anchor: "center", text(size: 18pt, fill: ink, labels.at(k)))
  }
})
