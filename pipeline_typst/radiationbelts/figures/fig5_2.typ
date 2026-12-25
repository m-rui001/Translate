// =====================================================================
// 图 5.2 —— 温度各向异性导致的 ∂f/∂α > 0 区域（CeTZ 重绘）
// 原图：pipeline_typst/radiationbelts/figures/fig5_2.png（640×526 px）
// 纵轴 f，横轴 α；品红曲线自左向右先升、后平、再升、最后下降；
// 两处上升沿（∂f/∂α > 0）以紫/蓝晕斑标出，底部写 ∂f/∂α > 0。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 640
#let H = 526
#let u = 10 / W
#set page(width: 10cm, height: H * u * 1cm, margin: 0pt)

#let cmag = rgb("#e83a78")
#let cvio = rgb("#5a4fc0")

#canvas({
  bg(W, H, u)

  // 坐标轴
  arrow((85, 490), (600, 490), u, color: ink, w: lw(2.2, u), scale: 0.9)
  arrow((85, 490), (85, 25), u, color: ink, w: lw(2.2, u), scale: 0.9)
  draw.content(P(50, 195, u), anchor: "center", text(font: sfont, size: 22pt, style: "italic")[f])
  draw.content(P(600, 470, u), anchor: "center", text(font: sfont, size: 15pt)[$α$])

  // 两个上升沿的紫色晕斑（由多层半透明椭圆近似）
  for (cx, cy, w, h) in ((150, 310, 26, 68), (505, 275, 22, 48)) {
    for k in range(0, 5) {
      oval(cx, cy, w - k * 4, h - k * 10, u, fill: rgb("#a9a1d8"), color: none, w: 0pt)
    }
  }

  // 品红曲线
  let pts = (
    (140, 410), (170, 285), (205, 225), (240, 235), (290, 295), (350, 320),
    (410, 325), (460, 320), (495, 295), (525, 225), (555, 240), (590, 305), (625, 455),
  )
  curve(pts, u, color: cmag, w: lw(2.4, u))

  // 公式文字
  draw.content(P(355, 440, u), anchor: "center", text(font: sfont, size: 16pt, fill: cvio)[$(∂f)/(∂α) > 0$])
})
