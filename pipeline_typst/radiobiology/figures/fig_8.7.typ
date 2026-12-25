// =====================================================================
// 图 8.7 —— 受孕后不同发育阶段电离辐射的确定性效应（着床前死亡、
// 神经病理、畸形、生长迟缓）与致癌风险
// 原图：fig_8.7.png（1247×653 px）
// 纯 CeTZ 手绘：发育阶段时间轴（Pre / Implantation 9–14 d / Major
// organogenesis 15–50 d / Fetal growth 50–280 d），四条效应曲线
// （Prenatal death、Neuropathology、Malformations、Growth retardation）
// 与紫色致癌风险带。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1247
#let H = 653
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 折线/曲线（贝塞尔近似用折线）
#let curve(pts, color, dash: none, thick: 3pt) = {
  for i in range(pts.len() - 1) {
    let (x1, y1) = pts.at(i)
    let (x2, y2) = pts.at(i + 1)
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: color, thickness: thick, dash: dash))
  }
}

// 带圆润峰值的曲线数据：用二次插值点
#let smooth(ctrl, color, dash: none, thick: 3pt) = {
  let pts = ()
  for i in range(ctrl.len() - 1) {
    let (x1, y1) = ctrl.at(i)
    let (x2, y2) = ctrl.at(i + 1)
    for j in range(6) {
      let t = j / 6
      pts.push((x1 + (x2 - x1) * t, y1 + (y2 - y1) * t))
    }
  }
  pts.push(ctrl.at(ctrl.len() - 1))
  curve(pts, color, dash: dash, thick: thick)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 左侧竖条 =================
  draw.rect(P(0, 8), P(60, 470), fill: rgb("#f2c9b8"), stroke: none)
  draw.content(P(30, 240), text(size: 12pt, rotate(-90deg, reflow: true)[辐射可能的确定性效应]), anchor: "center")

  // ================= 坐标轴 =================
  draw.line(P(72, 470), P(72, 20), stroke: (paint: black, thickness: 2pt))
  draw.line(P(72, 470), P(1238, 470), stroke: (paint: black, thickness: 2pt))
  // 阶段竖分隔线
  for x in (96, 286, 800) {
    draw.line(P(x, 470), P(x, 620), stroke: (paint: black, thickness: 2pt))
  }

  // ================= 四条效应曲线 =================
  // Prenatal death（紫，单调下降）
  let pd = ((84, 50), (200, 42), (300, 44), (350, 68), (430, 140), (520, 210), (620, 280), (760, 360), (900, 430), (1000, 464))
  smooth(pd, rgb("#8a3a8a"), thick: 3.4pt)
  T(320, 26, [产前死亡], size: 12pt, fill: rgb("#8a3a8a"))
  draw.line(P(332, 38), P(332, 56), stroke: (paint: rgb("#8a3a8a"), thickness: 2pt))
  draw.circle(P(332, 56), radius: 4 * u, fill: rgb("#8a3a8a"), stroke: none)

  // Neuropathology（深蓝，尖峰）
  let np = ((180, 428), (300, 428), (360, 420), (390, 390), (430, 250), (470, 130), (510, 100), (550, 110), (600, 150), (680, 230), (800, 300), (960, 360), (1120, 390), (1220, 394))
  smooth(np, rgb("#2a3a8a"), thick: 3.4pt)
  T(480, 22, [神经病理], size: 12pt, fill: rgb("#2a3a8a"))
  draw.line(P(540, 36), P(540, 86), stroke: (paint: rgb("#2a3a8a"), thickness: 2pt))
  draw.circle(P(540, 86), radius: 4 * u, fill: rgb("#2a3a8a"), stroke: none)

  // Malformations（浅蓝点线）
  let mf = ((120, 456), (360, 456), (470, 448), (520, 420), (560, 350), (610, 290), (660, 322), (700, 390), (740, 448), (780, 462))
  smooth(mf, rgb("#5a9ad0"), dash: (4pt, 4pt), thick: 3pt)
  T(700, 26, [畸形], size: 12pt, fill: rgb("#5a9ad0"))
  draw.line(P(742, 38), P(742, 150), P(700, 268), P(600, 310), stroke: (paint: rgb("#5a9ad0"), thickness: 1.6pt))
  draw.circle(P(600, 310), radius: 4 * u, fill: rgb("#5a9ad0"), stroke: none)

  // Growth retardation（橙虚线）
  let gr = ((400, 308), (500, 290), (560, 270), (620, 240), (680, 224), (760, 238), (840, 280), (920, 320), (1040, 356), (1220, 364))
  smooth(gr, rgb("#e0a03a"), dash: (7pt, 4pt), thick: 3pt)
  T(1010, 26, [生长迟缓], size: 12pt, fill: rgb("#e0a03a"))
  draw.line(P(1058, 38), P(1058, 170), P(960, 310), stroke: (paint: rgb("#e0a03a"), thickness: 1.6pt))
  draw.circle(P(960, 310), radius: 4 * u, fill: rgb("#e0a03a"), stroke: none)

  // 致癌风险紫色带
  let cr = (P(470, 420), P(1150, 444), P(1240, 430), P(1150, 464), P(470, 470))
  // 实际上是一条箭头带
  draw.line(P(470, 450), P(1180, 450), stroke: (paint: rgb("#c8b8e0"), thickness: 26pt))
  draw.line(P(1180, 436), P(1240, 450), P(1180, 464), close: true, fill: rgb("#c8b8e0"), stroke: none)
  T(1080, 452, [致癌风险], size: 12pt, fill: rgb("#5a2a6a"))

  // ================= 底部阶段图标与文字 =================
  // Pre
  draw.circle(P(48, 530), radius: 30 * u, fill: rgb("#f2c8d8"), stroke: rgb("#c08aa0"))
  for k in range(6) {
    let a = k * 60deg
    draw.line(P(48, 530), P(48 + 26 * calc.cos(a), 530 + 26 * calc.sin(a)), stroke: (paint: rgb("#c08aa0"), thickness: 1.6pt))
    draw.circle(P(48 + 26 * calc.cos(a), 530 + 26 * calc.sin(a)), radius: 6 * u, fill: rgb("#8fb0d8"), stroke: none)
  }
  T(50, 580, [着床前], size: 12pt, fill: rgb("#888888"))
  T(48, 640, "0", size: 11pt)

  // Implantation
  draw.circle(P(180, 520), radius: 44 * u, fill: rgb("#f2d8d0"), stroke: rgb("#d0a0a0"))
  draw.circle(P(180, 510), radius: 24 * u, fill: rgb("#b8c8e0"), stroke: rgb("#7a9ab8"))
  draw.rect(P(150, 528), P(210, 548), fill: rgb("#e8a8a8"), stroke: rgb("#c08a8a"), radius: 4pt)
  T(200, 568, [着床], size: 12pt, fill: rgb("#555555"))
  T(196, 640, [← 9–14 天 →], size: 11pt)

  // Major organogenesis
  draw.circle(P(610, 524), radius: 42 * u, fill: rgb("#f2d8d0"), stroke: rgb("#d0a0a0"))
  draw.circle(P(616, 520), radius: 22 * u, fill: rgb("#e8b0b0"), stroke: rgb("#c08a8a"))
  T(620, 580, [器官形成期], size: 12pt, fill: rgb("#555555"))
  T(616, 640, [← 15–50 天 →], size: 11pt)

  // Fetal growth
  draw.circle(P(1152, 500), radius: 30 * u, fill: rgb("#f2d8d0"), stroke: rgb("#d0a0a0"))
  draw.circle(P(1146, 520), radius: 20 * u, fill: rgb("#f2d8d0"), stroke: rgb("#d0a0a0"))
  T(1120, 580, [胎儿生长], size: 12pt, fill: rgb("#555555"))
  T(1120, 640, [← 50–280 天 →], size: 11pt)

  // 底部横条
  draw.rect(P(72, 620), P(1238, 644), fill: rgb("#f2d8d0"), stroke: none)
  T(660, 632, [受孕后天数], size: 12pt)
})
