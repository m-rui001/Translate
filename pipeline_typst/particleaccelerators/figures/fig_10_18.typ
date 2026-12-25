// 图 10.19  KEK 150 MeV DFD 偶极三重态中平面二维场（左，三维曲面）与极网格划分（右）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 8.04cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt)
#let W = 1359
#let H = 728
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 伪彩图颜色（紫→蓝→红→橙→黄）
#let cmap(t) = {
  let t = calc.max(0, calc.min(1, t))
  if t < 0.25 { color.mix((rgb("#7a1f8a"), (1 - (t * 4)) * 100%), (rgb("#3a2fb0"), (t * 4) * 100%)) }
  else if t < 0.5 { color.mix((rgb("#3a2fb0"), (1 - ((t - 0.25) * 4)) * 100%), (rgb("#b03a8a"), ((t - 0.25) * 4) * 100%)) }
  else if t < 0.75 { color.mix((rgb("#b03a8a"), (1 - ((t - 0.5) * 4)) * 100%), (rgb("#e0602a"), ((t - 0.5) * 4) * 100%)) }
  else { color.mix((rgb("#e0602a"), (1 - ((t - 0.75) * 4)) * 100%), (rgb("#f0d020"), ((t - 0.75) * 4) * 100%)) }
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：三维曲面（斜投影） =================
  // 基座平行四边形（X 轴向右上斜，Y 轴向右下斜）
  let base = ((92, 432), (330, 298), (1020, 520), (782, 654))
  draw.line(..base.map(p => P(p.at(0), p.at(1))), close: true, stroke: (paint: black, thickness: 0.9pt), fill: none)
  // 坐标轴文字
  draw.content(P(40, 398), anchor: "west", text(11pt)[X [cm]])
  draw.content(P(150, 446), anchor: "west", text(11pt)[420])
  draw.content(P(640, 690), anchor: "center", text(11pt)[Y [cm]])
  for k in range(0, 7) {
    let t = k / 6
    draw.content(P(330 + t * 690, 620 + t * 22), anchor: "north", text(8pt)[#(k * 50)])
    draw.line(P(330 + t * 690, 592 + t * 26), P(334 + t * 690, 606 + t * 26), stroke: 0.6pt)
  }
  // 竖直 B 轴（左侧）
  draw.line(P(38, 424), P(38, 120), stroke: 0.8pt)
  for k in range(0, 6) {
    let y = 424 - k * 60
    let lab = 15 - k * 5
    draw.line(P(38, y), P(50, y), stroke: 0.6pt)
    draw.content(P(32, y), anchor: "east", text(8pt)[#lab])
  }
  draw.content(P(8, 92), anchor: "west", text(11pt)[B [kG]])
  // 曲面：以斜投影方式绘制一个"槽形"曲面（中部凹槽，两端平台）
  // 生成网格高度场并分片填色
  let sx = 92
  let sy = 432
  let ax = 238   // X 方向（右上）
  let ay = -134
  let bx = 690   // Y 方向（右下）
  let by = 222
  // 高度函数：双槽（沿 X 方向两端高、中间有平台），沿 Y 方向中央为凹槽
  let hgt(uu, vv) = {
    // uu∈[0,1]（X 方向 420..400），vv∈[0,1]（Y 方向 0..300）
    let base = -6 + 10 * calc.exp(-calc.pow((uu - 0.35) / 0.28, 2)) + 5 * calc.exp(-calc.pow((uu - 0.85) / 0.3, 2))
    let well = -16 * calc.exp(-calc.pow((vv - 0.42) / 0.18, 2)) * (0.5 + 0.5 * calc.exp(-calc.pow((uu - 0.6) / 0.5, 2)))
    base + well
  }
  // 沿网格面片画矩形（从后往前）
  for i in range(0, 30) {
    for j in range(0, 32) {
      let u0 = i / 30; let u1 = (i + 1) / 30
      let v0 = j / 32; let v1 = (j + 1) / 32
      let h = (hgt(u0, v0) + hgt(u1, v1)) / 2
      // 只画环带区域（模拟网格面片），略去边缘
      if u0 > 0.12 and u0 < 0.93 and v0 > 0.04 and v0 < 0.96 {
        let pt(xx, yy) = {
          let z = hgt(xx, yy) * 4.2
          (sx + xx * ax + yy * bx, sy + xx * ay + yy * by - z)
        }
        let p00 = pt(u0, v0); let p10 = pt(u1, v0); let p11 = pt(u1, v1); let p01 = pt(u0, v1)
        let col = cmap((h + 20) / 38)
        draw.line(P(p00.at(0), p00.at(1)), P(p10.at(0), p10.at(1)), P(p11.at(0), p11.at(1)), P(p01.at(0), p01.at(1)),
          close: true, fill: col, stroke: (paint: col, thickness: 0.25pt))
      }
    }
  }
  // 曲面上的高亮脊（橙色平台示意）
  // ================= 右：极网格（散射点阵） =================
  let rx0 = 1062
  let rx1 = 1340
  let ry0 = 16
  let ry1 = 662
  draw.rect(P(rx0, ry0), P(rx1, ry1), stroke: (paint: black, thickness: 0.9pt), fill: none)
  // 横轴 X 410..430，纵轴 Y 0..300（步长 50）
  draw.line(P(rx0, ry1), P(rx1, ry1), stroke: 0.8pt)
  draw.line(P(rx0, ry1), P(rx0, ry0), stroke: 0.8pt)
  for k in range(0, 7) {
    let y = ry1 - k * (ry1 - ry0) / 6
    draw.line(P(rx0, y), P(rx0 + 8, y), stroke: 0.6pt)
    draw.content(P(rx0 - 8, y), anchor: "east", text(8pt)[#(k * 50)])
  }
  draw.content(P(rx0 + 40, ry1 + 26), anchor: "center", text(8pt)[X [cm]])
  draw.content(P(rx0 - 8, ry1 + 26), anchor: "east", text(8pt)[410])
  draw.content(P(rx1 - 14, ry1 + 26), anchor: "center", text(8pt)[430])
  draw.content(P(1022, (ry0 + ry1) / 2), anchor: "center", text(10pt, rotate(-90deg)[Y [cm]]))
  // 极网格点：沿弯曲条带分布（X 随 Y 增大而增大）
  let purp = rgb("#5a3a9a")
  for row in range(0, 100) {
    let t = row / 99
    let yv = t * 296
    // 条带中心线：X 从 412（底部）到 425（顶部），宽度随 Y 略变
    let cx2 = 412 + 12.5 * t + 1.2 * calc.sin(t * 3)
    let half = 9.5 + 1.2 * t
    let n = 22
    for col in range(0, n) {
      let s = col / (n - 1) * 2 - 1
      let xv = cx2 + s * half
      let px = rx0 + (xv - 410) / 20 * (rx1 - rx0)
      let py = ry1 - yv / 300 * (ry1 - ry0)
      draw.circle(P(px, py), radius: 0.9 * u, fill: purp, stroke: none)
    }
  }
})
