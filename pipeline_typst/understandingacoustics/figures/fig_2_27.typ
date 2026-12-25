// =====================================================================
// 图 2.27 —— 两个拍频/调制波包（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_27.png（544×403 px）
//
// 上：高频载波、包络呈周期性起伏（节点约在 x=130、370）；
// 下：低频载波、包络节点在 x≈20、270、540。两幅均为振幅调制波形。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 544
#let H = 403
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")

// 分段线性插值：给定控制点 ((x, val), ...)，返回 x 处的值
#let interp(pts, x) = {
  let v = pts.last().at(1)
  for i in range(0, pts.len() - 1) {
    let (x0, v0) = pts.at(i)
    let (x1, v1) = pts.at(i + 1)
    if x >= x0 and x <= x1 {
      v = v0 + (v1 - v0) * (x - x0) / (x1 - x0)
      break
    }
  }
  v
}

// 包络控制点
#let env-top = ((0, 72.0), (30, 80.0), (80, 62.0), (125, 12.0), (160, 30.0), (190, 60.0), (240, 84.0), (285, 62.0), (325, 22.0), (370, 8.0), (410, 30.0), (455, 56.0), (500, 76.0), (544, 72.0))
#let env-bot = ((0, 8.0), (50, 22.0), (80, 48.0), (120, 58.0), (165, 62.0), (200, 40.0), (235, 16.0), (270, 8.0), (310, 12.0), (345, 36.0), (380, 40.0), (415, 54.0), (445, 58.0), (480, 42.0), (510, 28.0), (544, 16.0))

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 上波形：高频载波，周期约 17px，基线 y=90
  let pts1 = ()
  for i in range(0, 544 * 2 + 1) {
    let x = i / 2
    let amp = interp(env-top, x)
    let y = 90 - amp * calc.cos(2 * calc.pi * (x - 8) / 17.2)
    pts1.push(P(x, y))
  }
  draw.line(..pts1, stroke: stroke(paint: ink, thickness: 1.2pt))

  // 下波形：低频载波，周期约 25.8px，基线 y=302
  let pts2 = ()
  for i in range(0, 544 * 2 + 1) {
    let x = i / 2
    let amp = interp(env-bot, x)
    let y = 302 - amp * calc.cos(2 * calc.pi * (x - 5) / 25.8)
    pts2.push(P(x, y))
  }
  draw.line(..pts2, stroke: stroke(paint: ink, thickness: 1.2pt))
})
