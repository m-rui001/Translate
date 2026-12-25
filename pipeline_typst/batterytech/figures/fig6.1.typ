// =====================================================================
// 图 6.1 —— 用于电池技术比较的最有价值的特性/KPI（CeTZ 手工重绘）
// 原图：figures/fig6.1.png（1382×975 px）
// 行为 10 项性能指标，列为 6 种电池技术；单元格给出取值范围，
// 底色灰度表示相对优劣（深灰 > 中灰 > 白）。
// 坐标直接沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 975
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 三级灰度：深灰、中灰、白
#let c-dark = rgb("#bdbdbd")
#let c-mid = rgb("#d3d3d3")
#let c-white = white
#let fill-of(s) = if s == "D" { c-dark } else if s == "M" { c-mid } else { c-white }

// 表格几何（原图像素）：6 列（每列 187 px），10 行（每行 92 px）
#let xs = (255, 442, 630, 817, 1004, 1191, 1378)
#let y0 = 55
#let rh = 92

// 列标题
#let techs = ([铅酸], [锂离子], [NiCd], [NiMH], [NaS], [VRFB])

// 10 行指标：标签、6 个数值、6 个灰度等级
#let rows = (
  ([比能量 [Wh/kg]], ("25 – 50", "80 – 250", "30 – 80", "40 – 110", "150 – 240", "10 – 130"), ("W", "D", "M", "M", "D", "W")),
  ([比功率 [W/kg]], ("150 – 400", "200 – 2000", "80 – 300", "200 – 300", "90 – 230", "50 – 150"), ("M", "D", "M", "M", "M", "W")),
  ([能量密度 [kWh/m³]], ("25 – 90", "95 – 500", "15 – 150", "40 – 300", "150 – 350", "10 – 33"), ("M", "D", "M", "M", "D", "W")),
  ([功率密度 [kW/m³]], ("10 – 400", "50 – 800", "40 – 140", "10 – 600", "1.2 – 50", "2.5 – 33"), ("M", "D", "M", "M", "W", "W")),
  ([能量成本 [€/kWh]], ("40 – 170", "500 – 2100", "680 – 1300", "170 – 640", "250 – 420", "130 – 850"), ("D", "W", "M", "D", "M", "M")),
  ([功率成本 [€/kW]], ("250 – 500", "1000 – 3400", "420 – 1300", "200 – 470", "850 – 2500", "500 – 1300"), ("D", "W", "M", "D", "M", "M")),
  ([寿命 [年]], ("2 – 15", "5 – 15", "10 – 20", "2 – 15", "10 – 15", "5 – 15"), ("W", "M", "D", "W", "D", "M")),
  ([循环寿命 [次]], ("250 – 2000", "100 – 10000", "1000 – 5000", "300 – 1800", "2500 – 40000", "10000 – 16000"), ("W", "M", "W", "W", "D", "D")),
  ([单体电压 [V]], ("2 – 2.1", "2.5 – 5", "1.2 – 1.3", "1.2 – 1.35", "1.8 – 2.71", "1.2 – 1.4"), ("M", "D", "W", "W", "M", "W")),
  ([效率 [%]], ("63 – 90", "75 – 97", "60 – 90", "50 – 80", "75 – 90", "75 – 90"), ("W", "D", "W", "W", "M", "M")),
)

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 表头
  draw.content(P(22, 22), text(size: 8.6pt, weight: "bold")[特性], anchor: "west")
  for c in range(6) {
    let cx = (xs.at(c) + xs.at(c + 1)) / 2
    draw.content(P(cx, 22), text(size: 8.6pt, weight: "bold", techs.at(c)), anchor: "center")
  }

  // 表格主体
  for r in range(10) {
    let (label, vals, shades) = rows.at(r)
    let ry = y0 + rh * r
    draw.content(P(16, ry + rh / 2), text(size: 8.2pt, label), anchor: "west")
    for c in range(6) {
      let cx0 = xs.at(c)
      let cx1 = xs.at(c + 1)
      let shade = shades.at(c)
      if shade != "W" {
        draw.rect(P(cx0, ry), P(cx1, ry + rh), fill: fill-of(shade), stroke: none)
      }
      draw.content(P((cx0 + cx1) / 2, ry + rh / 2), text(size: 8.2pt, vals.at(c)), anchor: "center")
    }
  }
})
