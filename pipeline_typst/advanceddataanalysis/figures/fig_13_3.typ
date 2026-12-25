// 图 13.3：稀疏回归树对经纬度空间的矩形分割及区域预测值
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
  // 矩形分割线（稀疏树）
  hl(39.355, -124.5, -113.5)
  hl(38.485, -124.5, -121.655)
  hl(37.925, -124.5, -121.655)
  hl(34.675, -121.655, -113.5)
  hl(34.165, -121.655, -118.315)
  hl(33.59, -117.765, -113.5)
  vl(-121.655, 39.355, 32.3)
  vl(-120.275, 39.355, 34.675)
  vl(-118.315, 39.355, 34.675)
  vl(-117.765, 34.3, 32.3)
  vl(-116.33, 33.59, 32.3)
  // 区域预测值标签
  for (lon, lat, v) in ((-119.4,39.05,[11.7]),(-118.4,40.6,[11.3]),(-122.9,38.05,[12.1]),(-121.5,36.55,[11.8]),(-116.9,36.55,[11.3]),(-123.3,35.1,[12.5]),(-120.0,33.25,[12.9]),(-118.3,33.65,[11.7]),(-118.6,34.3,[12.4]),(-118.1,33.5,[12.5]),(-115.5,34.3,[11.6]),(-114.7,33.15,[11.2])) {
    draw.content(P(X(lon), Y(lat)), text(size: 4.6pt, fill: ink, v), anchor: "center")
  }
  mapaxes(P)
})
