// 图 9.9 美国东北部舞毒蛾防治中各类杀虫剂使用面积年际变化（堆叠面积图 a、b）
// 原图 1376×504 px；数据为按原图走势量取的近似值
#import "@preview/cetz:0.5.3": canvas, draw

#let PW = 1376
#let PH = 504
#let W = 14.5cm
#let u = W / PW
#let H = PH * u
#let P(x, y) = (x * u, -y * u)

#set page(width: W, height: H, margin: 0pt)
#set text(font: ("Noto Sans SC", "Times New Roman"), size: 6.0pt, lang: "zh", region: "cn")

// 堆叠面积图：years 数组 + 各层序列（自下而上）
#let stacked(x0, x1, y0, y1, years, series, ymax, yticks, xticks, xlab-size: 12.0pt) = {
  let xOf(yr) = x0 + (x1 - x0) * (yr - years.first()) / (years.last() - years.first())
  let yOf(v) = y1 - (y1 - y0) * v / ymax
  // 计算累积边界
  let n = years.len()
  let cum = ()
  for k in range(n) { cum.push(0.0) }
  // 每层多边形：上边界 = 之前累计 + 本层，下边界 = 之前累计
  let prev = ()
  for k in range(n) { prev.push(0.0) }
  for (name, col, vals) in series {
    let poly = ()
    // 上边界（左→右）
    let tops = ()
    for k in range(n) {
      let t = prev.at(k) + vals.at(k)
      tops.push(t)
      poly.push(P(xOf(years.at(k)), yOf(t)))
    }
    // 下边界（右→左）
    for k in range(n) {
      let idx = n - 1 - k
      poly.push(P(xOf(years.at(idx)), yOf(prev.at(idx))))
    }
    draw.line(..poly, close: true, fill: col, stroke: none)
    for k in range(n) { prev.at(k) = tops.at(k) }
  }
  // 坐标轴
  draw.line(P(x0, y0), P(x0, y1), stroke: 1pt + rgb("#777777"))
  draw.line(P(x0, y1), P(x1, y1), stroke: 1pt + rgb("#777777"))
  for (v, lab) in yticks {
    let y = yOf(v)
    draw.line(P(x0 - 6, y), P(x0, y), stroke: 1pt)
    draw.content(P(x0 - 14, y), anchor: "east", text(size: 5.6pt)[#lab])
  }
  for yr in xticks {
    let x = xOf(yr)
    draw.line(P(x, y1), P(x, y1 + 6), stroke: 1pt)
    draw.content(P(x, y1 + 14), anchor: "north", text(size: 5.6pt)[#yr])
  }
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ================= 面板 a =================
  let x0 = 158
  let x1 = 672
  let y0 = 22
  let y1 = 392
  let yearsA = (1940, 1943, 1946, 1948, 1949, 1950, 1951, 1953, 1954, 1957, 1958, 1959,
    1960, 1961, 1962, 1963, 1964, 1965, 1966, 1967, 1968, 1969, 1970, 1971, 1972,
    1973, 1974, 1975, 1976, 1977, 1978, 1979, 1980, 1981, 1982, 1983, 1984, 1985,
    1986, 1987, 1988, 1989, 1990, 1991, 1992)
  // 三层（下→上）：西维因（浅青）、滴滴涕（紫）、敌百虫（深蓝灰）
  let carbA = (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0)
  let ddtA = (0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0)
  // 直接按年份索引构造完整序列（用函数估计更简洁）
  let aCarb = ()
  let aDdt = ()
  let aTri = ()
  for yr in yearsA {
    // 西维因：1968 起出现，1973-1979 较多，1985 前为主
    let c = if yr < 1967 { 0.0 } else if yr <= 1986 { 30 * calc.exp(-((yr - 1973) * (yr - 1973)) / 24) + 12 * calc.exp(-((yr - 1980) * (yr - 1980)) / 10) } else { 0.0 }
    // 滴滴涕：1947-1960 大峰，1960s 小
    let d = if yr >= 1946 and yr <= 1958 { 150 * calc.exp(-((yr - 1950) * (yr - 1950)) / 6) } else if yr >= 1959 and yr <= 1961 { 290 * calc.exp(-((yr - 1960) * (yr - 1960)) / 0.3) } else if yr >= 1962 and yr <= 1966 { 50 * calc.exp(-((yr - 1964) * (yr - 1964)) / 2) } else { 0.0 }
    // 敌百虫：1970 起，最大 1984-1985
    let tr = if yr < 1970 { 0.0 } else if yr <= 1990 { 280 * calc.exp(-((yr - 1984) * (yr - 1984)) / 12) + 90 * calc.exp(-((yr - 1975) * (yr - 1975)) / 15) + 50 * calc.exp(-((yr - 1979) * (yr - 1979)) / 4) } else { 0.0 }
    aCarb.push(c)
    aDdt.push(d)
    aTri.push(tr)
  }
  stacked(x0, x1, y0, y1, yearsA, (
    ("西维因", rgb("#A9D9D2"), aCarb),
    ("滴滴涕", rgb("#7A5BA8"), aDdt),
    ("敌百虫", rgb("#3E4B6B"), aTri),
  ), 500, ((0, "0"), (50, "50"), (100, "100"), (150, "150"), (200, "200"), (250, "250"), (300, "300"), (350, "350"), (400, "400"), (450, "450"), (500, "500")),
  (1940, 1950, 1960, 1970, 1980, 1990))

  // 纵轴总标题（横排两字）
  draw.content(P(50, 200), anchor: "center", text(size: 12.0pt, align(center)[1000 \ 英亩]))
  // 图例
  draw.content(P(432, 90), anchor: "center", text(size: 13.2pt)[敌百虫])
  draw.rect(P(428, 116), P(456, 138), fill: rgb("#A9D9D2"), stroke: none)
  draw.content(P(470, 127), anchor: "west", text(size: 10.2pt)[西维因])
  draw.rect(P(428, 154), P(456, 176), fill: rgb("#7A5BA8"), stroke: none)
  draw.content(P(470, 165), anchor: "west", text(size: 10.2pt)[滴滴涕])
  // 面板标号
  draw.rect(P(600, 24), P(660, 78), fill: white, stroke: 1.4pt + rgb("#222222"))
  draw.content(P(630, 51), anchor: "center", text(size: 18.0pt, weight: "bold")[a])

  // ================= 面板 b =================
  let bx0 = 892
  let bx1 = 1338
  let by0 = 22
  let by1 = 392
  let yearsB = range(1960, 2016, step: 1)
  let b1 = ()
  let b2 = ()
  let b3 = ()
  let b4 = ()
  for yr in yearsB {
    // 吉普切克（绿）：面积很小
    let g = if yr >= 1970 and yr <= 2010 { 8 * calc.exp(-((yr - 1978) * (yr - 1978)) / 12) } else { 0.0 }
    // Mimic（蓝）：1980 后少量
    let m = if yr >= 1980 and yr <= 2015 { 20 * calc.exp(-((yr - 1988) * (yr - 1988)) / 25) + 15 * calc.exp(-((yr - 2008) * (yr - 2008)) / 10) } else { 0.0 }
    // 灭幼脲（红）：1982-1991 大峰，2000 后小峰
    let d = if yr >= 1981 and yr <= 2012 { 620 * calc.exp(-((yr - 1990) * (yr - 1990)) / 7.5) + 260 * calc.exp(-((yr - 2002) * (yr - 2002)) / 5) + 300 * calc.exp(-((yr - 2008) * (yr - 2008)) / 3) } else { 0.0 }
    // Bt（紫）：1980-2015 大峰
    let bt = if yr >= 1979 and yr <= 2016 { 800 * calc.exp(-((yr - 1990) * (yr - 1990)) / 18) + 300 * calc.exp(-((yr - 2001) * (yr - 2001)) / 8) + 330 * calc.exp(-((yr - 2008) * (yr - 2008)) / 4) } else { 0.0 }
    b1.push(g)
    b2.push(m)
    b3.push(d)
    b4.push(bt)
  }
  stacked(bx0, bx1, by0, by1, yearsB, (
    ("吉普切克", rgb("#5DC24A"), b1),
    ("Mimic", rgb("#2E5FA8"), b2),
    ("灭幼脲", rgb("#D62020"), b3),
    ("Bt", rgb("#7A5BA8"), b4),
  ), 1600, ((0, "0"), (200, "200"), (400, "400"), (600, "600"), (800, "800"), (1000, "1000"), (1200, "1200"), (1400, "1400"), (1600, "1600")),
  (1960, 1970, 1980, 1990, 2000, 2010))

  // 图例（左上）
  let lgx = 912
  let lgy = 34
  for (i, (name, col)) in (("吉普切克", rgb("#5DC24A")), ("Mimic", rgb("#2E5FA8")),
    ("灭幼脲", rgb("#D62020")), ("Bt", rgb("#7A5BA8"))).enumerate() {
    draw.rect(P(lgx, lgy + i * 28), P(lgx + 18, lgy + i * 28 + 18), fill: col, stroke: none)
    draw.content(P(lgx + 28, lgy + i * 28 + 9), anchor: "west", text(size: 10.2pt)[#name])
  }
  // 面板标号
  draw.rect(P(1270, 24), P(1330, 78), fill: white, stroke: 1.4pt + rgb("#222222"))
  draw.content(P(1300, 51), anchor: "center", text(size: 18.0pt, weight: "bold")[b])
})
