// ============================================================
// 图 26.9 —— 从第一模态切换到第二模态时的学习曲线：
// 初始表现、扩展可学习性、最终表现、模态切换与表现下滑（Performance Dip）
// 原图：figures/fig_26_9.png（1528×875 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1528
#let H = 875
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#222222")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en", size: 10.8pt)

// 三次贝塞尔采样
#let bez(p0, p1, p2, p3, n: 40) = {
  range(n + 1).map(i => {
    let t = i / n
    let s = 1 - t
    let x = s * s * s * p0.at(0) + 3 * s * s * t * p1.at(0) + 3 * s * t * t * p2.at(0) + t * t * t * p3.at(0)
    let y = s * s * s * p0.at(1) + 3 * s * s * t * p1.at(1) + 3 * s * t * t * p2.at(1) + t * t * t * p3.at(1)
    P(x, y)
  })
}
// 虚线竖直/水平线
#let dash-st = (paint: ink, thickness: 1.0pt, dash: "dashed")
// 双箭头
#let darrow(x1, y1, x2, y2) = {
  draw.line(P(x1, y1), P(x2, y2), stroke: (paint: ink, thickness: 1.5pt),
    mark: (start: "stealth", end: "stealth", size: 3.2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 坐标轴 ----------
  draw.line(P(84, 12), P(84, 548), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(84, 548), P(1520, 548), stroke: (paint: ink, thickness: 1.4pt))
  draw.content(P(1474, 580), anchor: "center", text(size: 11.5pt)[时间])
  draw.content(P(52, 160), anchor: "center", text(size: 11.5pt, rotate(-90deg, reflow: true)[绩效]))

  // ---------- 第一条学习曲线（第一模态） ----------
  let c1 = bez((84, 502), (96, 425), (175, 392), (300, 390), n: 30) + bez((300, 390), (450, 388), (620, 388), (790, 388), n: 24)
  draw.line(..c1, stroke: (paint: ink, thickness: 1.5pt, join: "round"))

  // ---------- 第二条学习曲线（第二模态，起点出现下滑） ----------
  let c2 = bez((798, 478), (806, 370), (858, 245), (1000, 188), n: 32) + bez((1000, 188), (1090, 155), (1210, 130), (1380, 128), n: 26) + bez((1380, 128), (1440, 126), (1480, 126), (1505, 126), n: 12)
  draw.line(..c2, stroke: (paint: ink, thickness: 1.5pt, join: "round"))

  // ---------- 竖直虚线（阶段分界） ----------
  draw.line(P(150, 255), P(150, 738), stroke: dash-st)
  draw.line(P(455, 255), P(455, 738), stroke: dash-st)
  draw.line(P(790, 68), P(790, 738), stroke: dash-st)

  // ---------- 水平虚线与 Performance Dip ----------
  draw.line(P(790, 326), P(1120, 326), stroke: dash-st)
  draw.line(P(798, 478), P(1120, 478), stroke: dash-st)
  darrow(926, 326, 926, 478)
  draw.content(P(1062, 386), anchor: "center", text(size: 10.8pt)[绩效])
  draw.content(P(1062, 430), anchor: "center", text(size: 10.8pt)[下降])
  draw.content(P(770, 310), anchor: "center", text(size: 10.8pt, rotate(-90deg, reflow: true)[模态切换]))

  // ---------- 底部阶段双箭头（Initial / Extended / Ultimate） ----------
  darrow(84, 599, 150, 599)
  darrow(150, 599, 455, 599)
  darrow(455, 599, 790, 599)
  let two(x, y, l1, l2) = {
    draw.content(P(x, y), anchor: "center", text(size: 10.8pt)[#l1])
    draw.content(P(x, y + 38), anchor: "center", text(size: 10.8pt)[#l2])
  }
  two(92, 630, [初始], [绩效])
  two(302, 630, [扩展], [可学习性])
  two(610, 630, [终极], [绩效])

  // ---------- 最下方两种模态的范围双箭头 ----------
  darrow(90, 760, 790, 760)
  darrow(790, 760, 1515, 760)
  draw.content(P(450, 800), anchor: "center", text(size: 10.8pt)[第一模态])
  draw.content(P(1150, 800), anchor: "center", text(size: 10.8pt)[第二模态])
}, length: 1cm)
