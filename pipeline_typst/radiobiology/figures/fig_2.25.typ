// =====================================================================
// 图 2.25 —— 急性放射综合征三种死亡类型（脑型/胃肠型/造血型）的
// 剂量–时间关系曲线（LD50 随暴露后时间下降）。
// 原图：fig_2.25.png（933×570 px）
// 纯 CeTZ：Dose 0–100 Gy、Time 0–50 days 坐标轴、橙色阈值曲线、
// 三个紫色标签带、器官示意图与 Therapy 虚线。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 933
#let H = 570
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "zh")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#6a3d8c")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ============ 坐标轴 ============
  let x0 = 150
  let y0 = 500
  let x1 = 830
  let y1 = 40
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.4pt)
  draw.line(P(x0, y0), P(x1, y0), stroke: 1.4pt)
  // 剂量刻度 0,20,40,60,80
  for d in (0, 20, 40, 60, 80) {
    let y = y0 - d / 80 * (y0 - 90)
    draw.line(P(x0, y), P(x0 - 6, y), stroke: 1pt)
    T(x0 - 22, y, str(d), size: 11pt)
  }
  // 时间刻度 0,2,6,10,20,30,40,50
  for t in (0, 2, 6, 10, 20, 30, 40, 50) {
    let x = x0 + t / 50 * (x1 - x0)
    draw.line(P(x, y0), P(x, y0 + 6), stroke: 1pt)
    T(x, y0 + 22, str(t), size: 11pt)
  }
  draw.content(P(38, 270), text(size: 13pt, rotate(-90deg, reflow: true)[剂量 (Gy)]), anchor: "center")
  T(490, 548, [时间（天）], size: 14pt, weight: "bold")

  // ============ 橙色曲线 ============
  // 数据点（时间, 剂量）
  let data = ((0, 75), (1, 70), (2, 58), (3, 48), (5, 44), (7, 42), (9, 40), (11, 36), (13, 28), (15, 21), (17, 19), (20, 15), (24, 14), (29, 14), (32, 12), (34, 10), (38, 7), (42, 6), (48, 6))
  let px(t) = x0 + t / 50 * (x1 - x0)
  let py(d) = y0 - d / 80 * (y0 - 90)
  // 平滑折线（用折线足够）
  for i in range(data.len() - 1) {
    let a = data.at(i)
    let b = data.at(i + 1)
    draw.line(P(px(a.at(0)), py(a.at(1))), P(px(b.at(0)), py(b.at(1))), stroke: (paint: rgb("#e08020"), thickness: 3.4pt))
  }

  // Therapy 蓝色虚线
  draw.line(P(x0, py(9.5)), P(820, py(9.5)), stroke: (paint: rgb("#2f6fa0"), thickness: 1.2pt, dash: "dotted"))
  T(210, py(9.5) - 14, [治疗], size: 13pt, fill: rgb("#2f6fa0"))

  // ============ 三个死亡类型标签带 ============
  // 脑型
  draw.rect(P(180, 192), P(400, 240), fill: rgb("#6a3d8c"), stroke: none)
  T(290, 216, [脑型死亡], size: 15pt, fill: white)
  // 脑图标（简化为椭圆+脑沟）
  draw.circle(P(455, 185), radius: 32 * u, fill: rgb("#e8d8f0"), stroke: (paint: purple, thickness: 1.4pt))
  for k in range(3) {
    draw.line(P(438, 170 + k * 12), P(470, 165 + k * 12), stroke: (paint: purple, thickness: 1pt))
  }
  draw.line(P(455, 160), P(452, 205), stroke: (paint: purple, thickness: 1.4pt))
  // 黑色线段（指示）
  draw.line(P(175, 130), P(200, 195), stroke: (paint: black, thickness: 2.4pt))
  draw.line(P(290, 265), P(335, 360), stroke: (paint: black, thickness: 2.4pt))

  // 胃肠型
  draw.rect(P(350, 320), P(605, 368), fill: rgb("#6a3d8c"), stroke: none)
  T(478, 344, [胃肠型死亡], size: 15pt, fill: white)
  // 胃肠简画（小肠管）
  draw.line(P(650, 200), P(650, 260), stroke: (paint: purple, thickness: 4pt))
  draw.line(P(650, 260), P(665, 270), stroke: (paint: purple, thickness: 3pt))
  // 胃
  draw.circle(P(668, 285), radius: 16 * u, fill: rgb("#e8d8f0"), stroke: (paint: purple, thickness: 1.4pt))
  // 肠管
  for k in range(3) {
    draw.line(P(650, 315 + k * 14), P(680, 310 + k * 14), stroke: (paint: purple, thickness: 3pt))
  }
  draw.line(P(650, 200), P(698, 188), stroke: (paint: purple, thickness: 2.4pt))

  // 造血型
  draw.rect(P(565, 405), P(800, 453), fill: rgb("#6a3d8c"), stroke: none)
  T(682, 429, [造血型死亡], size: 15pt, fill: white)
  // 细胞团图标（右下）
  draw.circle(P(865, 420), radius: 52 * u, fill: rgb("#e8d8f0"), stroke: (paint: rgb("#b89ac8"), thickness: 1.2pt))
  for i in range(30) {
    let a = i * 137deg
    let rr = 8 + calc.rem(i * 13, 34)
    draw.circle(P(865 + rr * calc.cos(a) * 0.9, 420 + rr * calc.sin(a) * 0.9), radius: 5 * u, fill: rgb("#9a6ab0"), stroke: none)
  }
  // 黑色指示线
  draw.line(P(650, 390), P(720, 405), stroke: (paint: black, thickness: 2.4pt))
})
