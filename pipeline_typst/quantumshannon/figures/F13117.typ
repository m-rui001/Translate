// F13117：两幅时间共享（time-sharing）下的量子/纠缠通信率区域图（(a) 与 (b) 两面板）
// AI 手写 CeTZ 矢量重绘：坐标沿用原图像素（左上原点，y 向下）
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 14cm, height: 14cm * 836 / 1915, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "zh", region: "cn")

#let W = 1915
#let H = 836
#let u = 14 / W
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#let L(px) = px * u * 28.3465pt

#let ink = rgb("#111111")
#let gray = rgb("#9a9a9a")
#let dkc = rgb("#c04040")

#let T(x, y, body, sz: 22, anchor: "center", rot: 0deg) = draw.content(
  P(x, y), anchor: anchor, rotate(rot, text(font: "Arial", size: L(sz), fill: ink, body))
)
#let Legend(x0, y0, x1, y1, t1, t2) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: L(2)))
  T((x0 + x1) / 2, y0 + 26, t1, sz: 20)
  draw.line(P(x0 + 12, y0 + 46), P(x1 - 12, y0 + 46), stroke: (paint: dkc, thickness: L(2), dash: "dashed"))
  T((x0 + x1) / 2, y0 + 68, t2, sz: 20)
  draw.line(P(x0 + 12, y0 + 88), P(x1 - 12, y0 + 88), stroke: (paint: dkc, thickness: L(2)))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ===== (a) 左面板：横轴 Quantum communication rate，纵轴 Entanglement consumption rate =====
  // 绘图框 x 150..940, y 65..705
  draw.rect(P(150, 65), P(940, 705), fill: none, stroke: (paint: ink, thickness: L(2)))
  for i in range(7) {
    let x = 150 + i * (790 / 6)
    draw.line(P(x, 695), P(x, 705), stroke: (paint: ink, thickness: L(2)))
    T(x, 728, ("0", "0.2", "0.4", "0.6", "0.8", "1.0", "1.2").at(i), sz: 20)
  }
  for i in range(10) {
    let y = 705 - i * (640 / 9)
    draw.line(P(150, y), P(160, y), stroke: (paint: ink, thickness: L(2)))
    T(138, y + 2, ("0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8", "0.9").at(i), sz: 20, anchor: "end")
  }
  // 时间共享线（从 (0,1) 向 x 轴各点辐射的虚线）
  let xmaxs = (0.1, 0.3, 0.55, 0.75, 0.9, 1.0, 1.1)
  for i in range(7) {
    let xm = 150 + xmaxs.at(i) / 1.2 * 790
    draw.line(P(150, 65), P(xm, 705), stroke: (paint: dkc, thickness: L(2), dash: "dashed"))
  }
  draw.line(P(150, 65), P(150, 705), stroke: (paint: ink, thickness: L(3)))
  // 上包络实线
  draw.line(P(150, 65), P(350, 705), stroke: (paint: ink, thickness: L(3)))
  T(520, 790, "(a)", sz: 26)
  T(540, 825, "量子通信速率", sz: 24)
  T(70, 385, "纠缠消耗速率", sz: 24, rot: -90deg)
  Legend(560, 75, 860, 185, "经典增强量子编码", "时分复用")

  // ===== (b) 右面板：横轴 Quantum communication rate，纵轴 Entanglement consumption rate =====
  // 绘图框 x 1090..1840, y 65..705
  draw.rect(P(1090, 65), P(1840, 705), fill: none, stroke: (paint: ink, thickness: L(2)))
  for i in range(7) {
    let x = 1090 + i * (750 / 6)
    draw.line(P(x, 695), P(x, 705), stroke: (paint: ink, thickness: L(2)))
    T(x, 728, ("1.0", "1.1", "1.2", "1.3", "1.4", "1.5", "1.6").at(i), sz: 20)
  }
  for i in range(9) {
    let y = 705 - i * (640 / 8)
    draw.line(P(1090, y), P(1100, y), stroke: (paint: ink, thickness: L(2)))
    T(1078, y + 2, ("0", "0.1", "0.2", "0.3", "0.4", "0.5", "0.6", "0.7", "0.8").at(i), sz: 20, anchor: "end")
  }
  // 从 (1,1) 向左下辐射的虚线（汇聚于 x=1 处）
  for i in range(7) {
    let ym = 65 + (i / 6) * 560
    draw.line(P(1090, 705), P(1840, ym), stroke: (paint: dkc, thickness: L(2), dash: "dashed"))
  }
  draw.line(P(1090, 65), P(1090, 705), stroke: (paint: ink, thickness: L(3)))
  draw.line(P(1090, 65), P(1840, 65), stroke: (paint: ink, thickness: L(3)))
  T(1465, 790, "(b)", sz: 26)
  T(1465, 825, "量子通信速率", sz: 24)
  T(1010, 385, "纠缠消耗速率", sz: 24, rot: -90deg)
  Legend(1420, 600, 1780, 710, "纠缠辅助经典编码", "时分复用")
})
