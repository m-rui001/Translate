// 图 10.4 声音惊跳反射（ASR）测量：上方为束缚小鼠与声刺激装置照片示意，下方为 ASR 幅值-刺激级曲线
#set page(width: 9.379cm, height: 12.225cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 854
#let H = 1124
#let u = 9 / W
#let P(x, y) = ((x + 18) * u, -(y + 18) * u)
#let ink = luma(20)
#let gl = luma(225)
#let blue = rgb("#3a5fa8")

// 小鼠剪影（侧视，用于照片示意）
#let mouse(cx, cy, s: 1.0) = {
  let body = ()
  for i in range(32) {
    let a = i * 11.25deg
    body.push(P(cx + calc.cos(a) * 92 * s, cy + calc.sin(a) * 48 * s))
  }
  draw.line(..body, close: true, fill: rgb("#c9b8a8"), stroke: 0.8pt + luma(90))
  // 头
  draw.line(..(P(cx + 60 * s, cy - 20 * s), P(cx + 128 * s, cy - 6 * s), P(cx + 118 * s, cy + 22 * s), P(cx + 50 * s, cy + 26 * s)), close: true, fill: rgb("#d0bfae"), stroke: 0.7pt + luma(100))
  // 耳
  draw.circle(P(cx + 74 * s, cy - 34 * s), radius: 20 * s * u, fill: rgb("#e0c8c0"), stroke: 0.6pt + luma(110))
  draw.circle(P(cx + 98 * s, cy - 22 * s), radius: 15 * s * u, fill: rgb("#e0c8c0"), stroke: 0.6pt + luma(110))
  // 眼
  draw.circle(P(cx + 106 * s, cy - 4 * s), radius: 5 * s * u, fill: luma(60), stroke: none)
  // 尾
  draw.line(..(P(cx - 88 * s, cy + 6 * s), P(cx - 150 * s, cy + 28 * s), P(cx - 170 * s, cy + 12 * s)), stroke: 5pt + rgb("#c9a8a0"))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 上：小鼠固定装置（照片示意） =====
  draw.rect(P(0, 0), P(854, 532), fill: rgb("#cfc7bc"), stroke: none)
  // 平台/管状固定器
  draw.rect(P(120, 90), P(720, 470), fill: rgb("#e0d8cc"), stroke: 1.2pt + luma(110))
  draw.rect(P(160, 120), P(690, 440), fill: rgb("#d0c4b4"), stroke: 0.8pt + luma(130))
  // 束带（黄色）
  draw.rect(P(480, 100), P(508, 460), fill: rgb("#d8c84a"), stroke: 0.8pt + luma(120))
  draw.rect(P(230, 100), P(256, 460), fill: rgb("#d8c84a"), stroke: 0.8pt + luma(120))
  // 小鼠身体（蜷伏）
  mouse(410, 300, s: 1.15)
  // 头部固定/喇叭（左侧黑色圆）
  draw.circle(P(160, 270), radius: 55 * u, fill: luma(35), stroke: 1.5pt + luma(20))
  draw.circle(P(186, 270), radius: 28 * u, fill: luma(75), stroke: 1.0pt + luma(30))
  // 信号线（白色）
  draw.line(..(P(660, 480), P(760, 520), P(680, 650), P(640, 700), P(640, 760), P(760, 760), P(830, 730)), stroke: 3pt + luma(120))
  draw.line(..(P(660, 480), P(760, 520), P(680, 650), P(640, 700), P(640, 760), P(760, 760), P(830, 730)), stroke: 1.5pt + white)
  // 右侧设备
  draw.rect(P(730, 420), P(854, 530), fill: luma(190), stroke: 1.0pt + ink)

  // ===== 下：ASR 曲线 =====
  let x0 = 150
  let x1 = 810
  let y0 = 590
  let y1 = 1050
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.0pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.0pt + ink)
  // 映射：x 0..100 dB；y 0..250
  let fx(v) = x0 + v / 100 * (x1 - x0)
  let fy(v) = y1 - v / 250 * (y1 - y0)
  for v in range(0, 6).map(i => i * 50) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.35pt + gl)
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.6pt + ink)
    draw.content(P(x0 - 8, fy(v)), anchor: "east", text(size: 10pt, fill: ink)[#v])
  }
  for v in (0, 20, 40, 60, 80, 100) {
    draw.line(P(fx(v), y1), P(fx(v), y1 + 5), stroke: 0.6pt + ink)
    draw.content(P(fx(v), y1 + 18), anchor: "center", text(size: 10pt, fill: ink)[#v])
  }
  draw.content(P((x0 + x1) / 2, y1 + 44), anchor: "center", text(size: 12pt, fill: ink)[刺激强度（dB）])
  draw.content(P(28, (y0 + y1) / 2), anchor: "center", text(size: 12pt, fill: ink, rotate(-90deg, reflow: true)[ASR 幅值（mV）]))
  // 曲线：基线约 30，70-80 dB 快速上升到 220 后平台
  // 多只小鼠浅灰线
  for k in range(0, 8) {
    let pts = ()
    for i in range(0, 201) {
      let s = i / 200 * 100
      let amp = 40 + k * 5
      let v = amp + (200 - amp * 0.4) / (1 + calc.exp(-(s - (76 + k * 1.3)) / 4.2)) + 8 * calc.sin(i * 0.2 + k)
      pts.push(P(fx(s), fy(calc.max(10, calc.min(240, v)))))
    }
    draw.line(..pts, stroke: 1.0pt + luma(165))
  }
  // 均值主线（蓝）
  let pm = ()
  for i in range(0, 201) {
    let s = i / 200 * 100
    let v = 35 + 195 / (1 + calc.exp(-(s - 77) / 4.4))
    pm.push(P(fx(s), fy(v)))
  }
  draw.line(..pm, stroke: 2.2pt + blue)
  // 图例
  draw.line(P(590, 630), P(660, 630), stroke: 2.2pt + blue)
  draw.content(P(670, 630), anchor: "west", text(size: 10pt, fill: ink)[均值])
  draw.line(P(590, 660), P(660, 660), stroke: 1.0pt + luma(165))
  draw.content(P(670, 660), anchor: "west", text(size: 10pt, fill: ink)[个体])
})
