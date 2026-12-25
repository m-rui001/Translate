// F13116：三维速率-纠缠消耗区域（SD/TP/ED 顶点与 CEF 曲线围成的多色曲面）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下），三维投影为手写斜二测投影
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 11cm, height: 11cm * 760 / 1012, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1012
#let H = 760
#let u = 11 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let gray = rgb("#b0b0b0")

#let T(x, y, body, sz: 24, anchor: "center", rot: 0deg) = draw.content(
  P(x, y), anchor: anchor, rotate(rot, text(font: "Arial", size: L(sz), fill: ink, body))
)

// 三维点 (q, c, e) -> 屏幕像素（斜二测：q 右，c 左下，e 上）
#let Q3(q, c, e) = ((250 + q * 150 - c * 70) * u * 1cm, -(520 + q * 20 + c * 55 - e * 170) * u * 1cm)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 三维坐标轴 =====
  let O = Q3(0, 0, 0)
  let Aq = Q3(3, 0, 0)
  let Ac = Q3(0, 2.6, 0)
  let Ae = Q3(0, 0, 1.5)
  draw.line(O, Aq, stroke: (paint: ink, thickness: L(2.5)))
  draw.line(O, Ac, stroke: (paint: ink, thickness: L(2.5)))
  draw.line(O, Ae, stroke: (paint: ink, thickness: L(2.5)))
  // 刻度
  for i in range(4) {
    let q = i * 1
    draw.line(Q3(q, 0, 0), Q3(q, -0.06, 0), stroke: (paint: ink, thickness: L(2)))
    T(250 + q * 150 - 0.25 * 70 + 0, 520 + q * 20 - 0.25 * 55 + 0.25 * 170, str(q), sz: 22)
  }
  for i in range(4) {
    let c = i * 1
    draw.line(Q3(0, c, 0), Q3(-0.08, c, 0), stroke: (paint: ink, thickness: L(2)))
    T(250 - 0.3 * 150 - c * 70, 520 - 0.3 * 20 + c * 55, str(c), sz: 22)
  }
  for i in range(4) {
    let e = i * 0.5 - 0.5
    let ptx = 250
    let pty = 520 - e * 170
    draw.line(Q3(0, 0, e), Q3(-0.06, 0, e), stroke: (paint: ink, thickness: L(2)))
    T(ptx - 46, pty + 4, str(e), sz: 22)
  }
  T(468, 585, "量子通信速率", sz: 26)
  T(330, 650, "经典通信速率", sz: 26)
  T(120, 250, "纠缠消耗速率", sz: 26, rot: -90deg)

  // ===== 顶点（三维） =====
  let SD = Q3(0.1, 0.2, 1.0)
  let TP = Q3(2.9, 1.0, 1.05)
  let ED = Q3(0.55, 1.7, -0.55)
  let CEF = (step) => {
    let t = step
    let q = 0.6 + 0.35 * t
    let c = 0.55 + 0.15 * calc.sin(t * 3.14)
    let e = 0.05 - 0.35 * t
    Q3(q, c, e)
  }

  // ===== 上表面（红橙色）：SD - TP - CEF 曲线 =====
  let cefPts = range(0, 21).map(i => CEF(i / 20))
  let top = (SD, TP) + cefPts.rev()
  draw.line(..top, close: true, fill: rgb("#e0603a"), stroke: (paint: ink, thickness: L(2)))
  // 侧面：黄（SD-ED-CEF）
  let left = (SD, cefPts.at(0), cefPts.at(20), ED)
  draw.line(..left, close: true, fill: rgb("#e8c060"), stroke: (paint: ink, thickness: L(2)))
  // 侧面：绿（TP-ED-CEF）
  let right = (TP,) + cefPts.rev() + (ED,)
  draw.line(..right, close: true, fill: rgb("#8fd18f"), stroke: (paint: ink, thickness: L(2)))
  // 底面：青（CEF 曲线向 ED 的扇形）
  let fan = (ED,)
  for p in cefPts { fan.push(p) }
  draw.line(..fan, close: true, fill: rgb("#a8e8e8"), stroke: (paint: ink, thickness: L(1.5)))
  // 网格线（红面）
  for i in range(1, 10) {
    let p0 = SD
    let p1 = cefPts.at(i * 2 - 1)
    draw.line(p0, p1, stroke: (paint: rgb("#c04020"), thickness: L(1.2)))
  }
  // CEF 曲线加粗
  draw.line(..cefPts, stroke: (paint: rgb("#1a6e1a"), thickness: L(4)))

  // ===== 标签 =====
  T(250 + 0.1 * 150 - 0.2 * 70 - 24, 520 + 0.1 * 20 + 0.2 * 55 - 1.0 * 170 - 6, "SD", sz: 26)
  T(250 + 2.9 * 150 - 1.0 * 70 + 28, 520 + 2.9 * 20 + 1.0 * 55 - 1.05 * 170 - 6, "TP", sz: 26)
  T(250 + 0.55 * 150 - 1.7 * 70 + 2, 520 + 0.55 * 20 + 1.7 * 55 + 0.55 * 170 + 24, "ED", sz: 26)
  T(250 + 0.775 * 150 - 0.7 * 70 + 46, 520 + 0.775 * 20 + 0.7 * 55 - (-0.125) * 170 + 14, "CEF 曲线", sz: 24)

  // 刻度数字再补齐（坐标轴端点）
  T(410, 575, "3", sz: 22)
  T(250, 600, "2", sz: 22)
})
