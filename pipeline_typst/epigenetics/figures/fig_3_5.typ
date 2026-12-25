// 图 3.5：RNA 释放速率决定 PRC2 招募（沉默）还是驱逐（激活）
#set page(width: 13cm, height: (13 * 1094 / 1510) * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7.4pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1510
#let H = 1094
#let u = 13 / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")
#let grey = rgb("#9a9a9a")
#let rna-c = rgb("#2a3f9e")
#let prc-c = rgb("#e07a70")
#let red-c = rgb("#d84030")
#let blu-c = rgb("#3a7ac0")

#let ss(t) = {
  let c = calc.min(1.0, calc.max(0.0, t))
  3 * c * c - 2 * c * c * c
}

// 核小体三连体（灰色小圆桶）
#let nuc3(x, y) = {
  draw.line(P(x - 45, y), P(x + 45, y), stroke: 2.2pt + rgb("#666666"))
  for dx in (-42, 0, 42) {
    draw.circle(P(x + dx, y), radius: (15 * u, 13 * u), fill: rgb("#b0b0b0"), stroke: 1.2pt + rgb("#555555"))
    draw.circle(P(x + dx - 3, y - 2), radius: (9 * u, 8 * u), fill: rgb("#d0d0d0"), stroke: 0.6pt + rgb("#777777"))
    draw.bezier(P(x + dx - 12, y + 8), P(x + dx + 12, y - 8), P(x + dx - 16, y - 8), P(x + dx + 14, y + 8), stroke: 1.2pt + rgb("#333333"))
  }
}

// 蓝色 RNA 波浪线
#let rnawave(pts, th: 3pt) = {
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    draw.bezier(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), P(a.at(0) - 22, a.at(1) - 12), P(b.at(0) + 10, b.at(1) + 18), stroke: (paint: rna-c, thickness: th))
  }
}

// PRC2 弯月形（红色粗弧）
#let prc2(x, y, s: 1.0, rot: 0) = {
  draw.bezier(P(x - 25 * s, y - 5 * s), P(x + 35 * s, y + 10 * s), P(x - 25 * s, y - 75 * s), P(x + 45 * s, y - 50 * s),
    stroke: (paint: prc-c, thickness: 13pt * s))
  draw.bezier(P(x + 35 * s, y + 10 * s), P(x + 38 * s, y - 32 * s), P(x + 55 * s, y + 5 * s), P(x + 56 * s, y - 20 * s),
    stroke: (paint: prc-c, thickness: 8pt * s))
}

// 小灰箭头
#let garr(x1, y1, x2, y2, th: 2pt) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#333333"), thickness: th), mark: (end: "stealth", scale: 0.8, fill: rgb("#333333")))
}

