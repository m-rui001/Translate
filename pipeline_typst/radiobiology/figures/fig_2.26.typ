// =====================================================================
// 图 2.26 —— 吸烟超额相对危险（ERR）与实体癌发病率随到达年龄的变化
// 中文重绘：双面板线图；精细调整字号与边距，避免标签与曲线重叠。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1248
#let H = 613
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let ink = rgb("#1d1d1d")
#let gray = rgb("#7a7a7a")
#let gridc = rgb("#e3e3e3")

#let linept(a, b, col: ink, th: 2.2pt, dash: none) = {
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: col, thickness: th, dash: dash))
}
#let curve(pts, col: ink, th: 2.4pt, dash: none) = {
  for i in range(pts.len() - 1) { linept(pts.at(i), pts.at(i + 1), col: col, th: th, dash: dash) }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 面板 a：吸烟超额相对危险 =================
  let ax0 = 150
  let ax1 = 625
  let ay0 = 520
  let ay1 = 92
  let ymax = 1.15
  let xa(age) = ax0 + (age - 30) / 60 * (ax1 - ax0)
  let ya(v) = ay0 - v / ymax * (ay0 - ay1)

  T(88, 58, [a], size: 13pt, weight: "bold")
  T(388, 48, [吸烟超额相对危险（ERR）], size: 16pt, weight: "bold")

  // 网格与刻度
  for v in (0, 0.5, 1.0) {
    let y = ya(v)
    draw.line(P(ax0, y), P(ax1, y), stroke: (paint: gridc, thickness: 0.7pt))
    draw.line(P(ax0, y), P(ax0 - 7, y), stroke: 1.0pt + ink)
    T(ax0 - 13, y, str(v), size: 10.5pt, anchor: "east")
  }
  for age in range(30, 91, step: 10) {
    let x = xa(age)
    draw.line(P(x, ay0), P(x, ay0 + 6), stroke: 1.0pt + ink)
    if age in (30, 50, 70, 90) {
      T(x, ay0 + 24, str(age), size: 10.5pt)
    }
  }
  draw.line(P(ax0, ay0), P(ax0, ay1), stroke: 1.4pt + ink)
  draw.line(P(ax0, ay0), P(ax1, ay0), stroke: 1.4pt + ink)
  T((ax0 + ax1) / 2, ay0 + 56, [到达年龄（岁）], size: 12pt)
  draw.content(P(58, (ay0 + ay1) / 2), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt, fill: ink)[超额相对危险]))

  // 男性曲线（20 支/日，自 20 岁起）
  let male = ()
  for i in range(101) {
    let age = 30 + i / 100 * 60
    let v = 0.05 + 0.95 * calc.pow((age - 30) / 60, 2.1)
    male.push((xa(age), ya(v)))
  }
  curve(male, col: ink, th: 2.8pt)
  // 女性曲线（10 支/日，自 30 岁起）
  let female = ()
  for i in range(101) {
    let age = 30 + i / 100 * 60
    let v = 0.70 * calc.pow((age - 30) / 60, 2.15)
    female.push((xa(age), ya(v)))
  }
  curve(female, col: gray, th: 2.8pt)
  // 直接标注
  T(345, 120, [男性：20 支/日，自 20 岁起], size: 10.5pt, weight: "bold")
  T(315, 282, [女性：10 支/日，自 30 岁起], size: 10.5pt, fill: gray, weight: "bold")

  // ================= 面板 b：实体癌发病率 =================
  let bx0 = 795
  let bx1 = 1215
  let by0 = 520
  let by1 = 92
  let ybmax = 360
  let xb(age) = bx0 + (age - 30) / 60 * (bx1 - bx0)
  let yb(v) = by0 - v / ybmax * (by0 - by1)

  T(675, 58, [b], size: 13pt, weight: "bold")
  T(1005, 48, [实体癌发病率], size: 16pt, weight: "bold")

  for v in (0, 100, 200, 300) {
    let y = yb(v)
    draw.line(P(bx0, y), P(bx1, y), stroke: (paint: gridc, thickness: 0.7pt))
    draw.line(P(bx0, y), P(bx0 - 7, y), stroke: 1.0pt + ink)
    T(bx0 - 13, y, str(v), size: 10.5pt, anchor: "east")
  }
  for age in range(30, 91, step: 10) {
    let x = xb(age)
    draw.line(P(x, by0), P(x, by0 + 6), stroke: 1.0pt + ink)
    if age in (30, 50, 70, 90) {
      T(x, by0 + 24, str(age), size: 10.5pt)
    }
  }
  draw.line(P(bx0, by0), P(bx0, by1), stroke: 1.4pt + ink)
  draw.line(P(bx0, by0), P(bx1, by0), stroke: 1.4pt + ink)
  T((bx0 + bx1) / 2, by0 + 56, [到达年龄（岁）], size: 12pt)
  draw.content(P(708, (by0 + by1) / 2), anchor: "center", rotate(-90deg, reflow: true, text(size: 12pt, fill: ink)[每万人年病例数]))

  // 曲线族：当前吸烟者/既往吸烟者/不吸烟者（粗黑/虚线/细线，灰线为对应性别变异）
  let curves = (
    (col: ink, th: 2.8pt, dash: none, f: t => 345 * calc.pow(t, 2.9)),
    (col: gray, th: 2.4pt, dash: none, f: t => 305 * calc.pow(t, 2.9)),
    (col: ink, th: 2.5pt, dash: "dashed", f: t => 215 * calc.pow(t, 2.4)),
    (col: gray, th: 2.2pt, dash: "dashed", f: t => 205 * calc.pow(t, 2.4)),
    (col: ink, th: 1.9pt, dash: none, f: t => 160 * calc.pow(t, 2.0)),
    (col: gray, th: 1.7pt, dash: none, f: t => 180 * calc.pow(t, 2.1)),
  )
  for c in curves {
    let pts = ()
    for i in range(101) {
      let t = i / 100
      pts.push((xb(30 + t * 60), yb((c.f)(t))))
    }
    curve(pts, col: c.col, th: c.th, dash: c.dash)
  }

  // 图例（左上空白区域）
  let lx = bx0 + 22
  let ly = 122
  linept((lx, ly), (lx + 58, ly), col: ink, th: 2.8pt)
  T(lx + 68, ly, [吸烟者], size: 10.5pt, anchor: "west")
  linept((lx, ly + 34), (lx + 58, ly + 34), col: ink, th: 2.5pt, dash: "dashed")
  T(lx + 68, ly + 34, [既往吸烟者], size: 10.5pt, anchor: "west")
  linept((lx, ly + 68), (lx + 58, ly + 68), col: ink, th: 1.9pt)
  T(lx + 68, ly + 68, [不吸烟者], size: 10.5pt, anchor: "west")
})
