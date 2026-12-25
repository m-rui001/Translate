// =====================================================================
// 图 36.19 —— 温室气体排放与 GDP 情景（1990–2050，1990=100）
// 原图：fig_36_36_19.png（880×614 px）
// 蓝线：GDP；橙线：Net emissions（净排放）；堆叠面积：Power、Industry、
// Transport、Tertiary、Residential、Non-CO2 Agriculture、Non-CO2 other；
// 零线下方：Carbon Removal Technologies（红斜线）与 Land use and forests（绿斜线）；
// 虚线标注 2030 年减排 -55%。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let W0 = 880
#let H0 = 614
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

// 颜色
#let c-gdp = rgb("#2E75B6")
#let c-net = rgb("#C55A11")
#let c-power = rgb("#4472C4")
#let c-ind = rgb("#C0392B")
#let c-trans = rgb("#8E8A2E")
#let c-tert = rgb("#9E7BB5")
#let c-res = rgb("#F4B8A8")
#let c-agri = rgb("#70AD47")
#let c-nonco2 = rgb("#C5E0B4")

// 绘图区：x=58..862，y=18（240）..430（-20）
#let xl = 58
#let xr = 800
#let ytop = 18
#let ybot = 430
#let yy(v) = ybot - (v + 20) * (ybot - ytop) / 260
#let xof(yr) = xl + (yr - 1990) * (xr - xl) / (2050 - 1990)
#let xy = yy(0)

// 年份节点（1990,1995,2000,2005,2010,2015,2018,2020,2021,2025,2030,2035,2040,2045,2050）
#let yrs = (1990, 1995, 2000, 2005, 2010, 2015, 2018, 2020, 2022, 2025, 2030, 2035, 2040, 2045, 2050)
#let gdp = (100, 102, 114, 130, 140, 146, 152, 160, 151, 170, 178, 190, 200, 215, 228)
#let net = (100, 93, 93, 91, 86, 79, 77, 70, 66, 55, 45, 35, 25, 12, 2)
// 堆叠排放（2005 起；1990-2005 无分项，从 2005 开始画）
#let eyrs = (2005, 2010, 2015, 2020, 2022, 2025, 2030, 2035, 2040, 2045, 2050)
#let layers = (
  // Power
  (25, 22, 19, 16, 14, 11, 7, 4, 2, 0.5, 0),
  // Industry
  (46, 39, 35, 31, 30, 26, 18, 11, 6, 3, 1),
  // Transport
  (66, 62, 56, 48, 54, 38, 27, 17, 10, 5, 2),
  // Tertiary
  (73, 70, 63, 56, 49, 44, 32, 21, 13, 7, 3),
  // Residential
  (80, 77, 71, 64, 59, 52, 39, 27, 18, 10, 5),
  // Non-CO2 Agriculture
  (88, 84, 79, 70, 67, 58, 45, 33, 22, 14, 8),
  // Non-CO2 other
  (91, 87, 82, 73, 70, 61, 48, 36, 25, 17, 11),
)
#let lcols = (c-power, c-ind, c-trans, c-tert, c-res, c-agri, c-nonco2)