// 采样曲线并填充
#let curve-fill(xmap, ymap, t1, t2, f, fill-col, line-col) = {
  let pts = ()
  let n = 120
  for i in range(n + 1) {
    let t = t1 + (t2 - t1) * i / n
    pts.push((xmap(t), ymap(f(t))))
  }
  // 闭合到底部
  let poly = ((xmap(t1), ymap(0)),) + pts + ((xmap(t2), ymap(0)),)
  draw.line(..poly.map(p => P(..p)), close: true, fill: fill-col, stroke: none)
  draw.line(..pts.map(p => P(..p)), stroke: 2pt + line-col)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a：机制示意 =================
  draw.content(P(152, 58), text(size: 9.3pt, weight: "bold", "a"), anchor: "west")

  // 上排：染色质 + 转录（kt）→ RNA 结合（kr）
  nuc3(365, 200)
  garr(520, 205, 640, 205, th: 2.2pt)
  draw.content(P(575, 180), text(size: 6.5pt, "kt"), anchor: "center")
  nuc3(770, 200)
  rnawave(((750, 185), (815, 150), (870, 165), (915, 110), (935, 95)))
  draw.content(P(835, 92), text(size: 6.8pt, weight: "bold", fill: rna-c, "RNA"), anchor: "center")
  garr(965, 205, 1075, 205, th: 2.2pt)
  draw.content(P(1020, 180), text(size: 6.5pt, "kr"), anchor: "center")
  nuc3(1190, 200)
  rnawave(((1185, 100), (1225, 75), (1265, 90), (1300, 45), (1340, 60)))

  // 垂直双向箭头与标注
  draw.content(P(270, 300), text(size: 6.5pt, "染色质"), anchor: "center")
  draw.content(P(270, 326), text(size: 6.5pt, "结合"), anchor: "center")
  garr(385, 255, 385, 352, th: 2pt)
  garr(430, 352, 430, 255, th: 2pt)
  draw.content(P(720, 300), text(size: 6.5pt, "RNA"), anchor: "center")
  draw.content(P(720, 326), text(size: 6.5pt, "结合"), anchor: "center")
  garr(780, 255, 780, 352, th: 2pt)
  garr(825, 352, 825, 255, th: 2pt)

  // 下排左：PRC2 结合染色质
  draw.content(P(305, 428), text(size: 6.8pt, fill: red-c, weight: "bold", "PRC2"), anchor: "center")
  prc2(385, 445)
  nuc3(365, 525)
  // RNA binding（左→中）
  draw.content(P(575, 482), text(size: 6.5pt, "RNA"), anchor: "center")
  draw.content(P(575, 506), text(size: 6.5pt, "结合"), anchor: "center")
  garr(530, 522, 648, 522, th: 2pt)
  garr(648, 548, 530, 548, th: 2pt)
  // 下排中：RNA 招募 PRC2
  prc2(820, 458)
  rnawave(((765, 510), (825, 470), (870, 495), (900, 450)))
  nuc3(770, 525)
  // kr 箭头
  garr(960, 515, 1068, 515, th: 2.2pt)
  draw.content(P(1015, 490), text(size: 6.5pt, "kr"), anchor: "center")
  // 下排右：PRC2 被驱逐
  prc2(1245, 415)
  rnawave(((1195, 410), (1240, 378), (1280, 450), (1310, 395)))
  nuc3(1190, 525)

  // ================= 面板 b：慢速释放 =================
  draw.content(P(154, 604), text(size: 9.3pt, weight: "bold", "b"), anchor: "west")
  draw.content(P(455, 600), text(size: 7.2pt, "慢速 RNA 释放：PRC2 招募与沉默"), anchor: "center")
  // 坐标映射：x(t)=180+26t，y(v)=958-4.55v
  let Xb(t) = 180 + 26 * t
  let Yb(v) = 958 - 4.55 * v
  let fb(t) = {
    if t < 9.3 { 36.5 * ss(t / 1.3) }
    else if t < 11.2 { 36.5 + 22.5 * ss((t - 9.3) / 1.7) }
    else { 59 - 2.5 * (t - 11.2) / 8.8 }
  }
  curve-fill(Xb, Yb, 0, 20, fb, rgb("#f2c8c4"), red-c)
  // 坐标框与刻度
  draw.rect(P(Xb(0), Yb(70)), P(Xb(20), Yb(0)), stroke: 1.2pt + ink, fill: none)
  for vi in range(8) {
    let v = vi * 10
    draw.line(P(Xb(0) - 8, Yb(v)), P(Xb(0), Yb(v)), stroke: 1pt + ink)
    draw.content(P(Xb(0) - 14, Yb(v)), text(size: 6.0pt, str(v)), anchor: "east")
  }
  for ii in range(5) {
    let t = ii * 5
    draw.line(P(Xb(t), Yb(0)), P(Xb(t), Yb(0) + 8), stroke: 1pt + ink)
    draw.content(P(Xb(t), Yb(0) + 16), text(size: 6.0pt, str(t)), anchor: "center")
  }
  draw.content(P(88, 800), text(size: 6.8pt, rotate(-90deg, reflow: true)[PRC2 结合量（%）]), anchor: "center")
  draw.content(P(445, 1042), text(size: 7.2pt, "时间（分钟）"), anchor: "center")
  // 虚线转录标记
  draw.line(P(Xb(9.3), Yb(70)), P(Xb(9.3), Yb(0)), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(Xb(10.4), Yb(65)), P(Xb(9.5), Yb(65)), stroke: (paint: ink, thickness: 0.8pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.content(P(Xb(10.6), Yb(65)), text(size: 6.3pt, "转录"), anchor: "west")
  draw.content(P(190, Yb(64)), text(size: 6.3pt, "kr = 1"), anchor: "west")
  draw.content(P(190, Yb(59)), text(size: 6.3pt, "总 RNA 分子数 = 57"), anchor: "west")

  // ================= 面板 c：快速释放 =================
  draw.content(P(840, 604), text(size: 9.3pt, weight: "bold", "c"), anchor: "west")
  draw.content(P(1120, 600), text(size: 7.2pt, "快速 RNA 释放：PRC2 驱逐与激活"), anchor: "center")
  let Xc(t) = 870 + 26 * t
  let Yc(v) = 958 - 4.55 * v
  let fc(t) = {
    if t < 9.0 { 36.5 * ss(t / 1.3) }
    else { 33 * calc.exp(-(t - 9.0) / 1.4) + 3.5 }
  }
  curve-fill(Xc, Yc, 0, 20, fc, rgb("#bcdcf0"), blu-c)
  draw.rect(P(Xc(0), Yc(70)), P(Xc(20), Yc(0)), stroke: 1.2pt + ink, fill: none)
  for vi in range(8) {
    let v = vi * 10
    draw.line(P(Xc(0) - 8, Yc(v)), P(Xc(0), Yc(v)), stroke: 1pt + ink)
    draw.content(P(Xc(0) - 14, Yc(v)), text(size: 6.0pt, str(v)), anchor: "east")
  }
  for ii in range(5) {
    let t = ii * 5
    draw.line(P(Xc(t), Yc(0)), P(Xc(t), Yc(0) + 8), stroke: 1pt + ink)
    draw.content(P(Xc(t), Yc(0) + 16), text(size: 6.0pt, str(t)), anchor: "center")
  }
  draw.content(P(780, 800), text(size: 6.8pt, rotate(-90deg, reflow: true)[PRC2 结合量（%）]), anchor: "center")
  draw.content(P(1130, 1042), text(size: 7.2pt, "时间（分钟）"), anchor: "center")
  draw.line(P(Xc(9.0), Yc(70)), P(Xc(9.0), Yc(0)), stroke: (paint: ink, thickness: 0.8pt, dash: "dashed"))
  draw.line(P(Xc(10.2), Yc(65)), P(Xc(9.2), Yc(65)), stroke: (paint: ink, thickness: 0.8pt), mark: (end: "stealth", scale: 0.5, fill: ink))
  draw.content(P(Xc(10.4), Yc(65)), text(size: 6.3pt, "转录"), anchor: "west")
  draw.content(P(884, Yc(64)), text(size: 6.3pt, "kr = 1,000"), anchor: "west")
  draw.content(P(884, Yc(59)), text(size: 6.3pt, "总 RNA 分子数 = 878"), anchor: "west")
})
