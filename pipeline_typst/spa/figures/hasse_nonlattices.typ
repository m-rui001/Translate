// =====================================================================
// 图 4.x —— 不构成格的有限偏序的 Hasse 图（原图 hasse_nonlattices.png，690×219 px）
// 原 PNG 仅截到上半部分，这里依据原书完整图补全两个非格偏序：
//   左：两个共享顶点的菱形连成链（6 点）；
//   右：上下各一对左右节点、中间交叉连线（6 点）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 12.0
#let PW = 690
#let PH = 219
#let u = W / PW
#let P(x, y) = (x * u, -y * u)

#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 11pt, lang: "zh", region: "cn")

#let nd(x, y) = draw.circle(P(x, y), radius: 5.5 * u, fill: black, stroke: none)
#let ed(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: 1.1pt)

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---- 左：尾部 + 菱形 + 尾部 ----
  let a = (150, 78); let b = (205, 122); let c = (258, 78)
  let e = (290, 122); let f = (345, 78); let g = (270, 182)
  for p in (a, b, c, e, f, g) { nd(p.at(0), p.at(1)) }
  ed(a, b); ed(b, c); ed(b, g); ed(c, e); ed(g, e); ed(e, f)

  // ---- 右：偏序（含交叉边），不构成格 ----
  let t = (490, 40); let ul = (445, 98); let ur = (535, 98)
  let ll = (445, 150); let lr = (535, 150); let bt = (490, 200)
  for p in (t, ul, ur, ll, lr, bt) { nd(p.at(0), p.at(1)) }
  ed(t, ul); ed(t, ur)
  ed(ul, ll); ed(ur, lr)
  ed(ul, lr); ed(ur, ll)
  ed(ll, bt); ed(lr, bt)
})
