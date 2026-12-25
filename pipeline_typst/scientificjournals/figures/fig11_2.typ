// 图 11.2：提交给皇家学会的论文数量，1900—1989（战争年份 1914–1918、1939–1945 涂黑）。
// 原图为标准柱状图（1901–1989 共 89 根柱）；柱高按原图像素量取后以矢量柱重绘。
#import "@preview/cetz:0.5.3": canvas, draw

// 画布：与原图 (1417, 1057) 同比例
#let W = 15.0
#let H = 15.0 * 1057 / 1417
#let u = W / 1417
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)

#let orange = rgb("#d77c41")
#let ink = rgb("#08162c")
#let grid = rgb("#d9d9d9")

// 坐标映射：1900 在 x=60，每年 14.6px；y 值 0 在 y=1006.4，每单位 2.0622px
#let X(yr) = 60 + (yr - 1900) * 14.6
#let Y(val) = 1006.4 - val * 2.0622

// 各年论文数（1901–1989；黑色为战争年份）
#let data = (
  (1901,123,false),(1902,120,false),(1903,151,false),(1904,135,false),(1905,232,false),
  (1906,159,false),(1907,144,false),(1908,169,false),(1909,178,false),(1910,181,false),
  (1911,191,false),(1912,231,false),(1913,200,false),(1914,185,true),(1915,134,true),
  (1916,101,true),(1917,104,true),(1918,87,true),(1919,97,false),(1920,126,false),
  (1921,170,false),(1922,188,false),(1923,193,false),(1924,213,false),(1925,234,false),
  (1926,256,false),(1927,277,false),(1928,317,false),(1929,282,false),(1930,296,false),
  (1931,370,false),(1932,356,false),(1933,379,false),(1934,372,false),(1935,334,false),
  (1936,364,false),(1937,332,false),(1938,293,false),(1939,265,true),(1940,180,true),
  (1941,119,true),(1942,73,true),(1943,76,true),(1944,87,true),(1945,104,true),
  (1946,168,false),(1947,178,false),(1948,231,false),(1949,203,false),(1950,300,false),
  (1951,377,false),(1952,296,false),(1953,333,false),(1954,377,false),(1955,351,false),
  (1956,336,false),(1957,312,false),(1958,343,false),(1959,304,false),(1960,334,false),
  (1961,345,false),(1962,376,false),(1963,351,false),(1964,331,false),(1965,361,false),
  (1966,341,false),(1967,320,false),(1968,327,false),(1969,291,false),(1970,288,false),
  (1971,316,false),(1972,316,false),(1973,323,false),(1974,367,false),(1975,400,false),
  (1976,413,false),(1977,365,false),(1978,365,false),(1979,380,false),(1980,336,false),
  (1981,345,false),(1982,313,false),(1983,355,false),(1984,338,false),(1985,309,false),
  (1986,318,false),(1987,342,false),(1988,313,false),(1989,310,false),
)

#set page(width: W * 1cm, height: H * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
#context canvas({
  // 白色满幅底板，固定包围盒
  draw.rect(P(0, 0), P(1417, 1057), fill: white, stroke: none)

  // 标题
  draw.content(P(708, 46), text(size: 9pt, weight: "bold", fill: ink)[1900—1989 年提交给皇家学会的论文], anchor: "center")

  // 水平网格线与 y 轴刻度值
  for k in range(0, 10) {
    let v = k * 50
    let y = Y(v)
    draw.line(P(62, y), P(1364, y), stroke: (paint: grid, thickness: 0.5pt))
    draw.content(P(52, y), text(size: 6.8pt, fill: ink)[#v], anchor: "east")
  }

  // 柱形
  for (yr, val, war) in data {
    let x = X(yr)
    let col = if war { ink } else { orange }
    draw.rect(P(x - 2.5, Y(val)), P(x + 2.5, 1006.4), fill: col, stroke: none)
  }

  // 坐标轴
  draw.line(P(60, 75), P(60, 1007), stroke: (paint: ink, thickness: 1.4pt))
  draw.line(P(60, 1007), P(1375, 1007), stroke: (paint: ink, thickness: 1.4pt))

  // x 轴刻度（每 5 年）与年份标签 1900..1990
  for k in range(0, 19) {
    let x = 60 + 73.0 * k
    draw.line(P(x, 1007), P(x, 1017), stroke: (paint: ink, thickness: 1.2pt))
    draw.content(P(x, 1021), text(size: 6.8pt, fill: ink)[#(1900 + 5 * k)], anchor: "north")
  }
})
