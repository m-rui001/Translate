// 图 2.4：电极表面附近的浓度分布与通量分解（迁移项与扩散项）
// 上图：平衡浓度 c_eq 向电极表面 c_0 的下降，以及电势 φ 的指数上升；
// 下图：正离子、负离子的迁移与扩散通量方向及表达式。原图 1034 × 891 px
#set page(width: 11cm, height: 11 * 891 / 1034 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 15pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1034
#let H = 891
#let CW = 11
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue = rgb("#bcd6ed")
#let c-orange = rgb("#f4b68b")
#let c-frame = rgb("#dcdcdc")

// 实心箭头线段
#let _arrow(a, b, thickness: 2.0pt, scale: 1.6) = {
  draw.line(a, b, stroke: thickness + c-ink,
    mark: (end: (symbol: "stealth", fill: c-ink, scale: scale)))
}
#let pts(list) = list.map(((x, y)) => P(x, y))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 计算域框线和右侧电极边界
  draw.line(..pts(((248, 88), (838, 88), (838, 466), (248, 466), (248, 88))),
    stroke: 1.3pt + c-frame)
  draw.line(P(837, 88), P(837, 466), stroke: 1.8pt + c-ink)
  // 顶部向左的坐标箭头（0 → δ 方向）
  _arrow(P(837, 88), P(593, 88), thickness: 2.0pt, scale: 1.55)

  // 蓝色浓度曲线：主体平台 c_eq，然后在扩散层内线性下降至 c_0
  draw.line(..pts(((39, 170), (248, 170), (833, 411))), stroke: 2.4pt + c-blue)

  // 橙色电势分布曲线：由 0 按指数上升至电极表面
  let phi-curve = ((250, 463), (290, 461), (330, 456), (370, 451), (410, 444),
    (450, 434), (490, 424), (530, 411), (570, 397), (610, 379),
    (650, 356), (690, 330), (730, 298), (770, 260), (810, 214),
    (833, 180))
  draw.line(..pts(phi-curve), stroke: 2.4pt + c-orange)

  // 上图文字
  draw.content(P(262, 46), text(size: 15pt)[$delta$], anchor: "center")
  draw.content(P(525, 51), text(size: 15pt)[$x$], anchor: "center")
  draw.content(P(801, 47), text(size: 15pt)[0], anchor: "center")
  draw.content(P(100, 114), text(size: 15pt)[$c_"eq"$], anchor: "center")
  draw.content(P(868, 421), text(size: 15pt)[$c_0$], anchor: "center")
  draw.content(P(188, 450), text(size: 15pt)[0], anchor: "center")
  draw.content(P(790, 169), text(size: 15pt)[$phi.alt$], anchor: "center")
  draw.content(P(478, 189), text(size: 15pt)[$c = c_"eq" e^(-overline(phi.alt))$], anchor: "center")

  // ---------- 下图：四条通量箭头与公式 ----------
  // 正离子迁移（向左）
  _arrow(P(588, 585), P(408, 585), thickness: 1.8pt, scale: 1.15)
  draw.content(P(660, 589), text(size: 15pt)[$N_+^"mig" = -D_+ c overline(phi.alt)'$], anchor: "west")
  // 正离子扩散（向右）
  _arrow(P(411, 643), P(592, 643), thickness: 1.8pt, scale: 1.15)
  draw.content(P(660, 664), text(size: 15pt)[$N_+^"diff" = -D_+ c'$], anchor: "west")
  // 负离子迁移（向右）
  _arrow(P(276, 760), P(592, 760), thickness: 1.8pt, scale: 1.15)
  draw.content(P(660, 759), text(size: 15pt)[$N_-^"mig" = D_- c overline(phi.alt)'$], anchor: "west")
  // 负离子扩散（向右）
  _arrow(P(276, 824), P(592, 824), thickness: 1.8pt, scale: 1.15)
  draw.content(P(660, 842), text(size: 15pt)[$N_-^"diff" = -D_- c'$], anchor: "west")
})