// 简化的斜线填充多边形（水平带）
#let hatch-band(pts, col) = {
  // 粗略在包围盒内画斜线并裁剪到多边形边界（这里带较窄，采用 x 采样分段）
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: col, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 网格与 y 轴刻度 -20..240
  for k in range(14) {
    let v = -20 + k * 20
    draw.line(P(xl, yy(v)), P(xr, yy(v)), stroke: (paint: rgb("#E0E0E0"), thickness: 0.5pt))
    txt(xl - 8, yy(v), str(v), size: 8.5pt, anchor: "east")
  }
  draw.line(P(xl, ytop), P(xl, ybot), stroke: (paint: luma(70), thickness: 0.8pt))
  draw.line(P(xl, ybot), P(xr, ybot), stroke: (paint: luma(70), thickness: 0.8pt))

  // y 轴标题
  draw.content(P(12, 225), rotate(-90deg, reflow: true, text(size: 9pt)[GDP与净排放（1990年=100）]), anchor: "center")

  // 零线
  draw.line(P(xl, xy), P(xr, xy), stroke: (paint: luma(120), thickness: 0.7pt))

  // 填充分项面积
  let lower = eyrs.map(_ => 0)
  for (li, upper) in layers.enumerate() {
    let pts = ()
    for (i, yr) in eyrs.enumerate() { pts.push(P(xof(yr), yy(upper.at(i)))) }
    for (i, yr) in eyrs.enumerate().rev() { pts.push(P(xof(yr), yy(lower.at(i)))) }
    draw.line(..pts, close: true, fill: lcols.at(li), stroke: none)
    lower = upper
  }

  // 零线下方：绿色（土地利用）与红色（碳移除）斜线带（用薄填充带近似）
  let lu = (0, 0, 0, -2, -3, -3, -3, -3, -3, -2, -1)
  let cr = (0, 0, 0, -1, -3, -5, -6, -7, -8, -9, -10)
  let lupts = ()
  for (i, yr) in eyrs.enumerate() { lupts.push(P(xof(yr), yy(lu.at(i)))) }
  for (i, yr) in eyrs.enumerate().rev() { lupts.push(P(xof(yr), yy(0))) }
  draw.line(..lupts, close: true, fill: rgb("#A9D18E"), stroke: none)
  let crpts = ()
  for (i, yr) in eyrs.enumerate() { crpts.push(P(xof(yr), yy(cr.at(i)))) }
  for (i, yr) in eyrs.enumerate().rev() { crpts.push(P(xof(yr), yy(lu.at(i)))) }
  draw.line(..crpts, close: true, fill: rgb("#E8A6A0"), stroke: none)

  // Net emissions 橙红线
  let npts = ()
  for (i, yr) in yrs.enumerate() { npts.push(P(xof(yr), yy(net.at(i)))) }
  draw.line(..npts, stroke: (paint: c-net, thickness: 2.2pt))

  // GDP 蓝线
  let gpts = ()
  for (i, yr) in yrs.enumerate() { gpts.push(P(xof(yr), yy(gdp.at(i)))) }
  draw.line(..gpts, stroke: (paint: c-gdp, thickness: 2.2pt))

  // -55% 虚线（2030 年，y=45）
  draw.line(P(xl, yy(45)), P(xof(2030), yy(45)), stroke: (paint: luma(110), thickness: 0.9pt, dash: "dashed"))
  draw.line(P(xof(2030), yy(45)), P(xof(2030), yy(-10)), stroke: (paint: luma(110), thickness: 0.9pt, dash: "dashed"))
  txt(xof(2030) + 18, yy(52), "-55%", size: 9.5pt, anchor: "west")

  // x 轴年份
  for k in range(13) {
    let yr = 1990 + k * 5
    txt(xof(yr), 452, str(yr), size: 9pt)
  }

  // 右侧文字标注
  txt(820, 26, "GDP", size: 12pt, weight: "bold")
  txt(874, 170, "温室气体", size: 10pt, anchor: "east")
  txt(874, 195, "排放与", size: 10pt, anchor: "east")
  txt(874, 220, "移除", size: 10pt, anchor: "east")

  // 底部图例（3 行）
  let leg = (
    ("非二氧化碳其他", c-nonco2, 90, 504),
    ("非二氧化碳农业", c-agri, 360, 504),
    ("住宅", c-res, 640, 504),
    ("工业", c-ind, 90, 528),
    ("第三产业", c-tert, 360, 528),
    ("交通", c-trans, 640, 528),
    ("碳移除技术", rgb("#E8A6A0"), 90, 552),
    ("土地利用与森林", rgb("#A9D18E"), 360, 552),
    ("电力", c-power, 640, 552),
    ("净排放", c-net, 90, 576),
    ("GDP", c-gdp, 360, 576),
  )
  for (name, col, lx, ly) in leg {
    if name == "净排放" or name == "GDP" {
      draw.line(P(lx, ly), P(lx + 24, ly), stroke: (paint: col, thickness: 2.2pt))
    } else {
      draw.rect(P(lx, ly - 6), P(lx + 22, ly + 6), fill: col, stroke: none)
    }
    txt(lx + 27, ly, name, size: 8pt, anchor: "west")
  }
})
