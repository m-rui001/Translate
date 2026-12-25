// 图 12.9 六种动物听阈比较（对数频率轴 0.25–100 kHz，阈值 dB re 20 µPa）
#set page(width: 13cm, height: 7.51cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.4pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 956
#let H = 552
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

// 数据颜色
#let c_sw = rgb("#d04030")
#let c_oi = rgb("#2a8a8a")
#let c_ch = rgb("#e0a020")
#let c_bb = rgb("#6aa82a")
#let c_gh = rgb("#9a4ab0")
#let c_ef = rgb("#2a8ad0")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  let x0 = 96
  let x1 = 900
  let y0 = 30
  let y1 = 440
  // x 对数 0.25..100 kHz
  let fx(f) = x0 + (calc.log(f, base: 10) - calc.log(0.25, base: 10)) / (calc.log(100, base: 10) - calc.log(0.25, base: 10)) * (x1 - x0)
  let fy(v) = y1 - v / 90 * (y1 - y0)
  // 网格
  for v in (0, 10, 20, 30, 40, 50, 60, 70, 80, 90) {
    draw.line(P(x0, fy(v)), P(x1, fy(v)), stroke: 0.3pt + luma(215))
    draw.line(P(x0 - 5, fy(v)), P(x0, fy(v)), stroke: 0.7pt + ink)
    draw.content(P(x0 - 9, fy(v)), anchor: "east", text(size: 7pt, fill: ink)[#v])
  }
  let ticks = ((0.25, "0.25"), (0.5, "0.5"), (0.7, "0.7"), (1, "1"), (2, "2"), (5, "5"), (10, "10"), (15, "15"), (20, "20"), (30, "30"), (40, "40"), (50, "50"), (60, "60"), (70, "70"), (80, "80"), (100, "100"))
  for (f, lab) in ticks {
    let x = fx(f)
    draw.line(P(x, y1), P(x, y1 + 5), stroke: 0.7pt + ink)
    draw.content(P(x, y1 + 15), anchor: "center", text(size: 6.4pt, fill: ink, rotate(55deg, reflow: true)[#lab]))
  }
  draw.line(P(x0, y0), P(x0, y1), stroke: 1.0pt + ink)
  draw.line(P(x0, y1), P(x1, y1), stroke: 1.0pt + ink)
  draw.content(P((x0 + x1) / 2, y1 + 64), anchor: "center", text(size: 9pt, fill: ink)[对数频率（kHz）])
  draw.content(P(26, (y0 + y1) / 2), anchor: "center", text(size: 9pt, fill: ink, rotate(-90deg, reflow: true)[听阈（dB re. 20 µPa）]))

  // 六条曲线数据
  let data = (
    (c_sw, "金丝燕", ((0.25, 72), (0.5, 55), (0.7, 47), (1, 39), (2, 29), (5, 24), (10, 19), (15, 14), (20, 10), (30, 15), (40, 22), (50, 28), (60, 33), (80, 38), (100, 43))),
    (c_oi, "油鸱", ((1, 22), (2, 10), (5, 6), (10, 2), (15, 0), (20, 4), (30, 8), (40, 12), (50, 15), (60, 18), (80, 40))),
    (c_ch, "黑顶山雀", ((0.5, 62), (0.7, 52), (1, 45), (2, 35), (5, 43), (10, 45), (15, 48), (20, 52), (30, 58), (40, 62), (50, 66), (60, 70), (80, 72))),
    (c_bb, "大棕蝠", ((5, 45), (10, 38), (15, 42), (20, 20), (30, 12), (40, 18), (50, 60), (60, 62), (80, 40), (100, 38))),
    (c_gh, "大菊头蝠", ((5, 34), (10, 28), (15, 18), (20, 4), (30, 3), (40, 5), (50, 12), (60, 8), (70, 50), (80, 45), (100, 55))),
    (c_ef, "埃及果蝠", ((2, 30), (5, 45), (10, 42), (15, 38), (20, 32), (30, 36), (40, 38), (50, 28), (60, 55), (70, 68), (80, 72), (100, 68))),
  )
  for (col, name, pts) in data {
    let pp = pts.map(((f, v)) => P(fx(f), fy(v)))
    draw.line(..pp, stroke: 1.4pt + col)
    for (f, v) in pts {
      // 小方块标记
      draw.rect(P(fx(f) - 2.2, fy(v) - 2.2), P(fx(f) + 2.2, fy(v) + 2.2), fill: col, stroke: none)
    }
  }
  // 曲线文字标签
  draw.content(P(fx(0.28), fy(78)), anchor: "west", text(size: 7pt, fill: c_sw)[金丝燕])
  draw.content(P(fx(0.42), fy(20)), anchor: "west", text(size: 7pt, fill: c_oi)[油鸱])
  draw.content(P(fx(0.48), fy(66)), anchor: "west", text(size: 7pt, fill: c_ch)[黑顶山雀])
  draw.content(P(fx(0.60), fy(63)), anchor: "west", text(size: 7pt, fill: c_ch)[（非回声定位）])
  draw.content(P(fx(9), fy(76)), anchor: "west", text(size: 7pt, fill: c_bb)[大棕蝠])
  draw.content(P(fx(35), fy(44)), anchor: "west", text(size: 7pt, fill: c_gh)[大菊头蝠])
  draw.content(P(fx(22), fy(56)), anchor: "west", text(size: 7pt, fill: c_ef)[埃及果蝠])
})
