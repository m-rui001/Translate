// =====================================================================
// 图 4.7 —— Brüel & Kjær 4382 加速度计校准曲线（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_4_7.png（1118×495 px）
//
// 左侧为校准图表文字（型号、序列号、参考灵敏度等），右侧为对数坐标幅频
// 曲线（横向共振峰约在 20~30 kHz）与密集对数网格。原图为扫描表格，
// 此处以干净矢量线条重现全部文字、数字、网格与曲线走势。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1118
#let H = 495
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Courier New", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let thin = stroke(paint: rgb("#444444"), thickness: 0.55pt)
#let grid-major = stroke(paint: rgb("#222222"), thickness: 0.9pt)
#let frame = stroke(paint: ink, thickness: 1.4pt)

// 等宽小字
#let mono(x, y, s, size: 8pt, weight: "bold", anchor: "west") = {
  draw.content(P(x, y), text(s, size: size, fill: ink, font: ("Courier New",), weight: weight), anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧文字区 =================
  mono(10, 18, "Calibration Chart for", 9.5pt)
  mono(10, 38, "Accelerometer Type 4382", 9.5pt)
  // 商标：B + 地球 + K，以及 Brüel & Kjær
  mono(310, 62, "B", 12pt)
  draw.circle(P(350, 56), radius: 22 * u, stroke: stroke(paint: ink, thickness: 1.5pt), fill: white)
  // 经纬线
  draw.line(P(350, 34), P(350, 78), stroke: thin)
  draw.line(P(328, 56), P(372, 56), stroke: thin)
  let mer = ()
  for i in range(0, 13) {
    let a = (i * 15) * 1deg
    mer.push(P(350 + 10 * calc.cos(a), 56 + 22 * calc.sin(a)))
  }
  draw.line(..mer, stroke: thin)
  mono(388, 62, "K", 12pt)
  mono(295, 90, "Brüel & Kjær", 8pt)

  mono(10, 112, "Serial No.", 8.5pt)
  mono(105, 112, "1504335", 8.5pt)
  draw.line(P(100, 118), P(200, 118), stroke: thin)

  mono(10, 148, "Reference Sensitivity at 159.2Hz (ω = 1000s⁻¹),", 7.8pt)
  mono(10, 168, "100ms⁻² and", 7.8pt)
  mono(118, 168, "23", 8.5pt)
  mono(150, 168, "°C", 7.8pt)
  mono(10, 192, "Charge Sensitivity ≈", 7.8pt)
  mono(165, 190, "2.14", 8.5pt)
  mono(210, 192, "pC/ms⁻² or", 7.8pt)
  mono(310, 190, "20.9", 8.5pt)
  mono(352, 192, "pC/g", 7.8pt)
  mono(10, 216, "Voltage Sensitivity* (incl. AO 0038)", 7.8pt)
  mono(60, 238, "2.38", 8.5pt)
  mono(105, 238, "mV/ms⁻² or", 7.8pt)
  mono(215, 236, "23.4", 8.5pt)
  mono(258, 238, "mV/g", 7.8pt)
  mono(10, 258, "(Voltage Preamp. input Capacitance: 3.5pF)", 7.2pt)
  mono(10, 284, "Capacitance (incl. cable)", 7.8pt)
  mono(215, 282, "1210", 8.5pt)
  mono(262, 284, "pF", 7.8pt)
  mono(10, 306, "Typical Capacitance of cable AO 0038", 7.8pt)
  mono(330, 306, "110pF", 7.8pt)
  mono(10, 326, "Maximum Transverse Sensitivity", 7.8pt)
  mono(10, 346, "(at 30Hz, 100ms⁻²)", 7.8pt)
  mono(170, 346, "1.4", 8.5pt)
  mono(205, 346, "%", 7.8pt)
  mono(10, 366, "Typical Undamped Natural Frequency", 7.8pt)
  mono(320, 366, "51kHz", 7.8pt)
  mono(10, 390, "Typical Transverse Resonance Frequency, using Ex-", 7.4pt)
  mono(10, 407, "citer Table 4290, with accelerometer mounted on a Tita-", 7.4pt)
  mono(10, 424, "nium cube by a 10-32 UNF-2A steel stud, mounting", 7.4pt)
  mono(10, 441, "torque 1.8Nm and greased surfaces:", 7.4pt)

  // ================= 右侧：对数网格 =================
  let gx0 = 425
  let gx1 = 1112
  let gy0 = 10
  let gy1 = 448
  // 横向网格：每 dB 10px，主网格每 10 dB（30,20,10,0,-10）
  for db in (30, 20, 10, 0, -10) {
    let y = 320 - db * 10
    if y >= gy0 and y <= gy1 {
      draw.line(P(gx0, y), P(gx1, y), stroke: grid-major)
    }
    // 每 10 dB 之间有 9 条细线（间隔 1 dB）
    for k in range(1, 10) {
      let yy = y - k * 10
      if yy > gy0 and yy < gy1 {
        draw.line(P(gx0, yy), P(gx1, yy), stroke: thin)
      }
    }
  }
  // 纵向对数网格：3 个十倍频程（100 Hz ~ 100 kHz），每程 10 条对数分度线
  for dec in range(0, 3) {
    let xd = gx0 + dec * 229
    draw.line(P(xd, gy0), P(xd, gy1), stroke: grid-major)
    for k in range(2, 10) {
      let xx = xd + 229 * calc.log(k, base: 10)
      if xx < gx1 {
        draw.line(P(xx, gy0), P(xx, gy1), stroke: thin)
      }
    }
  }
  draw.line(P(gx1, gy0), P(gx1, gy1), stroke: grid-major)
  // 边框
  draw.rect(P(gx0, gy0), P(gx1, gy1), stroke: frame, fill: none)

  // 纵轴标签（位于绘图区左侧）
  mono(412, 22, "30", 7.5pt, "bold", "east")
  mono(412, 122, "20", 7.5pt, "bold", "east")
  mono(412, 222, "10", 7.5pt, "bold", "east")
  mono(412, 322, "0", 7.5pt, "bold", "east")
  mono(412, 422, "-10", 7.5pt, "bold", "east")
  mono(415, 72, "dB", 7pt, "bold", "west")

  // 横轴频率标签
  let xlab = ((430, "00"), (495, "500"), (560, "1 kHz"), (625, "2"), (688, "5"), (748, "10"), (812, "20"), (898, "50"), (1005, "100"), (1098, "1"))
  for (x, s) in xlab {
    mono(x, 470, s, 7.2pt, "bold", "center")
  }

  // ================= 曲线（幅频响应，共振峰） =================
  let data = (
    (428, 340), (500, 338), (600, 335), (700, 332), (780, 328), (820, 315),
    (850, 290), (875, 250), (900, 190), (920, 130), (940, 100), (952, 92),
    (962, 100), (972, 140), (982, 230), (990, 320), (996, 345), (1002, 330),
    (1008, 380), (1014, 430), (1020, 470), (1026, 390), (1032, 440), (1040, 465),
  )
  // Catmull-Rom 平滑采样
  let path = ()
  let n = data.len()
  for i in range(0, n - 1) {
    let p0 = data.at(calc.max(i - 1, 0))
    let p1 = data.at(i)
    let p2 = data.at(i + 1)
    let p3 = data.at(calc.min(i + 2, n - 1))
    for k in range(0, 8) {
      let t = k / 8
      let t2 = t * t
      let t3 = t2 * t
      let w0 = -0.5 * t3 + t2 - 0.5 * t
      let w1 = 1.5 * t3 - 2.5 * t2 + 1.0
      let w2 = -1.5 * t3 + 2.0 * t2 + 0.5 * t
      let w3 = 0.5 * t3 - 0.5 * t2
      path.push(P(
        w0 * p0.at(0) + w1 * p1.at(0) + w2 * p2.at(0) + w3 * p3.at(0),
        w0 * p0.at(1) + w1 * p1.at(1) + w2 * p2.at(1) + w3 * p3.at(1),
      ))
    }
  }
  path.push(P(data.last().at(0), data.last().at(1)))
  draw.line(..path, stroke: stroke(paint: ink, thickness: 1.6pt))
})
