// fig16.4：iTOPF 船舶油污泄漏统计图（CeTZ 重绘）
// 原图 1994×929 px。左图 a) 为桑基图（Medium spills / Large spills 各年代占比），右图 b) 为
// 1970–2021 年逐年泄漏次数柱状图（蓝 = 7-700 tonnes，绿 = >700 tonnes，红线 = 十年平均），
// 底部为图例与英文说明框。柱高与红线按原图像素逐根/逐段量取。
#import "@preview/cetz:0.5.3": canvas, draw

#set page(width: 18cm, height: 8.3862cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "en")
#let W = 1994
#let H = 929
#let u = 18 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(40)
#let blue = rgb(69, 150, 203)
#let green = rgb(47, 154, 136)
#let light-blue = rgb(168, 204, 228)
#let light-green = rgb(163, 200, 193)
#let navy = rgb(78, 85, 131)
#let bar-blue = rgb(74, 120, 182)
#let bar-green = rgb(81, 177, 166)
#let red = rgb(176, 82, 92)

// ── 逐年柱数据：(年份, 总高度, 绿色部分高度)（单位≈吨；按原图 5.5px/吨 量取）──
#let bars = (
  (1970, 35.6, 28.5), (1971, 31.6, 13.6), (1972, 74.5, 26.5), (1973, 58.5, 30.5),
  (1974, 116.5, 26.5), (1975, 115.6, 19.6), (1976, 92.5, 25.6), (1977, 85.6, 15.6),
  (1978, 81.6, 22.5), (1979, 91.6, 31.5), (1980, 64.5, 12.7), (1981, 60.7, 6.5),
  (1982, 49.6, 3.6), (1983, 64.5, 12.5), (1984, 33.6, 7.6), (1985, 40.7, 7.6),
  (1986, 33.6, 6.5), (1987, 37.6, 10.5), (1988, 20.7, 9.5), (1989, 44.5, 12.5),
  (1990, 63.6, 13.6), (1991, 36.7, 6.7), (1992, 40.7, 9.6), (1993, 41.6, 10.7),
  (1994, 34.5, 8.7), (1995, 22.7, 2.7), (1996, 22.7, 3.0), (1997, 37.6, 9.6),
  (1998, 29.6, 4.5), (1999, 24.7, 4.5), (2000, 24.7, 3.6), (2001, 20.7, 2.7),
  (2002, 13.6, 2.7), (2003, 22.7, 3.0), (2004, 24.7, 4.5), (2005, 24.7, 2.5),
  (2006, 15.6, 3.6), (2007, 14.7, 2.7), (2008, 7.6, 0.5), (2009, 8.7, 1.6),
  (2010, 8.7, 3.6), (2011, 4.7, 0.7), (2012, 6.5, 0.2), (2013, 7.6, 2.5),
  (2014, 4.7, 2.5), (2015, 7.6, 1.6), (2016, 4.7, 0.5), (2017, 5.6, 1.6),
  (2018, 5.8, 2.7), (2019, 2.7, 0.5), (2020, 3.6, 0.2), (2021, 5.6, 0.5),
)

// ── 桑基图：每个年代的节点范围与蓝/绿占比 ──
// (年代标签, 节点 y0, 节点 y1, 蓝%, 绿%)
#let decades = (
  ("2020s", 108, 110, 1, 1),
  ("2010s", 134, 149, 3, 4),
  ("2000s", 175, 219, 11, 7),
  ("1990s", 244, 337, 20, 16),
  ("1980s", 360, 480, 26, 20),
  ("1970s", 501, 742, 39, 52),
)

// 三次贝塞尔曲线取点
#let bez(p0, p1, p2, p3, t) = {
  let mt = 1 - t
  (mt * mt * mt * p0.at(0) + 3 * mt * mt * t * p1.at(0) + 3 * mt * t * t * p2.at(0) + t * t * t * p3.at(0),
   mt * mt * mt * p0.at(1) + 3 * mt * mt * t * p1.at(1) + 3 * mt * t * t * p2.at(1) + t * t * t * p3.at(1))
}

