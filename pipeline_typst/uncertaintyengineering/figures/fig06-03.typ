// =====================================================================
// 图 6.3 —— 三种桁架拓扑与杆件/作动器布置 (a)(b)(c)
// 原图：figures/fig06-03.png（1013×277）
// 说明：左侧为固定墙面（斜线），灰箭头为外力，黑/灰线段区分各杆件；
//       (c) 中灰色胶囊为作动器。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1013
#let H = 277
#let wcm = 15.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, style: "normal") = draw.content(
  P(x, y), text(size: size, fill: fill, style: style, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt, paint: black) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, paint))
#let joint(x, y, r: 4) = draw.circle(P(x, y), radius: r * u, fill: white, stroke: st(0.8pt, black))
// 墙面（竖线 + 斜线阴影）
#let wall(x, y0, y1) = {
  ln((x, y0), (x, y1), t: 1pt)
  for k in range(int((y1 - y0) / 9)) {
    ln((x, y0 + k * 9 + 2), (x - 11, y0 + k * 9 + 8), t: 0.6pt)
  }
}
// 自由力箭头（灰色，上/下）
#let force(x, y, dir: 1, len: 42) = draw.line(
  P(x, y), P(x, y + dir * len), stroke: st(2.4pt, rgb("#999999")),
  mark: (end: "stealth", fill: rgb("#999999"), scale: 0.55),
)

// 通用拓扑：局部原点 (ox,0)
#let topology(ox, mode: "a") = {
  let L = 34       // 左墙
  let xs = (L, 112, 190, 272)
  let yt = 34
  let yb = 160
  // 墙
  wall(L, yt - 12, yb + 12)
  // 节点：左列 (x0,yt),(x0,yb)；右列 x2,x3 的上下
  let n = (
    (L, yt), (xs.at(1) + 6, yt), (xs.at(2) + 6, yt), (xs.at(3), yt),
    (L, yb), (xs.at(1) + 6, yb), (xs.at(2) + 6, yb), (xs.at(3), yb),
  )
  let (A, B, C, D, E, F, G, H) = n
  let seg(a, b, t: 2.2, col: rgb("#111111")) = {
    let p = (ox + a.at(0), a.at(1))
    let q = (ox + b.at(0), b.at(1))
    ln(p, q, t: t, paint: col)
  }
  if mode == "a" {
    // 顶弦、底弦、三根竖杆、交叉斜杆
    seg(A, D, t: 2.4)
    seg(E, H, t: 2.4)
    seg(A, E, t: 2.0)
    seg(B, F, t: 2.0)
    seg(C, G, t: 2.0)
    seg(D, H, t: 2.0)
    seg(A, F, t: 2.0)
    seg(B, G, t: 2.0)
    seg(A, G, t: 2.0)
    seg(B, H, t: 2.0)
    seg(E, B, t: 2.0)
    seg(F, C, t: 2.0)
    seg(F, D, t: 2.0)
    seg(G, D, t: 2.0)
  } else {
    // 顶弦、左竖、底弦、3 根竖杆、2 根斜撑
    seg(A, D, t: 2.4)
    seg(A, E, t: 2.0)
    if mode == "c" {
      // 底弦左段为作动器（灰色胶囊）
      ln((ox + E.at(0) + 18, E.at(1)), (ox + F.at(0) - 8, F.at(1)), t: 7pt, paint: rgb("#9a9a9a"))
      seg(F, H, t: 2.4)
    } else {
      seg(E, H, t: 2.4)
    }
    seg(A, F, t: 2.0)
    seg(B, F, t: 2.0)
    seg(B, E, t: 2.0)
    seg(C, G, t: 2.0)
    seg(D, H, t: 2.0)
    seg(C, H, t: 2.0)
  }
  // 节点圆
  for p in n { joint(ox + p.at(0), p.at(1)) }
  // 受力箭头：顶右、底中、底右（向下），顶部中间向上（支座反力）
  force(ox + D.at(0), yt - 14, dir: 1, len: 44)
  force(ox + G.at(0), yb + 6, dir: 1, len: 38)
  force(ox + H.at(0), yb + 6, dir: 1, len: 38)
  force(ox + H.at(0) + 14, yb + 6, dir: 1, len: 52)
  force(ox + C.at(0), yt - 4, dir: -1, len: 38)
  force(ox + F.at(0), yt - 4, dir: -1, len: 30)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  topology(0, mode: "a")
  txt(180, 250, [(a)], size: 13pt)
  topology(330, mode: "b")
  txt(510, 250, [(b)], size: 13pt)
  topology(660, mode: "c")
  txt(840, 250, [(c)], size: 13pt)
})
