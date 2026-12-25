// =====================================================================
// 图 10.1 —— 从总体中抽取的样本示例
// 原图：figures/10.1.png（596×441）
// 左侧大圆为总体（灰色边框、大量红点），右侧小圆为抽取的样本；
// 黑色箭头表示总体中的个体被抽入样本。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "hug_kit_e4.typ": kit, ink, red

#let W = 596
#let H = 441
#let wcm = 13.3
#let K = kit(W, H, wcm)
#let (P, L, line, circle, txt, arrow, bg, st) = (K.P, K.L, K.line, K.circle, K.txt, K.arrow, K.bg, K.st)

#set page(width: wcm * 1cm, height: H * K.u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: L(18), lang: "zh", region: "cn")

#context canvas({
  bg()
  let gray = rgb("#c8c8c8")

  // 总体圆与样本圆
  circle(176, 264, 162, fill: white, c: gray, w: 2.0)
  circle(509, 267, 66, fill: white, c: gray, w: 2.0)
  txt(176, 42, [总体], px: 30)
  txt(509, 168, [样本], px: 30)

  // 总体内的红色个体（确定性伪随机，均匀撒布在圆内）
  let seed = 17
  for i in range(280) {
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let a = calc.rem(seed / 2147483648 * 360, 360)
    seed = calc.rem(seed * 1103515245 + 12345, 2147483648)
    let rr = calc.sqrt(seed / 2147483648) * 154
    let x = 176 + rr * calc.cos(a * 1deg)
    let y = 264 + rr * calc.sin(a * 1deg)
    circle(x, y, 2.7, fill: red, c: red, w: 0.5)
  }

  // 样本内的个体（含被抽中的 6 个黑圈标记点）
  let picked = ((474, 214), (500, 199), (519, 195), (525, 273), (515, 300), (485, 250))
  for (px, py) in picked {
    circle(px, py, 4.2, fill: red, c: red, w: 0.5)
    circle(px, py, 6.2, fill: none, c: black, w: 1.6)
  }
  // 样本内其余红点
  let others = ((462, 235), (486, 222), (505, 225), (534, 225), (548, 250), (545, 287), (530, 308), (500, 322), (478, 308), (463, 285), (470, 265), (498, 278), (490, 295), (541, 267), (475, 245))
  for (px, py) in others {
    circle(px, py, 3.0, fill: red, c: red, w: 0.5)
  }

  // 从总体指向样本的抽取箭头
  let links = (
    ((159, 135), (474, 214)),
    ((147, 173), (500, 199)),
    ((156, 228), (519, 195)),
    ((156, 240), (525, 273)),
    ((36, 280), (515, 300)),
    ((139, 315), (485, 250)),
    ((70, 368), (500, 322)),
  )
  for (a, b) in links {
    arrow(a, b, c: black, w: 2.0, head: 16)
  }
})
