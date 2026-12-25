// 图 4.14 脉冲信号的三项时频度量：(A) 波形与 -3/-10 dB 时长 (B) 累积能量与 T5/T95 (C) 功率谱与 -3/-10 dB 带宽
#set page(width: 9.2cm, height: (9.2 * 940 / 736) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.6pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 736
#let H = 940
#let u = 9.2 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)
#let blue = rgb("#1f3fa8")
#let red = rgb("#d02020")
#let gl = luma(195)

// 坐标轴框
#let frame(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: 0.8pt + ink)
  for i in range(1, 5) {
    let x = x0 + i / 5 * (x1 - x0)
    draw.line(P(x, y0), P(x, y1), stroke: 0.4pt + gl)
  }
  for i in range(1, 4) {
    let y = y1 - i / 4 * (y1 - y0)
    draw.line(P(x0, y), P(x1, y), stroke: 0.4pt + gl)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= A 面板 =================
  let ax0 = 120
  let ax1 = 700
  let ay0 = 40
  let ay1 = 250
  frame(ax0, ay0, ax1, ay1)
  draw.content(P(46, 56), anchor: "west", text(size: 14pt, fill: ink)[A)])
  // 轴标签
  draw.content(P(ax0 - 16, ay0 + 10), anchor: "east", text(size: 9pt, fill: ink)[1])
  draw.content(P(ax0 - 16, (ay0 + ay1) / 2), anchor: "east", text(size: 9pt, fill: ink)[0])
  draw.content(P(ax0 - 16, ay1 - 8), anchor: "east", text(size: 9pt, fill: ink)[-1])
  draw.content(P(32, (ay0 + ay1) / 2), anchor: "center", text(size: 10.5pt, fill: ink, rotate(-90deg, reflow: true)[相对幅值]))
  let tx(t) = ax0 + t / 190 * (ax1 - ax0)
  draw.content(P(tx(50), ay1 + 20), anchor: "center", text(size: 9pt, fill: ink)[50])
  draw.content(P(tx(100), ay1 + 20), anchor: "center", text(size: 9pt, fill: ink)[100])
  draw.content(P(tx(150), ay1 + 20), anchor: "center", text(size: 9pt, fill: ink)[150])
  draw.content(P((ax0 + ax1) / 2, ay1 + 46), anchor: "center", text(size: 10.5pt, fill: ink)[时间 [µs]])
  let ay(v) = (ay0 + ay1) / 2 - v / 1.15 * (ay1 - ay0) / 2
  let wf = ()
  for i in range(0, 900) {
    let t = i * 190 / 900
    let env = calc.exp(-calc.pow((t - 75) / 26, 2))
    let v = env * calc.sin(t * 2.3) * 1.0
    wf.push(P(tx(t), ay(v)))
  }
  draw.line(..wf, stroke: 1.1pt + ink)
  let envpts = ()
  for i in range(0, 400) {
    let t = i * 190 / 400
    let e = calc.exp(-calc.pow((t - 75) / 26, 2))
    envpts.push(P(tx(t), ay(e)))
  }
  draw.line(..envpts, stroke: 1.4pt + red)
  draw.line(P(tx(52), ay(0.707)), P(tx(101), ay(0.707)), stroke: 1.4pt + blue)
  draw.line(P(tx(60), ay(0.316)), P(tx(91), ay(0.316)), stroke: 1.4pt + blue)
  draw.content(P(tx(108), ay(0.70)), anchor: "west", text(size: 11pt, fill: blue)[τ#sub[3dB]])
  draw.content(P(tx(145), ay(0.30)), anchor: "west", text(size: 11pt, fill: blue)[τ#sub[10dB]])

  // ================= B 面板 =================
  let bx0 = 120
  let bx1 = 700
  let by0 = 370
  let by1 = 590
  frame(bx0, by0, bx1, by1)
  draw.content(P(46, 386), anchor: "west", text(size: 14pt, fill: ink)[B)])
  draw.content(P(bx0 - 16, by0 + 6), anchor: "east", text(size: 9pt, fill: ink)[100])
  draw.content(P(bx0 - 16, (by0 + by1) / 2), anchor: "east", text(size: 9pt, fill: ink)[50])
  draw.content(P(bx0 - 16, by1 - 4), anchor: "east", text(size: 9pt, fill: ink)[0])
  draw.content(P(32, (by0 + by1) / 2), anchor: "center", text(size: 10.5pt, fill: ink, rotate(-90deg, reflow: true)[累积能量 [%]]))
  let bt(t) = bx0 + t / 190 * (bx1 - bx0)
  for t in (0, 50, 100, 150) {
    draw.content(P(bt(t), by1 + 20), anchor: "center", text(size: 9pt, fill: ink)[#t])
  }
  draw.content(P((bx0 + bx1) / 2, by1 + 46), anchor: "center", text(size: 10.5pt, fill: ink)[时间 [µs]])
  // 蓝色 100% / 5% 线（标签置于框内右侧，避免越界）
  draw.line(P(bx0, by0 + 4), P(bx1, by0 + 4), stroke: 1.2pt + blue)
  draw.line(P(bx0, by1 - 14), P(bx1, by1 - 14), stroke: 1.2pt + blue)
  draw.content(P(bx1 - 8, by0 + 20), anchor: "east", text(size: 9.5pt, fill: blue)[95% 累积能量])
  draw.content(P(bx1 - 8, by1 - 30), anchor: "east", text(size: 9.5pt, fill: blue)[5% 累积能量])
  let by(v) = by1 - v / 100 * (by1 - by0)
  let cum = ()
  for i in range(0, 301) {
    let t = i * 190 / 300
    let v = 100 / (1 + calc.exp(-(t - 76) / 6.2))
    cum.push(P(bt(t), by(v)))
  }
  draw.line(..cum, stroke: 1.8pt + ink)
  let t5 = 55
  let t95 = 123
  draw.line(P(bt(t5), by(0)), P(bt(t5), by(100)), stroke: 1.2pt + red)
  draw.line(P(bt(t95), by(0)), P(bt(t95), by(100)), stroke: 1.2pt + red)
  draw.content(P(bt(t5) + 5, by0 + 38), anchor: "west", text(size: 10pt, fill: red)[T5%])
  draw.content(P(bt(t95) - 5, by0 + 38), anchor: "east", text(size: 10pt, fill: red)[T95%])
  // 双向箭头 T90%
  draw.line(P(bt(t5), by(50)), P(bt(t95), by(50)), stroke: 1.6pt + ink)
  draw.line(..(P(bt(t5), by(50)), P(bt(t5) + 12, by(50) - 5), P(bt(t5) + 12, by(50) + 5)), close: true, fill: ink, stroke: none)
  draw.line(..(P(bt(t95), by(50)), P(bt(t95) - 12, by(50) - 5), P(bt(t95) - 12, by(50) + 5)), close: true, fill: ink, stroke: none)
  draw.content(P((bt(t5) + bt(t95)) / 2, by(50) - 20), anchor: "center", text(size: 12pt, fill: ink)[τ#sub[90%]])

  // ================= C 面板 =================
  let cx0 = 120
  let cx1 = 700
  let cy0 = 720
  let cy1 = 850
  frame(cx0, cy0 - 30, cx1, cy1)
  draw.content(P(46, cy0 - 14), anchor: "west", text(size: 14pt, fill: ink)[C)])
  draw.content(P(cx0 - 16, cy0 - 24), anchor: "east", text(size: 9pt, fill: ink)[1])
  draw.content(P(cx0 - 16, (cy0 - 30 + cy1) / 2), anchor: "east", text(size: 9pt, fill: ink)[0.5])
  draw.content(P(cx0 - 16, cy1 - 4), anchor: "east", text(size: 9pt, fill: ink)[0])
  draw.content(P(32, (cy0 - 30 + cy1) / 2), anchor: "center", text(size: 10.5pt, fill: ink, rotate(-90deg, reflow: true)[相对功率]))
  let cf(f) = cx0 + f / 250 * (cx1 - cx0)
  let cy(v) = cy1 - v * (cy1 - (cy0 - 30))
  for t in (0, 50, 100, 150, 200, 250) {
    draw.content(P(cf(t), cy1 + 18), anchor: "center", text(size: 9pt, fill: ink)[#t])
  }
  draw.content(P((cx0 + cx1) / 2, cy1 + 66), anchor: "center", text(size: 10.5pt, fill: ink)[频率 [kHz]])
  let spec = ((0, 0.02), (50, 0.02), (90, 0.03), (96, 0.06), (100, 0.16), (104, 0.42), (108, 0.76), (112, 0.98), (116, 1.0), (120, 0.86), (124, 0.78), (130, 0.70), (136, 0.66), (140, 0.58), (146, 0.50), (150, 0.22), (158, 0.14), (170, 0.10), (190, 0.07), (220, 0.04), (250, 0.04))
  draw.line(..spec.map(((f, v)) => P(cf(f), cy(v))), stroke: 1.8pt + ink)
  draw.line(P(cf(116), cy(0.707)), P(cf(140), cy(0.707)), stroke: 1.4pt + blue)
  draw.line(P(cf(116), cy(0.316)), P(cf(140), cy(0.316)), stroke: 1.4pt + blue)
  draw.content(P(cf(146), cy(0.70)), anchor: "west", text(size: 10.5pt, fill: blue)[BW#sub[3dB]])
  draw.content(P(cf(146), cy(0.29)), anchor: "west", text(size: 10.5pt, fill: blue)[BW#sub[10dB]])
  draw.line(P(cf(116), cy(0)), P(cf(116), cy(1.0)), stroke: (paint: ink, thickness: 1.2pt, dash: (4pt, 4pt)))
  draw.content(P(cf(116) - 4, cy1 + 20), anchor: "east", text(size: 10pt, fill: ink)[f#sub[p]])
  draw.line(P(cf(124), cy(0)), P(cf(124), cy(1.0)), stroke: 1.3pt + red)
  draw.content(P(cf(124) + 4, cy1 + 20), anchor: "west", text(size: 10pt, fill: red)[f#sub[c]])
  draw.line(P(cf(116), cy(0.50)), P(cf(130), cy(0.50)), stroke: 1.5pt + red)
  draw.content(P(cf(105), cy(0.30)), anchor: "east", text(size: 10.5pt, fill: red)[BW#sub[rms]])
})
