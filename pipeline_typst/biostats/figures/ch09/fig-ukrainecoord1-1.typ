#import "../_vec_common.typ": *
// 乌克兰城市经纬度散点图（lon vs lat）
#fig(960, 640, 12 / 960, P => {
  gpanel(P, 95, 35, 930, 570, xg: (140, 260, 380, 500, 620, 740, 860, 925), yg: (60, 165, 270, 375, 480, 560))
  let blue = rgb("#1f5fb0")
  let cities = (("Lutsk", 25.3, 50.75), ("Rivne", 26.25, 50.62), ("Chernihiv", 31.29, 51.49), ("Sumy", 34.8, 50.9),
    ("Kyiv", 30.52, 50.45), ("Hostomel", 30.27, 50.6), ("Lviv", 24.0, 49.83), ("Zhytomyr", 28.66, 50.25),
    ("Kharkiv", 36.23, 49.99), ("Izium", 37.27, 49.21), ("Ternopil", 25.6, 49.55), ("Khmelnytskyi", 26.99, 49.42),
    ("Cherkasy", 32.06, 49.44), ("Poltava", 34.55, 49.59), ("Kramatorsk", 37.58, 48.74), ("Ivano-Frankivsk", 24.7, 48.92),
    ("Vinnytsia", 28.47, 49.23), ("Kropyvnytskyi", 32.26, 48.51), ("Dnipro", 35.04, 48.46), ("Luhansk", 39.31, 48.57),
    ("Uzhhorod", 22.3, 48.6), ("Chernivtsi", 25.94, 48.29), ("Zaporizhzhia", 35.14, 47.84), ("Donetsk", 37.8, 48.0),
    ("Mykolaiv", 31.99, 46.97), ("Volnovakha", 37.49, 47.6), ("Mariupol", 37.55, 47.1), ("Melitopol", 35.37, 46.85),
    ("Odesa", 30.73, 46.48), ("Kherson", 32.62, 46.64), ("ostriv Zmiinyi", 30.25, 45.25), ("Simferopol", 34.1, 44.95),
    ("Sevastopol", 33.52, 44.6))
  // 映射经纬度 → 画布
  let X(lon) = 100 + (lon - 22.3) / 18 * 810
  let Y(lat) = 555 - (lat - 44.4) / 8 * 505
  for (s, lon, lat) in cities {
    let x = X(lon)
    let y = Y(lat)
    draw.circle(P(x, y), radius: 2.6pt, fill: black, stroke: none)
    t(P, x + 3, y - 8, s, size: 7.2pt, fill: blue)
  }
  t(P, 515, 615, [lon], size: 10pt, anchor: "center")
  t(P, 30, 300, [lat], size: 10pt, anchor: "center", rot: -90deg)
  for (x, s) in ((250, [25]), (500, [30]), (750, [35]), (900, [40])) { t(P, x, 590, s, size: 8pt, anchor: "center") }
  for (y, s) in ((555, [46]), (430, [48]), (300, [50]), (170, [52])) { t(P, 86, y, s, size: 8pt, anchor: "end") }
})
