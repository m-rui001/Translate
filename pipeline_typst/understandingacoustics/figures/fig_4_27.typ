// =====================================================================
// 图 4.27 —— 剪切变形与体积压缩变形示意（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_27.png（796×408 px）
//
// 左：上下两块刚性板相对错动（剪切），斜四边形侧边倾斜；
// 右：上下板相向运动（压缩），侧面中部向外鼓出。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 796
#let H = 408
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 2.2pt)
#let thin = stroke(paint: ink, thickness: 1.3pt)

// 阴影水平板（上下面为斜线）
#let hatched-bar(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), stroke: thin, fill: white)
  let x = x0 + 4
  while x < x1 {
    let ax = x
    let bx = calc.min(x1, x + (y1 - y0))
    let ay = y1
    let by = y1 - (bx - ax)
    if ax < x1 {
      draw.line(P(ax, ay), P(bx, by), stroke: thin)
    }
    x += 15
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左：剪切变形 =================
  // 上下板
  hatched-bar(120, 115, 330, 132)
  hatched-bar(170, 272, 377, 290)
  // 两侧倾斜边
  draw.line(P(122, 132), P(170, 272), stroke: st)
  draw.line(P(330, 132), P(377, 272), stroke: st)
  // 上板左向力箭头
  draw.line(P(122, 118), P(5, 118), stroke: st, mark: (end: "stealth", scale: 0.9))
  // 下板右向力箭头
  draw.line(P(378, 292), P(485, 292), stroke: st, mark: (end: "stealth", scale: 0.9))

  // ================= 右：压缩变形 =================
  // 上下板
  hatched-bar(585, 112, 760, 130)
  hatched-bar(585, 268, 760, 286)
  // 左侧鼓出边
  let left = ()
  let right = ()
  for i in range(0, 41) {
    let t = i / 40
    let y = 130 + (268 - 130) * t
    let bulge = 48 * calc.sin(calc.pi * t)
    left.push(P(585 - bulge, y))
    right.push(P(760 + bulge, y))
  }
  draw.line(..left, stroke: st)
  draw.line(..right, stroke: st)
  // 上方向下箭头
  draw.line(P(680, 6), P(680, 106), stroke: st, mark: (end: "stealth", scale: 0.9))
  // 下方向上箭头
  draw.line(P(680, 400), P(680, 294), stroke: st, mark: (end: "stealth", scale: 0.9))
})
