// 图 5.36：分子束物理与技术发展年表（1910–1980）
// 原图 1360×1868 px；左侧竖直时间轴，右侧为各分支方向的虚线与重要里程碑文字/简图。
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1360
#let H = 1868
#let w-cm = 13
#let u = w-cm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Noto Serif SC"), size: 7pt, lang: "zh", region: "cn")

// 年份对应 y 像素坐标（1980 在顶，1910 在底）
#let Y(y) = 1500 - (y - 1910) * 13.1

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---- 左侧时间轴 ----
  draw.line(P(112, 80), P(112, 1760), stroke: 2.2pt + black)
  for yr in range(1910, 1990, step: 10) {
    let yy = Y(yr)
    draw.line(P(100, yy), P(112, yy), stroke: 1.2pt + black)
    draw.content(P(48, yy - 8), text(size: 9pt, font: "Comic Sans MS")[#yr])
  }

  // ---- 五条纵向分支虚线（标题旋转 90°） ----
  let branches = (
    ("Magnetic & Electric Resonance Spectroscopy", 250, 360, 1180),
    ("Molecular Collisions & Reaction Dynamics", 552, 470, 880),
    ("Supersonic Beams", 772, 560, 790),
    ("Laser Spectroscopy", 1000, 460, 960),
    ("Cluster Beams", 1265, 420, 600),
  )
  for (title, x, ytop, ybot) in branches {
    draw.line(P(x, ytop), P(x, ybot), stroke: (paint: black, thickness: 1.5pt, dash: "dashed"))
    // 竖排标题（自下而上）
    draw.content(P(x + 32, (ytop + ybot) / 2 - 90), text(size: 10pt, rotate(-90deg, reflow: true)[#title]))
  }

  // ---- 里程碑条目（左侧正文：年代 + 名称 + 说明） ----
  let events = (
    (1910, 196, "(1910)", "Invention of the vacuum pump", ""),
    (1911, 310, "(1911)", "Dunoyer", "“Molecular Rays”"),
    (1920, 420, "(1920)", "Stern", "“velocity distribution”"),
    (1922, 530, "(1922)", "Stern–Gerlach", "“Quantized spin”"),
    (1934, 650, "(1934)", "Gorter", "Magnetic Resonance attempt"),
    (1938, 750, "(1938)", "Rabi", "Three-field Spectrometer"),
    (1945, 880, "(1945)", "Bloch–Purcell", "NMR"),
    (1953, 980, "(1953)", "Taylor–Datz", ""),
    (1954, 1040, "(1954)", "Townes", "Maser"),
  )
  for (yr, x, d, name, note) in events {
    let yy = Y(yr)
    draw.content(P(x - 18, yy - 10), text(size: 9pt, font: "Comic Sans MS")[#d])
    draw.content(P(x + 60, yy - 12), text(size: 12.5pt, font: "Comic Sans MS")[#name])
    if note != "" {
      draw.content(P(x + 250, yy - 10), text(size: 9pt, font: "Comic Sans MS")[#note])
    }
  }
  // 1953 的补充文字与 1954 Maser 左右标注位置微调（与原图一致）
  draw.content(P(610, 908), text(size: 11pt, font: "Comic Sans MS", style: "italic")[Dul. Beam])
  draw.content(P(870, 1040), text(size: 11pt, font: "Comic Sans MS", style: "italic")[Maser])

  // ---- 下方三个历史实验简图 ----
  // 1) 1920 速度分布：Ag 源 + 转轮 + 速度分布曲线
  let y0 = Y(1920)
  draw.rect(P(980, y0 + 66), P(1004, y0 + 116), fill: rgb("#888888"), stroke: black)
  draw.content(P(988, y0 + 138), text(size: 8pt)[Ag])
  // 转轮（圆形带缺口）
  draw.circle(P(1100, y0 + 90), radius: 30 * u, stroke: 1.6pt + black, fill: none)
  draw.rect(P(1084, y0 + 72), P(1100, y0 + 92), fill: white, stroke: black)
  draw.rect(P(1106, y0 + 92), P(1122, y0 + 112), fill: white, stroke: black)
  draw.line(P(1004, y0 + 90), P(1070, y0 + 90), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  draw.line(P(1130, y0 + 90), P(1270, y0 + 90), stroke: 1.2pt + black)
  // 速度分布曲线
  draw.line(P(1215, y0 + 150), P(1215, y0 + 30), stroke: 1.4pt + black)
  draw.line(P(1215, y0 + 150), P(1330, y0 + 150), stroke: 1.4pt + black)
  let vc = ()
  for k in range(0, 41) {
    let t = k / 40
    let xx = 1215 + t * 110
    let yy = y0 + 150 - 100 * t * calc.exp(1 - 2.6 * t)
    vc.push(P(xx, yy))
  }
  draw.line(..vc, stroke: 1.4pt + black)
  draw.content(P(1322, y0 + 150), text(size: 9pt, style: "italic")[v])

  // 2) 1922 Stern–Gerlach：Ag 源 + 磁极 + 分裂束
  let y2 = Y(1922)
  draw.rect(P(980, y2 + 40), P(1004, y2 + 90), fill: rgb("#888888"), stroke: black)
  draw.content(P(988, y2 + 112), text(size: 8pt)[Ag])
  draw.line(P(1004, y2 + 65), P(1160, y2 + 65), stroke: (paint: black, thickness: 1pt, dash: "dashed"))
  // 上极靴（V 形凹口）与下极靴
  draw.line(P(1070, y2 + 22), P(1120, y2 + 22), stroke: 1.4pt + black)
  draw.line(P(1070, y2 + 22), P(1095, y2 + 48), stroke: 1.4pt + black)
  draw.line(P(1120, y2 + 22), P(1095, y2 + 48), stroke: 1.4pt + black)
  draw.line(P(1070, y2 + 92), P(1120, y2 + 92), stroke: 1.4pt + black)
  draw.line(P(1070, y2 + 92), P(1070, y2 + 70), stroke: 1.4pt + black)
  draw.line(P(1120, y2 + 92), P(1120, y2 + 70), stroke: 1.4pt + black)
  draw.line(P(1070, y2 + 70), P(1120, y2 + 70), stroke: 1.4pt + black)
  // 分裂的两束
  draw.line(P(1160, y2 + 65), P(1300, y2 + 16), stroke: 1.3pt + black)
  draw.line(P(1160, y2 + 65), P(1300, y2 + 112), stroke: 1.3pt + black)
  draw.line(P(1290, y2 + 18), P(1300, y2 + 16), stroke: 1.3pt + black)
  draw.line(P(1300, y2 + 112), P(1290, y2 + 117), stroke: 1.3pt + black)

  // 3) 1938 Rabi 三场谱仪：圆源 + 三组场极 + 束线
  let y3 = Y(1938)
  draw.circle(P(930, y3 + 62), radius: 28 * u, stroke: 1.6pt + black, fill: none)
  draw.line(P(958, y3 + 62), P(1340, y3 + 62), stroke: 1.2pt + black)
  draw.line(P(958, y3 + 55), P(1340, y3 + 55), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(958, y3 + 69), P(1340, y3 + 69), stroke: (paint: black, thickness: 0.8pt, dash: "dashed"))
  for (i, lab) in (("A", 1015), ("C", 1115), ("B", 1240)) {
    draw.line(P(lab, y3 + 12), P(lab, y3 + 44), stroke: 1.4pt + black)
    draw.line(P(lab, y3 + 80), P(lab, y3 + 112), stroke: 1.4pt + black)
    draw.content(P(lab - 5, y3 + 118), text(size: 8pt)[#i])
  }

  // 4) 1945 NMR：两个矩形线圈示意
  let y4 = Y(1945)
  draw.rect(P(1090, y4 - 20), P(1122, y4 + 28), stroke: 1.2pt + black, fill: none)
  draw.line(P(1122, y4 - 20), P(1150, y4 - 20), stroke: 1.2pt + black)
  draw.line(P(1122, y4 + 28), P(1150, y4 + 28), stroke: 1.2pt + black)
  draw.line(P(1150, y4 - 20), P(1150, y4 + 28), stroke: 1.2pt + black)
  draw.line(P(1090, y4 - 20), P(1082, y4 - 32), stroke: 1.2pt + black)
  draw.line(P(1090, y4 + 28), P(1082, y4 + 40), stroke: 1.2pt + black)

  // 5) 1953 Taylor–Datz：小圆点 + 虚线箭头
  let y5 = Y(1953)
  draw.circle(P(520, y5 + 30), radius: 8 * u, stroke: 1.4pt + black, fill: none)
  draw.line(P(520, y5 + 22), P(520, y5 + 4), stroke: 1.4pt + black)
  draw.line(P(528, y5 + 30), P(612, y5 - 12), stroke: (paint: black, thickness: 1.0pt, dash: "dashed"))
  draw.line(P(604, y5 - 14), P(612, y5 - 12), stroke: 1pt + black)
  draw.line(P(606, y5 - 4), P(612, y5 - 12), stroke: 1pt + black)

  // 6) 1954 Maser：NH3 腔 + 四极杆
  let y6 = Y(1954)
  draw.circle(P(1090, y6 + 40), radius: 24 * u, stroke: 1.4pt + black, fill: none)
  draw.content(P(1076, y6 + 34), text(size: 7pt)[NH₃])
  draw.line(P(1114, y6 + 28), P(1190, y6 + 40), stroke: 1.2pt + black)
  draw.line(P(1114, y6 + 52), P(1190, y6 + 40), stroke: 1.2pt + black)
  draw.rect(P(1190, y6 + 28), P(1230, y6 + 36), stroke: 1.2pt + black, fill: none)
  draw.rect(P(1190, y6 + 44), P(1230, y6 + 52), stroke: 1.2pt + black, fill: none)
  draw.rect(P(1240, y6 + 24), P(1280, y6 + 32), stroke: 1.2pt + black, fill: none)
  draw.rect(P(1240, y6 + 48), P(1280, y6 + 56), stroke: 1.2pt + black, fill: none)
  draw.line(P(1230, y6 + 40), P(1240, y6 + 40), stroke: 1.2pt + black)
  draw.line(P(1280, y6 + 40), P(1330, y6 + 40), stroke: 1.2pt + black)
})
