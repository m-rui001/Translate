// =====================================================================
// 图 4.1 —— 不同储能技术的放电时间与储能容量范围（CeTZ 手工重绘）
// 原图：figures/fig4.1.png（1382×1003 px）
// 横轴：storage capacity（1 kWh–1 TWh，对数）；纵轴：discharge time（100 ms–1 year，对数）。
// 不同色块表示化学、机械、热、电化学、电气五类储能技术及其典型区间。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 1070
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 5.6pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 各区域填充色
#let c-thermal = rgb("#f6cccc")
#let c-mech = rgb("#c9d9ef")
#let c-chem = rgb("#f7dab8")
#let c-echem = rgb("#c6e3b1")
#let c-elec = rgb("#f5e9b5")
#let c-caes = rgb("#9dc3e6")

// 用 72 点闭合折线近似椭圆（cetz 0.5.3 无 ellipse）
#let blob(cx, cy, rx, ry, col) = {
  let pts = range(0, 72).map(i => {
    let a = 2 * calc.pi * i / 72
    P(cx + rx * calc.cos(a), cy + ry * calc.sin(a))
  })
  draw.line(..pts, close: true, fill: col, stroke: none)
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 坐标轴与刻度 ----------------
  draw.line(P(160, 8), P(160, 725), stroke: 1.2pt)
  draw.line(P(160, 725), P(1290, 725), stroke: 1.2pt)
  // y 轴刻度（放电时间）
  let yticks = (
    (72, "1 年"), (155, "1 个月"), (218, "1 周"), (272, "1 天"),
    (382, "1 小时"), (527, "1 分钟"), (630, "1 秒"), (707, "100 ms"),
  )
  for (yy, lab) in yticks {
    draw.line(P(151, yy), P(160, yy), stroke: 0.9pt)
    draw.content(P(145, yy), text(size: 6.6pt, lab), anchor: "east")
  }
  // x 轴刻度（储能容量）
  let xticks = ((345, "1 kWh"), (595, "1 MWh"), (855, "1 GWh"), (1115, "1 TWh"))
  for (xx, lab) in xticks {
    draw.line(P(xx, 725), P(xx, 735), stroke: 0.9pt)
    draw.content(P(xx, 748), text(size: 6.6pt, lab), anchor: "north")
  }
  // 轴标题
  draw.content(P(30, 310), text(size: 7.7pt, rotate(-90deg, reflow: true)[放电时间]), anchor: "center")
  draw.content(P(650, 792), text(size: 7.7pt)[储能容量], anchor: "center")

  // ---------------- 五个技术区域色块 ----------------
  // 化学储能（氢/合成甲烷）
  blob(1105, 202, 165, 125, c-chem)
  // 热储能
  draw.rect(P(395, 128), P(860, 365), fill: c-thermal, stroke: none, radius: 34 * u * 1cm)
  // 机械储能：抽水蓄能 + 压缩空气 + 飞轮
  draw.rect(P(678, 167), P(960, 390), fill: c-mech, stroke: none, radius: 10 * u * 1cm)
  draw.rect(P(320, 430), P(625, 540), fill: c-mech, stroke: none, radius: 30 * u * 1cm)
  blob(866, 306, 42, 31, c-caes)
  // 电化学储能（电池）
  draw.rect(P(345, 300), P(745, 435), fill: c-echem, stroke: none, radius: 28 * u * 1cm)
  // 电气储能（电容/超导）
  blob(335, 600, 175, 125, c-elec)
  blob(410, 535, 115, 32, c-elec)

  // ---------------- 区域文字标签 ----------------
  // 热储能
  draw.content(P(618, 108), text(size: 7.0pt, fill: rgb("#c0392b"), weight: "bold")[储热（1）], anchor: "center")
  draw.content(P(615, 161), text(size: 6.6pt, fill: rgb("#c0392b"))[季节性储热], anchor: "center")
  draw.content(P(535, 243), text(size: 6.6pt, fill: rgb("#c0392b"))[分布式储热], anchor: "center")
  draw.content(P(730, 270), text(size: 6.6pt, fill: rgb("#7030a0"))[区域供热], anchor: "center")
  // 机械储能
  draw.content(P(883, 150), text(size: 6.6pt, fill: rgb("#1f4e79"))[抽水蓄能], anchor: "center")
  draw.content(P(630, 560), text(size: 6.6pt, fill: rgb("#1f4e79"))[飞轮（5）], anchor: "center")
  draw.content(P(940, 365), text(size: 6.6pt, fill: rgb("#1f4e79"))[压缩空气储能（1）], anchor: "center")
  // 化学储能
  draw.content(P(1010, 48), text(size: 7.0pt, fill: rgb("#a0522d"), weight: "bold")[氢], anchor: "center")
  draw.content(P(1010, 74), text(size: 7.0pt, fill: rgb("#a0522d"), weight: "bold")[合成甲烷（2）], anchor: "center")
  // 电化学储能
  draw.content(P(340, 283), text(size: 7.0pt, fill: rgb("#2e7d32"), weight: "bold")[电池（4）], anchor: "center")
  draw.content(P(548, 328), text(size: 6.6pt, fill: rgb("#1b5e20"))[液流电池], anchor: "center")
  draw.content(P(548, 350), text(size: 6.6pt, fill: rgb("#1b5e20"))[钠硫电池], anchor: "center")
  draw.content(P(465, 383), text(size: 6.6pt, fill: rgb("#1b5e20"))[铅酸], anchor: "center")
  draw.content(P(705, 395), text(size: 6.6pt, fill: rgb("#1b5e20"))[锂离子], anchor: "center")
  // 电气储能
  draw.content(P(235, 440), text(size: 7.0pt, fill: rgb("#8a6d00"), weight: "bold")[电容器（1）], anchor: "center")
  draw.content(P(385, 583), text(size: 6.6pt, fill: rgb("#8a6d00"))[超级电容（3）], anchor: "center")

  // ---------------- 图例（右下角） ----------------
  let leg = (
    ("化学", rgb("#f0a040")),
    ("机械", rgb("#5b8fd6")),
    ("热", rgb("#e06060")),
    ("电化学", rgb("#6cae4a")),
    ("电", rgb("#e0c040")),
  )
  for (k, (name, col)) in leg.enumerate() {
    let yy = 555 + 25 * k
    draw.rect(P(1035, yy - 9), P(1072, yy + 9), fill: col, stroke: none)
    draw.content(P(1095, yy), text(size: 6.6pt, name), anchor: "west")
  }

  // ---------------- 底部数据来源 ----------------
  let fs = 6.2pt
  let src = (
    [数据来源：],
    [(1) #h(1em) Own data, Fraunhofer UMSICHT],
    [(2) #h(1em) Moore, Jason; Shabani, Bahman: A Critical Study of Stationary Energy Storage Polices in Australia],
    [an International Context The Role of Hydrogen and Battery Technologies; School of Engineering, RMIT University, 2015],
    [(3) #h(1em) Sterner, M.; Stadler, I.: Energiespeicher - Bedarf, Technologien, Integration; Springer, 2017],
    [(4) #h(1em) Eigen Daten, Fraunhofer UMSICHT + Wang, Zhiwen et al.: A review of marine renewable energy storage;],
    [International Journal of Energy Research, Volume 43, Issue 12; DOI: (10.1002/er.4444)],
    [(5) #h(1em) Bos, Martin: Storage of renewable electricity in methanol; ISBN: 978-90-365-4791-8;],
    [DOI: 10.3990/1.9789036547918],
    [(6) #h(1em) Doetsch, Chr.: Energiespeichertechnologien- & Anwendungen, Teil b – „Technologien“. [Video] ORCA.nrw_ORCA],
    [OER: Energiespeicher\_\#01b.mp4, 00:07:50-00:09:32 (CC BY-SA 4.0 International), 5.6.2023],
  )
  for (k, line) in src.enumerate() {
    draw.content(P(5, 815 + 19 * k), text(size: fs, line), anchor: "north-west")
  }
})
