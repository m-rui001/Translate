// 图 13.5：另一稀疏树对经纬度空间的矩形分割与区域预测值
#set page(width: 11cm, height: (11 * 736 / 826) * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 8pt, lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw
#import "_adakit.typ": *
#let W = 826
#let H = 736
#let u = 11 / W
#let P(x, y) = (x * u, -y * u)
#let X(lon) = 155.0 + (lon + 124.0) * 63.9
#let Y(lat) = 517.0 - (lat - 34.0) * 61.0
#let cloud = ca-cloud(n: 1150)
#let hl(lat, lon1, lon2) = draw.line(P(X(lon1), Y(lat)), P(X(lon2), Y(lat)), stroke: 0.8pt + ink)
#let vl(lon, lat1, lat2) = draw.line(P(X(lon), Y(lat1)), P(X(lon), Y(lat2)), stroke: 0.8pt + ink)
#context canvas(length: 1cm, {
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)
  draw-cloud(P, X, Y, cloud, r: 2.15pt)
  hl(39.355, -124.5, -113.5)
  hl(38.485, -124.5, -121.655)
  hl(37.925, -124.5, -121.655)
  hl(34.675, -121.655, -113.5)
  hl(34.165, -121.655, -118.315)
  hl(33.59, -117.765, -113.5)
  vl(-121.655, 39.355, 32.3)
  vl(-118.315, 39.355, 34.675)
  vl(-117.765, 34.3, 32.3)
  vl(-116.33, 33.59, 32.3)
  for (lon, lat, v) in ((-123.4,39.2,[11.1]),(-122.8,38.8,[12.1]),(-122.0,39.0,[11.3]),(-121.7,38.8,[12.5]),(-121.2,38.5,[11.8]),(-118.8,38.6,[11.7]),(-116.4,37.8,[11.6]),(-120.7,37.6,[11.3]),(-121.1,36.6,[11.1]),(-121.6,35.8,[12.1]),(-121.6,35.2,[12.6]),(-116.8,35.8,[11.2]),(-123.2,34.8,[12.7]),(-122.4,34.6,[12.4]),(-122.3,34.9,[12.5]),(-121.0,34.3,[11.8]),(-120.6,33.4,[12.9]),(-118.7,33.6,[11.7]),(-118.2,33.2,[12.5]),(-117.7,32.9,[12.1]),(-117.5,33.3,[11.6]),(-116.5,33.4,[11.1]),(-115.3,33.3,[11.5])) {
    draw.content(P(X(lon), Y(lat)), text(size: 4.6pt, fill: ink, v), anchor: "center")
  }
  mapaxes(P)
})
