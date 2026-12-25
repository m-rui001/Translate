// ============================================================
// 图 8-1：反射与折射术语
// 入射光线 i、反射光线 r、透射光线 t、法线 n / -n，
// 入射角/反射角 θ1 与折射角 θ2；两种介质折射率 η1、η2。
// 坐标沿用原图 849×413 像素。
// ============================================================
#set page(width: 849pt, height: 413pt, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let eta2-fill = rgb(233, 243, 222)
#let eta2-edge = rgb(190, 210, 60)

// 角度弧采样
#let arc-pts(cx, cy, r, t0, t1, steps: 20) = {
  let pts = ()
  for i in range(steps + 1) {
    let t = (t0 + (t1 - t0) * i / steps) * calc.pi / 180
    pts += (P(cx + r * calc.cos(t), cy + r * calc.sin(t)),)
  }
  pts
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 413), fill: white, stroke: none)

  // 介质 2 区域与界面
  draw.rect(P(112, 200), P(775, 355), fill: eta2-fill, stroke: none)
  draw.line(P(112, 200), P(775, 200), stroke: 3pt + eta2-edge)
  draw.line(P(112, 200), P(775, 200), stroke: 1.2pt + black)

  // 交点
  let O = (465, 200)
  // 入射光线
  draw.line(P(245, 78), P(O.at(0), O.at(1)), stroke: 2pt + black)
  draw.content(P(330, 118), anchor: "center", text(size: 28pt, style: "italic")[i])
  // 反射光线
  draw.line(P(O.at(0), O.at(1)), P(695, 82), stroke: 2pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  draw.content(P(618, 118), anchor: "center", text(size: 28pt, style: "italic")[r])
  // 透射光线
  draw.line(P(O.at(0), O.at(1)), P(590, 332), stroke: 2pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  draw.content(P(558, 292), anchor: "center", text(size: 28pt, style: "italic")[t])
  // 入射方向的虚线延长
  draw.line(P(O.at(0), O.at(1)), P(568, 250), stroke: (paint: black, thickness: 1.2pt, dash: "dashed"))

  // 法线 n 与 -n
  draw.line(P(O.at(0), O.at(1)), P(465, 108), stroke: 2pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  draw.line(P(O.at(0), O.at(1)), P(465, 296), stroke: 2pt + black, mark: (end: "stealth", scale: 0.75, fill: black))
  draw.content(P(478, 105), anchor: "west", text(size: 28pt, style: "italic")[n])
  draw.content(P(436, 310), anchor: "center", text(size: 28pt, style: "italic")[-n])

  // 角度弧与标注 θ1、θ1、θ2
  draw.line(..arc-pts(465, 200, 78, 205, 248), stroke: 1.3pt + black)
  draw.content(P(450, 160), anchor: "center", text(size: 24pt)[$θ_1$])
  draw.line(..arc-pts(465, 200, 58, 294, 335), stroke: 1.3pt + black)
  draw.content(P(494, 158), anchor: "center", text(size: 24pt)[$θ_1$])
  draw.line(..arc-pts(465, 200, 58, 70, 102), stroke: 1.3pt + black)
  draw.content(P(492, 240), anchor: "center", text(size: 24pt)[$θ_2$])

  // 折射率标注
  draw.content(P(172, 180), anchor: "center", text(size: 26pt, style: "italic")[$η_1$])
  draw.content(P(150, 222), anchor: "center", text(size: 26pt, style: "italic")[$η_2$])

  // 底部绿色分隔线
  draw.line(P(14, 394), P(836, 394), stroke: 4pt + rgb(0, 71, 49))
})
