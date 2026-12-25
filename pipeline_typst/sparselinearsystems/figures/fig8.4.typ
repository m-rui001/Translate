// =====================================================================
// 图 8.4 —— 顶点支配示意（CeTZ 手工重绘）
// 原图：pipeline_typst/sparselinearsystems/figures/fig8.4.png（419×349 px）
//
// 内容：顶点 $w$ 被顶点 $u$ 支配：$w$ 的邻居集合包含于 $u$ 的闭邻域。
// $v'$ 不是 $u$ 或 $w$ 的邻居；$v''$ 同时是 $u$ 和 $w$ 的邻居；
// $v'''$ 是 $w$ 的邻居但不是 $u$ 的邻居。边为：
//   w-v'', w-u, w-v''', v''-u, v'''-v'。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 419
#let H = 349
#let u = 10 / W
#set page(width: 10cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 10pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#151515")
#let r = 26

#let pos = (
  w: (208, 42), vp: (364, 302), vpp: (52, 146), vppp: (364, 146),
  u: (208, 302),
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  for (a, b) in (("w", "vpp"), ("w", "u"), ("w", "vppp"), ("vpp", "u"), ("vppp", "vp")) {
    draw.line(P(..pos.at(a)), P(..pos.at(b)), stroke: 1.1pt + ink)
  }

  let labels = (w: $w$, vp: $v'$, vpp: $v''$, vppp: $v'''$, u: $u$)
  for (k, p) in pos {
    draw.circle(P(..p), radius: r * u, fill: white, stroke: 1.1pt + ink)
    draw.content(P(..p), anchor: "center", text(size: 16pt, fill: ink, labels.at(k)))
  }
})
