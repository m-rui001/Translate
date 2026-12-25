// 图 10.19 大象低频听觉：左 1000 Hz 心理测量函数，中 Weber 分数随频率，右 听阈随频率，旁附大象照片示意
#set page(width: 14.446cm, height: 5.568cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1129
#let H = 413
#let u = 14 / W
#let P(x, y) = ((x + 18) * u, -(y + 18) * u)
#let ink = luma(20)

// 大象剪影
#let elephant(cx, cy, s: 1.0) = {
  // 身体
  let body = ()
  for i in range(0, 33) {
    let a = i * 11.25deg
    body.push(P(cx + calc.cos(a) * 62 * s, cy + calc.sin(a) * 42 * s))
  }
  draw.line(..body, close: true, fill: luma(95), stroke: 1.0pt + luma(60))
  // 头
  draw.circle(P(cx + 58 * s, cy - 6 * s), radius: 34 * s * u, fill: luma(95), stroke: 1.0pt + luma(60))
  // 耳
  draw.line(..(P(cx + 40 * s, cy - 28 * s), P(cx + 62 * s, cy - 40 * s), P(cx + 58 * s, cy + 8 * s), P(cx + 36 * s, cy + 6 * s)), close: true, fill: luma(80), stroke: 0.9pt + luma(55))
  // 象鼻
  draw.line(..(P(cx + 86 * s, cy - 4 * s), P(cx + 86 * s, cy + 30 * s), P(cx + 74 * s, cy + 56 * s), P(cx + 82 * s, cy + 64 * s)), stroke: 10pt + luma(95))
  // 腿
  for lx in (-42, -18, 18, 44) {
    draw.line(P(cx + lx * s, cy + 30 * s), P(cx + lx * s, cy + 70 * s), stroke: 14pt + luma(90))
  }
  // 象牙
  draw.line(..(P(cx + 80 * s, cy + 10 * s), P(cx + 100 * s, cy + 22 * s), P(cx + 110 * s, cy + 18 * s)), stroke: 3pt + luma(230))
  // 尾
  draw.line(P(cx - 62 * s, cy - 4 * s), P(cx - 78 * s, cy + 26 * s), stroke: 2.5pt + luma(80))
  // 眼
  draw.circle(P(cx + 66 * s, cy - 10 * s), radius: 3 * s * u, fill: luma(200), stroke: none)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ===== 面板 1：1000 Hz 心理测量 =====
  let x0 = 30
  let x1 = 300
  let y0 = 30
  let y1 = 330
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 1.0pt + ink)
  let fx1(v) = x0 + (v - 40) / 80 * (x1 - x0)
  let fy1(v) = y1 - v / 100 * (y1 - y0)
  for v in (0, 20, 40, 60, 80, 100) {
    draw.line(P(x0, fy1(v)), P(x1, fy1(v)), stroke: 0.25pt + luma(215))
    draw.content(P(x0 - 3, fy1(v)), anchor: "east", text(size: 6.4pt, fill: ink)[#v])
  }
  for v in (40, 60, 80, 100, 120) {
    draw.line(P(fx1(v), y1), P(fx1(v), y1 + 4), stroke: 0.6pt + ink)
    draw.content(P(fx1(v), y1 + 12), anchor: "center", text(size: 6.4pt, fill: ink)[#v])
  }
  draw.content(P((x0 + x1) / 2, y1 + 28), anchor: "center", text(size: 7pt, fill: ink)[刺激级（dB SPL）])
  draw.content(P(10, (y0 + y1) / 2), anchor: "center", text(size: 7pt, fill: ink, rotate(-90deg, reflow: true)[正确率（%）]))
  draw.content(P((x0 + x1) / 2, y0 - 10), anchor: "center", text(size: 6.4pt, fill: ink)[1000 Hz])
  let ps = ((50, 8), (62, 15), (72, 30), (80, 55), (86, 78), (94, 92), (105, 100), (115, 100))
  let pp = ps.map(((a, b)) => P(fx1(a), fy1(b)))
  // 平滑连线（分段）
  draw.line(..pp, stroke: 1.4pt + ink)
  for (a, b) in ps { draw.circle(P(fx1(a), fy1(b)), radius: 2.4 * u, fill: ink, stroke: none) }

  // ===== 面板 2：Weber 分数 =====
  let x2 = 360
  let x3 = 640
  draw.rect(P(x2, y0), P(x3, y1), fill: white, stroke: 1.0pt + ink)
  let fy2(v) = y1 - v / 1.0 * (y1 - y0)
  for v in (0.0, 0.2, 0.4, 0.6, 0.8, 1.0) {
    draw.line(P(x2, fy2(v)), P(x3, fy2(v)), stroke: 0.25pt + luma(215))
    draw.content(P(x2 - 3, fy2(v)), anchor: "east", text(size: 6.4pt, fill: ink)[#v])
  }
  let wf = ((63, 0.78), (125, 0.72), (250, 0.48), (500, 0.34), (1000, 0.28), (2000, 0.26), (4000, 0.45))
  // 对数频率位置
  let fx2(f) = x2 + (calc.log(f, base: 10) - calc.log(60, base: 10)) / (calc.log(4000, base: 10) - calc.log(60, base: 10)) * (x3 - x2)
  for (f, lab) in ((63, "63"), (125, "125"), (250, "250"), (500, "500"), (1000, "1000"), (2000, "2000"), (4000, "4000")) {
    let x = fx2(f)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: 0.6pt + ink)
    draw.content(P(x, y1 + 12), anchor: "center", text(size: 6.0pt, fill: ink)[#lab])
  }
  draw.content(P((x2 + x3) / 2, y1 + 28), anchor: "center", text(size: 7pt, fill: ink)[频率（Hz）])
  draw.content(P(x2 - 42, (y0 + y1) / 2), anchor: "center", text(size: 7pt, fill: ink, rotate(-90deg, reflow: true)[韦伯分数]))
  let wp = wf.map(((f, v)) => P(fx2(f), fy2(v)))
  draw.line(..wp, stroke: 1.4pt + ink)
  for (f, v) in wf { draw.circle(P(fx2(f), fy2(v)), radius: 2.4 * u, fill: ink, stroke: none) }

  // ===== 面板 3：听阈 =====
  let x4 = 700
  let x5 = 980
  draw.rect(P(x4, y0), P(x5, y1), fill: white, stroke: 1.0pt + ink)
  let fy3(v) = y1 - (v - 0) / 80 * (y1 - y0)
  for v in (0, 20, 40, 60, 80) {
    draw.line(P(x4, fy3(v)), P(x5, fy3(v)), stroke: 0.25pt + luma(215))
    draw.content(P(x4 - 3, fy3(v)), anchor: "east", text(size: 6.4pt, fill: ink)[#v])
  }
  let fx3(f) = x4 + (calc.log(f, base: 10) - calc.log(60, base: 10)) / (calc.log(8000, base: 10) - calc.log(60, base: 10)) * (x5 - x4)
  for (f, lab) in ((63, "63"), (125, "125"), (250, "250"), (500, "500"), (1000, "1000"), (2000, "2000"), (4000, "4000"), (8000, "8000")) {
    let x = fx3(f)
    draw.line(P(x, y1), P(x, y1 + 4), stroke: 0.6pt + ink)
    draw.content(P(x, y1 + 12), anchor: "center", text(size: 5.8pt, fill: ink)[#lab])
  }
  draw.content(P((x4 + x5) / 2, y1 + 28), anchor: "center", text(size: 7pt, fill: ink)[频率（Hz）])
  draw.content(P(x4 - 42, (y0 + y1) / 2), anchor: "center", text(size: 7pt, fill: ink, rotate(-90deg, reflow: true)[听阈（dB SPL]))
  let th = ((63, 62), (125, 48), (250, 38), (500, 28), (1000, 16), (2000, 12), (4000, 20), (8000, 38))
  let tp = th.map(((f, v)) => P(fx3(f), fy3(v)))
  draw.line(..tp, stroke: 1.4pt + ink)
  for (f, v) in th { draw.circle(P(fx3(f), fy3(v)), radius: 2.4 * u, fill: ink, stroke: none) }

  // ===== 右：大象照片示意 =====
  draw.rect(P(1020, 20), P(1120, 330), fill: rgb("#a8b888"), stroke: 1.0pt + luma(130))
  elephant(1068, 200, s: 0.85)
})
