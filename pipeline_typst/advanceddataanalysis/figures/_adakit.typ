// ===== advanceddataanalysis 图绘制公共工具（CeTZ 0.5.3）=====
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#1a1a1a")
#let gray = rgb("#808080")
#let lgray = rgb("#c8c8c8")
#let red = rgb("#d62728")
#let blue = rgb("#1f4fd8")

// 折线：pts 为 [(x,y), ...]
#let poly(pts, stroke: 1pt, fill: none) = {
  draw.line(..pts, stroke: stroke, fill: fill, close: fill != none)
}
// 圆点（空心或实心）
#let pt(p, r: 1.6pt, fill: white, stroke: 0.8pt + ink) = {
  draw.circle(p, radius: r, fill: fill, stroke: stroke)
}
// 文字
#let txt(p, s, size: 8pt, fill: ink, anchor: "center", deg: 0deg) = {
  draw.content(p, text(size: size, fill: fill, rotate(deg, reflow: true, s)), anchor: anchor)
}
// 矩形框
#let abox(p1, p2, stroke: 1pt + ink, fill: none) = {
  draw.rect(p1, p2, stroke: stroke, fill: fill)
}
// 箭头
#let arrow(a, b, stroke: 1pt + ink, mark: "stealth") = {
  draw.line(a, b, stroke: stroke, mark: (end: mark, scale: 0.5, fill: ink))
}
// 虚线
#let dashline(a, b, stroke: 0.8pt + gray, dash: "dashed") = {
  draw.line(a, b, stroke: (paint: stroke.paint, thickness: stroke.thickness, dash: dash))
}

// 坐标轴刻度：ticks 为 [(像素坐标, 标签内容), ...]
#let xaxis(P, y, ticks, size: 6.5pt, len: 7) = {
  for (px, lab) in ticks {
    draw.line(P(px, y), P(px, y + len), stroke: 0.9pt + ink)
    draw.content(P(px, y + len + 6), text(size: size, fill: ink, lab), anchor: "north")
  }
}
#let yaxis(P, x, ticks, size: 6.5pt, len: 7) = {
  for (py, lab) in ticks {
    draw.line(P(x, py), P(x - len, py), stroke: 0.9pt + ink)
    draw.content(P(x - len - 4, py), text(size: size, fill: ink, lab), anchor: "east")
  }
}
// 数据直线（像素坐标）
#let seg(x1, y1, x2, y2, stroke: 1pt + ink) = {
  draw.line((x1, -y1), (x2, -y2), stroke: stroke)
}

// rpart 回归树节点：标签居中于 (cx,cy)，下方横线在 cy+12 从 x1 到 x2
#let rnode(P, cx, cy, x1, x2, label, size: 7pt) = {
  draw.content(P(cx, cy), text(size: size, fill: ink, label), anchor: "center")
  draw.line(P(cx, cy + 4), P(cx, cy + 12), stroke: 0.8pt + ink)
  draw.line(P(x1, cy + 12), P(x2, cy + 12), stroke: 0.8pt + ink)
}
// 竖向连接线
#let vconn(P, x, y1, y2) = draw.line(P(x, y1), P(x, y2), stroke: 0.8pt + ink)
// 叶节点数值
#let leaf(P, x, y, label, size: 7pt) = draw.content(P(x, y), text(size: size, fill: ink, label), anchor: "center")

// 确定性伪随机
#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
// 加州（经度, 纬度）点云生成：沿西北—东南走向的带状分布，返回 (lon, lat, 灰度)
#let ca-cloud(n: 1150) = {
  let path = ((-124.6,41.8),(-124.0,41.2),(-123.5,40.6),(-123.0,39.8),(-122.5,39.2),(-122.0,38.7),(-121.5,38.4),(-121.0,37.9),(-120.3,36.8),(-119.5,36.2),(-118.8,35.0),(-118.3,34.5),(-117.5,34.3),(-116.8,34.2),(-116.0,33.9),(-115.2,33.5),(-114.6,33.2))
  let pts2 = ()
  for i in range(0, n) {
    let u = rnd(i + 1)
    let v = rnd(i + 5001)
    let w = rnd(i + 9001)
    // 三种成分：主对角带 + 两处密集集群
    let lon = 0.0
    let lat = 0.0
    if v < 0.68 {
      let t = u * (path.len() - 1)
      let k = calc.min(path.len() - 2, calc.floor(t))
      let f = t - k
      let a = path.at(k)
      let b = path.at(k + 1)
      lon = a.at(0) + (b.at(0) - a.at(0)) * f + (w - 0.5) * 0.75
      lat = a.at(1) + (b.at(1) - a.at(1)) * f + (rnd(i + 3001) - 0.5) * 1.05
    } else if v < 0.86 {
      lon = -122.6 + (u - 0.5) * 1.7
      lat = 38.45 + (w - 0.5) * 1.5 + (rnd(i + 7001) - 0.5) * 0.6
    } else {
      lon = -117.9 + (u - 0.5) * 2.4
      lat = 34.25 - 0.35 * (lon + 117.9) + (w - 0.5) * 1.15
    }
    let g = 70 + rnd(i + 11001) * 140
    pts2.push((lon, lat, g))
  }
  pts2
}
// 画散点云
#let draw-cloud(P, X, Y, cloud, r: 1.9pt) = {
  for (lon, lat, g) in cloud {
    draw.circle(P(X(lon), Y(lat)), radius: r, fill: luma(g), stroke: none)
  }
}
// 地图坐标轴与框（经度 -124..-114，纬度 34..42）
#let mapaxes(P) = {
  draw.rect(P(107, 9), P(799, 630), stroke: 0.9pt + ink)
  xaxis(P, 630, ((155, [-124]), (283, [-122]), (410, [-120]), (538, [-118]), (666, [-116]), (794, [-114])))
  yaxis(P, 107, ((29, [42]), (151, [40]), (273, [38]), (395, [36]), (517, [34])))
  draw.content(P(453, 700), text(size: 9pt)[Longitude], anchor: "center")
  draw.content(P(38, 320), text(size: 9pt, rotate(-90deg, reflow: true)[Latitude]), anchor: "center")
}

// ===== 因果图/图模型节点与箭头 =====
#let dbox(p, w, h, body, size: 9pt) = {
  draw.rect((p.at(0) - w, p.at(1) + h), (p.at(0) + w, p.at(1) - h), fill: white, stroke: 0.8pt + ink)
  draw.content(p, text(size: size, fill: ink, body), anchor: "center")
}
#let dcirc(p, r, body, size: 9pt) = {
  draw.circle(p, radius: r, fill: white, stroke: 0.8pt + ink)
  draw.content(p, text(size: size, fill: ink, body), anchor: "center")
}
#let darr(p1, p2) = draw.line(p1, p2, stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
#let dcurve(p1, p2, bend: 0.2) = {
  let (x1, y1) = (p1.at(0), p1.at(1))
  let (x2, y2) = (p2.at(0), p2.at(1))
  let mx = (x1 + x2) / 2
  let my = (y1 + y2) / 2
  let dx = x2 - x1
  let dy = y2 - y1
  let cx = mx - dy * bend
  let cy = my + dx * bend
  let pts2 = ()
  for i in range(0, 31) {
    let t = i / 30
    let a = (1 - t) * (1 - t)
    let b = 2 * (1 - t) * t
    let c = t * t
    pts2.push((a * x1 + b * cx + c * x2, a * y1 + b * cy + c * y2))
  }
  draw.line(..pts2, stroke: 0.8pt + ink, mark: (end: "stealth", scale: 0.42, fill: ink))
}