// 流带：从源 (x0, ys0..ys1) 到目标 (x1, yt0..yt1)，上下边均为 S 形三次曲线
#let ribbon(x0, ys0, ys1, x1, yt0, yt1, col) = {
  let pts = ()
  let n = 28
  for i in range(n + 1) {
    let t = i / n
    let q = bez((x0, ys0), (x0 + 180, ys0), (x1 - 180, yt0), (x1, yt0), t)
    pts.push(P(q.at(0), q.at(1)))
  }
  for i in range(n + 1) {
    let t = 1 - i / n
    let q = bez((x0, ys1), (x0 + 180, ys1), (x1 - 180, yt1), (x1, yt1), t)
    pts.push(P(q.at(0), q.at(1)))
  }
  draw.line(..pts, fill: col, stroke: none, close: true)
}

#context canvas({
  // 白色满幅底板，固定 bbox
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ══════════ 左图 a) 桑基图 ══════════
  draw.content(P(110, 30), anchor: "north-west", text(size: 8.5pt, fill: ink, "a)"))

  // 源条
  draw.rect(P(122, 167), P(137, 433), fill: blue, stroke: none)
  draw.rect(P(122, 440), P(137, 710), fill: green, stroke: none)
  draw.content(P(56, 283), anchor: "center", text(size: 7.4pt, fill: luma(20), "Medium spills"))
  draw.content(P(56, 580), anchor: "center", text(size: 7.4pt, fill: luma(20), "Large spills"))

  let blue-h = 433 - 167
  let green-h = 710 - 440
  let bpcts = (1, 3, 11, 20, 26, 39)
  let gpcts = (1, 4, 7, 16, 20, 52)

  // 按年代绘制流带：先绿后蓝（蓝叠在上）
  let cur-b = 167.0
  let cur-g = 440.0
  let tgt = ()
  for (i, d) in decades.enumerate() {
    let (lbl, y0, y1, bp, gp) = d
    let h = y1 - y0
    let bh = h * bp / (bp + gp)
    tgt.push((y0, y0 + bh, y1))
    let ys0b = cur-b
    let ys1b = cur-b + blue-h * bp / 100
    let ys0g = cur-g
    let ys1g = cur-g + green-h * gp / 100
    ribbon(137, ys0g, ys1g, 684, y0 + bh, y1, light-green)
    ribbon(137, ys0b, ys1b, 684, y0, y0 + bh, light-blue)
    cur-b = ys1b
    cur-g = ys1g
  }

  // 目标节点条 + 年代标签 + 节点内百分比
  for (i, d) in decades.enumerate() {
    let (lbl, y0, y1, bp, gp) = d
    let (t0, tmid, t1) = tgt.at(i)
    draw.rect(P(684, y0), P(708, y1), fill: navy, stroke: none)
    draw.content(P(726, (y0 + y1) / 2), anchor: "west", text(size: 7.0pt, fill: ink, lbl))
    // 百分比标注（蓝在节点上半、绿在下半；极窄节点上下错开）
    let yblue = if y1 - y0 < 12 { y0 - 8 } else { (y0 + tmid) / 2 }
    let ygreen = if y1 - y0 < 12 { y1 + 10 } else { (tmid + y1) / 2 }
    draw.content(P(668, yblue), anchor: "east", text(size: 7.2pt, fill: rgb(38, 98, 168), str(bp) + "%"))
    draw.content(P(668, ygreen), anchor: "east", text(size: 7.2pt, fill: rgb(28, 126, 108), str(gp) + "%"))
  }

  // ══════════ 右图 b) 柱状年度图 ══════════
  draw.content(P(781, 30), anchor: "north-west", text(size: 8.5pt, fill: ink, "b)"))
  let ax = 879
  let base = 719
  let sc = 5.5 // 每吨像素数
  // 坐标轴
  draw.line(P(ax, 60), P(ax, base), stroke: 0.9pt + ink)
  draw.line(P(ax, base), P(1978, base), stroke: 0.9pt + ink)
  // y 轴刻度与标签
  for (i, val) in (120, 100, 80, 60, 40, 20, 0).enumerate() {
    let yy = 60 + i * (base - 60) / 6
    draw.line(P(ax - 8, yy), P(ax, yy), stroke: 0.7pt + ink)
    draw.content(P(ax - 14, yy), anchor: "east", text(size: 6.6pt, fill: ink, str(val)))
  }
  // y 轴标题（竖排）
  draw.content(P(800, 390), anchor: "center", text(size: 7.2pt, fill: ink, rotate(-90deg, reflow: true, "Number of spills")))
  // 柱体：绿（>700 吨）在下，蓝（7-700 吨）叠在上
  for (year, tot, grn) in bars {
    let cx = 915 + (year - 1970) * 20.3
    let x0 = cx - 7.5
    let x1 = cx + 7.5
    let ytop = base - tot * sc
    let ymid = base - grn * sc
    draw.rect(P(x0, ymid), P(x1, base), fill: bar-green, stroke: none)
    draw.rect(P(x0, ytop), P(x1, ymid + 0.4), fill: bar-blue, stroke: none)
  }
  // 十年平均红线（阶梯状水平线）与数值标签
  let avg = (("78.8", 78.8, 907, 1085), ("45.4", 45.4, 1085, 1272), ("35.8", 35.8, 1272, 1459), ("18.1", 18.1, 1459, 1646), ("6.3", 6.3, 1646, 1848), ("5.0", 5.0, 1848, 1965))
  for (txt, val, xa, xb) in avg {
    let yy = base - val * sc
    draw.line(P(xa, yy), P(xb, yy), stroke: 0.9pt + red)
    if xb > xa and val >= 6 {
      draw.content(P(xa + 4, yy - 10), anchor: "south-west", text(size: 6.4pt, fill: ink, txt))
    } else {
      draw.content(P(xb - 4, yy - 12), anchor: "south-east", text(size: 6.4pt, fill: ink, txt))
    }
  }
  // 竖向连接段（阶梯跳变）
  let avgs = (78.8, 45.4, 35.8, 18.1, 6.3, 5.0)
  let bounds = (1085, 1272, 1459, 1646, 1848)
  for i in range(5) {
    draw.line(P(bounds.at(i), base - avgs.at(i) * sc), P(bounds.at(i), base - avgs.at(i + 1) * sc), stroke: 0.9pt + red)
  }

  // x 轴刻度标签（每 3 年：1970,1973,...,2018 + 2021）
  for k in range(0, 17) {
    let year = 1970 + k * 3
    let cx = 915 + (year - 1970) * 20.3
    draw.line(P(cx, base), P(cx, base + 7), stroke: 0.7pt + ink)
    draw.content(P(cx, base + 12), anchor: "north", text(size: 5.8pt, fill: ink, str(year)))
  }
  draw.content(P(1950, base + 12), anchor: "north", text(size: 5.8pt, fill: ink, "2021"))

  // ITOPF 徽标（右上角，圆角框 + 波浪条纹）
  draw.rect(P(1920, 8), P(1986, 72), radius: 4 * u, fill: rgb(36, 122, 156), stroke: none)
  draw.content(P(1953, 26), anchor: "center", text(size: 4.6pt, weight: "bold", fill: white, "ITOPF"))
  for i in range(4) {
    let yy = 42 + i * 6
    draw.line(P(1934, yy), P(1972, yy), stroke: 1.0pt + rgb(200, 230, 240))
  }

  // 图例框（b 图下方居中）
  draw.rect(P(985, 758), P(1895, 791), fill: white, stroke: 0.7pt + luma(205))
  draw.rect(P(1030, 769), P(1052, 781), fill: rgb(48, 172, 155), stroke: none)
  draw.content(P(1060, 775), anchor: "west", text(size: 4.9pt, fill: ink, ">700 tonnes"))
  draw.rect(P(1235, 769), P(1257, 781), fill: rgb(56, 112, 178), stroke: none)
  draw.content(P(1265, 775), anchor: "west", text(size: 4.9pt, fill: ink, "7-700 tonnes"))
  draw.line(P(1450, 775), P(1485, 775), stroke: 1.0pt + red)
  draw.content(P(1495, 775), anchor: "west", text(size: 4.9pt, fill: ink, "Average number of spills per year by decade"))

  // ══════════ 底部英文说明框 ══════════
  draw.rect(P(0, 826), P(1994, 920), radius: 3 * u, fill: rgb(216, 224, 237), stroke: none)
  draw.content(P(997, 840), anchor: "north", text(size: 7.8pt, fill: rgb(52, 96, 112), "The International Tanker Owner Pollution Federation (ITOPF) is a not for profit organisation that promotes the most effective"))
  draw.content(P(997, 876), anchor: "north", text(size: 7.8pt, fill: rgb(52, 96, 112), "responses to ship sourced spills in the marine environment (https://www.itopf.org/)"))
})
