// =====================================================================
// 图 2.25 —— Geo Space 地震检波器响应曲线记录纸（CeTZ 手工重绘）
// 原图：pipeline_typst/understandingacoustics/figures/fig_2_25.png（1026×838 px）
//
// 方格对数记录纸上的三条幅频响应曲线 A/B/C（不同并联阻尼电阻）；
// 右上为 SHUNT / DAMPING 表（A OPEN 18%、B 1910Ω 25%、C 866Ω 30%）；
// 右下为标题栏（Geo Space, LP / SEISMIC DETECTOR RESPONSE CURVE / 型号与参数）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1026
#let H = 838
#let u = 1 / 75
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")

#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#111111")
#let st = stroke(paint: ink, thickness: 1.1pt)

// 由离散采样点生成平滑曲线：Catmull-Rom 样条（对 x 单调的数据逐段加密）
#let polyline-xy(pts, width: 1.3pt) = {
  let path = ()
  let n = pts.len()
  for i in range(0, n - 1) {
    let p0 = pts.at(calc.max(i - 1, 0))
    let p1 = pts.at(i)
    let p2 = pts.at(i + 1)
    let p3 = pts.at(calc.min(i + 2, n - 1))
    let sub = 8
    for k in range(sub) {
      let t = k / sub
      let t2 = t * t
      let t3 = t2 * t
      // Catmull-Rom 基函数
      let w0 = -0.5 * t3 + t2 - 0.5 * t
      let w1 = 1.5 * t3 - 2.5 * t2 + 1.0
      let w2 = -1.5 * t3 + 2.0 * t2 + 0.5 * t
      let w3 = 0.5 * t3 - 0.5 * t2
      let x = w0 * p0.at(0) + w1 * p1.at(0) + w2 * p2.at(0) + w3 * p3.at(0)
      let y = w0 * p0.at(1) + w1 * p1.at(1) + w2 * p2.at(1) + w3 * p3.at(1)
      path.push(P(x, y))
    }
  }
  path.push(P(pts.last().at(0), pts.last().at(1)))
  draw.line(..path, stroke: stroke(paint: ink, thickness: width))
}

// 三条响应曲线的像素采样（x, y）
#let curveA = ((5, 800), (35, 686), (65, 618), (95, 539), (125, 455), (155, 360), (185, 251), (215, 138), (245, 91), (275, 134), (305, 183), (335, 223), (365, 250), (395, 269), (425, 283), (455, 293), (485, 301), (515, 307), (554, 313), (620, 317), (700, 321), (780, 322), (860, 322), (950, 322), (1022, 322))
#let curveB = ((5, 826), (35, 749), (65, 679), (95, 603), (125, 524), (155, 435), (185, 345), (215, 258), (245, 220), (275, 234), (305, 266), (335, 296), (365, 317), (395, 333), (425, 345), (455, 355), (485, 361), (515, 366), (554, 371), (620, 376), (700, 379), (780, 381), (860, 381), (950, 381), (1022, 381))
#let curveC = ((5, 830), (35, 753), (65, 738), (95, 664), (125, 586), (155, 504), (185, 423), (215, 350), (245, 314), (275, 317), (305, 337), (335, 360), (365, 377), (395, 393), (425, 407), (455, 411), (485, 418), (515, 422), (554, 427), (620, 431), (700, 436), (780, 436), (860, 436), (950, 436), (1022, 436))

