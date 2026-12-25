// 图 3.10：理想极化（反应速率受限）下沿电极厚度方向的三个量
// 过电位 η/b 为常数、浓度 c/c₀ 为常数、电流 i/i₀ 线性下降至 L 处为 0；
// 左侧边框带断轴缺口表示纵轴截断。原图 530 × 744 px
#set page(width: 8.5cm, height: 8.5 * 744 / 530 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 23pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 530
#let H = 744
#let CW = 8.5
#let u = CW / W
#let P(x, y) = (x * u, -y * u)
#let c-ink = rgb("#000000")
#let c-blue-l = rgb("#bcd6ed")

// 实心三角箭头（屏幕坐标）
#let _head(tip, dir, len, half, col) = {
  let (tx, ty) = tip
  let (dx, dy) = dir
  let bx = tx - dx * len
  let by = ty - dy * len
  let nx = -dy
  let ny = dx
  draw.line(
    P(bx + nx * half, by + ny * half), P(tx, ty), P(bx - nx * half, by - ny * half),
    close: true, fill: col, stroke: none,
  )
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===================== 三个分布曲线（浅蓝）=====================
  // η/b：常数水平线（y≈103）
  draw.line(P(96, 103), P(483, 103), stroke: 4pt + c-blue-l)
  // c/c₀：常数水平线（y≈335.5）
  draw.line(P(92, 335.5), P(483, 335.5), stroke: 4pt + c-blue-l)
  // i/i₀：从 (94,335.5) 线性下降到 (485,653)
  draw.line(P(94, 335.5), P(485, 653), stroke: 4pt + c-blue-l)

  // ===================== 带断轴缺口的矩形边框 =====================
  // 顶边、右边、底边
  draw.line(
    P(94, 24), P(485, 24), P(485, 654), P(94, 654), P(94, 251.5),
    stroke: 1.2pt + c-ink,
  )
  // 左边：从上到下经过断轴锯齿 (94,211) → (74,222) → (116,238.5) → (94,251.5)
  draw.line(
    P(94, 24), P(94, 211), P(74, 222), P(116, 238.5), P(94, 251.5),
    stroke: 1.2pt + c-ink,
  )

  // ===================== x 方向箭头 =====================
  draw.line(P(281, 690), P(361, 690), stroke: 2.6pt + c-ink)
  _head((381, 690), (1, 0), 20, 11, c-ink)

  // ===================== 文字 =====================
  draw.content(P(331, 70), text(size: 23pt)[$eta \/ b$], anchor: "center")
  draw.content(P(350, 292), text(size: 23pt)[$c \/ c_0$], anchor: "center")
  draw.content(P(327, 457), text(size: 23pt)[$i \/ i_0$], anchor: "center")
  draw.content(P(60, 356), text(size: 23pt)[$1$], anchor: "center")
  draw.content(P(52, 650), text(size: 23pt)[$0$], anchor: "center")
  draw.content(P(82, 686), text(size: 23pt)[$0$], anchor: "center")
  draw.content(P(237, 691), text(size: 23pt)[$x$], anchor: "center")
  draw.content(P(477, 692), text(size: 23pt)[$L$], anchor: "center")
})
