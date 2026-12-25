// 图 12.16 鼠海豚声束的垂直方向图：左 前庭气囊充气（声束窄且上偏），右 前庭气囊排气（声束宽而居中）；极坐标，径向 dB
#set page(width: 12.5cm, height: 6.29cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1000
#let H = 503
#let u = 12.5 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 极坐标声束图
#let beam(cx, cy, R, rmax, degmax, peak_offset, peak_width, label) = {
  // 同心圆（dB）
  for db in (10, 20, 30, 40) {
    let r = R * db / rmax
    let cpts = ()
    for i in range(0, 73) {
      let a = i * 5deg
      cpts.push(P(cx + calc.sin(a) * r, cy - calc.cos(a) * r))
    }
    draw.line(..cpts, close: true, stroke: 0.4pt + luma(190))
    draw.content(P(cx - 3, cy - r - 3), anchor: "east", text(size: 6.2pt, fill: luma(110))[#db])
  }
  // 角度射线 -90..90 每 30°
  for ang in (-90, -60, -30, 0, 30, 60, 90) {
    let a = ang * 1deg
    let x = cx + calc.sin(a) * R
    let y = cy - calc.cos(a) * R
    draw.line(P(cx, cy), P(x, y), stroke: 0.35pt + luma(200))
    draw.content(P(cx + calc.sin(a) * (R + 22), cy - calc.cos(a) * (R + 22)), anchor: "center", text(size: 6.4pt, fill: ink)[#ang])
  }
  // 声束曲线：r(θ) = dB（0 dB at peak）
  let pts = ()
  for i in range(0, 121) {
    let th = -65 + i * 130 / 120
    let d = th - peak_offset
    let db = calc.max(3, rmax - 40 * calc.pow(calc.abs(d / peak_width), 1.6))
    let r = R * db / rmax
    pts.push(P(cx + calc.sin(th * 1deg) * r, cy - calc.cos(th * 1deg) * r))
  }
  draw.line(..pts, stroke: 1.8pt + ink)
  draw.content(P(cx, cy + R + 44), anchor: "center", text(size: 8.4pt, fill: ink)[#label])
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左图
  beam(250, 230, 170, 40, 65, -12, 20, "前庭气囊排空")
  // 右图
  beam(750, 230, 170, 40, 65, 2, 46, "前庭气囊充气")
  // 角度说明
  draw.content(P(500, 490), anchor: "center", text(size: 7.4pt, fill: luma(100))[相对体轴角度（度）；径向尺度：相对幅值（dB）])
})