// 小号下划线字段
#let field(y, label, value, unit) = {
  draw.content(P(572, y), text(size: 5.6pt, fill: ink, font: ("Arial",), label), anchor: "west")
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 方格记录纸 ----------
  let gx0 = 4.0
  let gy0 = 4.0
  let step = 47.4
  for k in range(0, 22) {
    let x = gx0 + k * step
    draw.line(P(x, 0), P(x, H), stroke: stroke(paint: rgb("#a4a4a4"), thickness: 0.6pt))
  }
  for k in range(0, 18) {
    let y = gy0 + k * step
    draw.line(P(0, y), P(W, y), stroke: stroke(paint: rgb("#a4a4a4"), thickness: 0.6pt))
  }
  // 外框：左、上、下三条粗边
  draw.line(P(5, 4), P(1022, 4), stroke: stroke(paint: ink, thickness: 1.6pt))
  draw.line(P(5, 4), P(5, 833), stroke: stroke(paint: ink, thickness: 1.6pt))
  draw.line(P(5, 833), P(1022, 833), stroke: stroke(paint: ink, thickness: 1.6pt))
  draw.line(P(1022, 4), P(1022, 833), stroke: stroke(paint: ink, thickness: 1.6pt))

  // ---------- 三条响应曲线 ----------
  polyline-xy(curveA, width: 1.3pt)
  polyline-xy(curveB, width: 1.3pt)
  polyline-xy(curveC, width: 1.3pt)

  // ---------- 右上：SHUNT / DAMPING 表 ----------
  draw.rect(P(758, 4), P(1020, 157), fill: white, stroke: stroke(paint: ink, thickness: 1.4pt))
  draw.content(P(852, 20), text(size: 7pt, fill: ink, font: ("Arial",))[分流], anchor: "center")
  draw.content(P(968, 20), text(size: 7pt, fill: ink, font: ("Arial",))[阻尼], anchor: "center")
  let rows = ((46, "A", "开路", "18%"), (78, "B", "1910Ω", "25%"), (108, "C", "866Ω", "30%"))
  for (yy, a, sh, d) in rows {
    draw.content(P(792, yy), text(size: 7pt, fill: ink, font: ("Arial",), a), anchor: "center")
    draw.content(P(862, yy), text(size: 7pt, fill: ink, font: ("Arial",), sh), anchor: "center")
    draw.content(P(972, yy), text(size: 7pt, fill: ink, font: ("Arial",), d), anchor: "center")
  }

  // ---------- 右下：标题栏 ----------
  draw.rect(P(555, 520), P(1020, 830), fill: white, stroke: stroke(paint: ink, thickness: 1.4pt))
  // 分隔线
  draw.line(P(555, 592), P(1020, 592), stroke: stroke(paint: ink, thickness: 0.9pt))
  draw.line(P(555, 768), P(1020, 768), stroke: stroke(paint: ink, thickness: 0.9pt))
  // 标题区
  draw.content(P(788, 543), text(size: 8.6pt, fill: ink, font: ("Arial",))[Geo Space, LP], anchor: "center")
  draw.content(P(788, 572), text(size: 6.4pt, fill: ink, font: ("Arial",))[美国得克萨斯州休斯敦], anchor: "center")
  draw.content(P(788, 622), text(size: 6.6pt, fill: ink, font: ("Arial",))[地震检波器响应曲线], anchor: "center")
  draw.content(P(788, 644), text(size: 6.6pt, fill: ink, font: ("Arial",))[输出—频率特性], anchor: "center")
  // 参数各行
  draw.content(P(568, 672), text(size: 5.6pt, fill: ink, font: ("Arial",))[型号], anchor: "west")
  draw.content(P(636, 672), text(size: 5.4pt, fill: ink, font: ("Arial",))[GS-14-L3], anchor: "center")
  draw.line(P(606, 678), P(668, 678), stroke: stroke(paint: ink, thickness: 0.5pt))
  draw.content(P(692, 672), text(size: 5.6pt, fill: ink, font: ("Arial",))[检波器型号], anchor: "west")
  draw.content(P(942, 672), text(size: 5.8pt, fill: ink, font: ("Arial",))[0-180DG], anchor: "center")
  draw.line(P(906, 678), P(1002, 678), stroke: stroke(paint: ink, thickness: 0.5pt))
  draw.content(P(568, 694), text(size: 5.6pt, fill: ink, font: ("Arial",))[无阻尼固有频率], anchor: "west")
  draw.content(P(912, 694), text(size: 5.6pt, fill: ink, font: ("Arial",))[28.00], anchor: "center")
  draw.line(P(892, 700), P(942, 700), stroke: stroke(paint: ink, thickness: 0.5pt))
  draw.content(P(978, 694), text(size: 5.6pt, fill: ink, font: ("Arial",))[Hz], anchor: "center")
  draw.content(P(568, 712), text(size: 5.6pt, fill: ink, font: ("Arial",))[直流电阻], anchor: "west")
  draw.content(P(808, 712), text(size: 5.6pt, fill: ink, font: ("Arial",))[570], anchor: "center")
  draw.line(P(780, 718), P(840, 718), stroke: stroke(paint: ink, thickness: 0.5pt))
  draw.content(P(908, 712), text(size: 5.6pt, fill: ink, font: ("Arial",))[Ω（25°C）], anchor: "center")
  draw.content(P(568, 729), text(size: 5.6pt, fill: ink, font: ("Arial",))[固有灵敏度], anchor: "west")
  draw.content(P(878, 729), text(size: 5.6pt, fill: ink, font: ("Arial",))[0.290], anchor: "center")
  draw.line(P(808, 735), P(920, 735), stroke: stroke(paint: ink, thickness: 0.5pt))
  draw.content(P(972, 729), text(size: 5.6pt, fill: ink, font: ("Arial",))[V/(in/s)], anchor: "center")
  draw.content(P(568, 746), text(size: 5.6pt, fill: ink, font: ("Arial",))[开路阻尼], anchor: "west")
  draw.content(P(818, 746), text(size: 5.6pt, fill: ink, font: ("Arial",))[18.0], anchor: "center")
  draw.line(P(790, 752), P(846, 752), stroke: stroke(paint: ink, thickness: 0.5pt))
  draw.content(P(894, 746), text(size: 5.6pt, fill: ink, font: ("Arial",))[临界阻尼的 %], anchor: "center")
  // 底栏各格
  draw.line(P(716, 768), P(716, 830), stroke: stroke(paint: ink, thickness: 1pt))
  draw.line(P(762, 768), P(762, 830), stroke: stroke(paint: ink, thickness: 1pt))
  draw.line(P(884, 768), P(884, 830), stroke: stroke(paint: ink, thickness: 1pt))
  draw.line(P(966, 768), P(966, 830), stroke: stroke(paint: ink, thickness: 1pt))
  draw.content(P(636, 800), text(size: 8pt, fill: ink, font: ("Arial",))[第 3 页，共 3 页], anchor: "center")
  draw.content(P(739, 800), text(size: 8pt, fill: ink, font: ("Arial",))[S], anchor: "center")
  draw.content(P(823, 800), text(size: 8pt, fill: ink, font: ("Arial",))[41065], anchor: "center")
  draw.content(P(993, 792), text(size: 6.4pt, fill: ink, font: ("Arial",))[修订], anchor: "center")
})
