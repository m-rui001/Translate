// =====================================================================
// 图 2.3 —— 液体与气体热导率随温度的变化（半对数坐标）
// 原图：figures/fig02-03.png（1789×2129 px）
// 说明：各工质曲线按原图量级与走势示意重绘。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let Hpx = 2129
#let u = W / 1789
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 坐标换算：T ∈ [-100,550] → x ∈ [250,1420]；k ∈ [0.015,0.7] 对数 → y ∈ [1750,160]
#let xT(T) = 250 + (T + 100) / 650 * 1170
#let lk0 = calc.log(0.015)
#let lk1 = calc.log(0.7)
#let yk(k) = 1750 - (calc.log(k) - lk0) / (lk1 - lk0) * 1590

#let curve(pts, w: 2pt) = {
  let pp = ()
  for p in pts { pp.push(P(xT(p.at(0)), yk(p.at(1)))) }
  draw.line(..pp, curve: "catmull-rom", stroke: w)
}
#let lbl(x, y, s, dx: 0) = {
  draw.content(P(xT(x) + dx, yk(y)), text(size: fs(20))[#s], anchor: "center")
}

#context canvas({
  draw.rect(P(0, 0), P(1789, 2129), fill: white, stroke: none)

  // 坐标轴与边框
  draw.line(P(250, 1750), P(250, 160), stroke: 2pt)
  draw.line(P(250, 1750), P(1420, 1750), stroke: 2pt)
  draw.line(P(1420, 160), P(1420, 1750), stroke: 1.4pt)
  draw.line(P(250, 160), P(1420, 160), stroke: 1.4pt)

  // 纵轴对数刻度
  for k in (0.015, 0.02, 0.05, 0.1, 0.2, 0.5, 0.7) {
    draw.line(P(235, yk(k)), P(265, yk(k)), stroke: 1.2pt)
    draw.content(P(220, yk(k)), text(size: fs(20))[#k], anchor: "east")
  }
  // 横轴刻度 -100..500
  for Ti in range(7) {
    let T = -100 + Ti * 100
    draw.line(P(xT(T), 1735), P(xT(T), 1765), stroke: 1.2pt)
    draw.content(P(xT(T), 1795), text(size: fs(20))[#T], anchor: "center")
  }
  // 轴标题
  draw.content(P(95, 900), rotate(-90deg, reflow: true, text(size: fs(23))[Thermal conductivity, k(W/m·K)]), anchor: "center")
  draw.content(P(835, 1900), text(size: fs(22))[Temperature, T(°C)], anchor: "center")

  // ---------- 上部（液体）----------
  // 饱和氨 Saturated ammonia
  curve(((-75, 0.52), (-20, 0.50), (20, 0.50)))
  // 200 atm 水
  curve(((-50, 0.55), (0, 0.62), (100, 0.68), (200, 0.69), (300, 0.68)))
  // 饱和水
  curve(((-40, 0.56), (0, 0.64), (100, 0.67), (200, 0.66), (300, 0.62), (360, 0.58)))
  // 乙二醇
  curve(((-50, 0.25), (0, 0.25), (60, 0.255)))
  // 氢气、氦气
  curve(((-100, 0.13), (0, 0.175), (200, 0.25), (400, 0.30), (550, 0.34)))
  curve(((-100, 0.115), (0, 0.145), (200, 0.20), (400, 0.25), (550, 0.29)))
  // 饱和 SO2
  curve(((-60, 0.20), (0, 0.16), (100, 0.13)))

  // ---------- 下部（气体）----------
  // 空气与 N2
  curve(((-90, 0.020), (0, 0.027), (100, 0.033), (300, 0.042), (550, 0.052)))
  // 空气
  curve(((-20, 0.025), (100, 0.033), (300, 0.043), (500, 0.052)))
  // 氨蒸气
  curve(((-40, 0.018), (60, 0.023), (150, 0.028)))
  // N2
  curve(((-10, 0.024), (100, 0.031), (300, 0.041), (550, 0.054)))
  // 饱和蒸汽
  curve(((-20, 0.024), (100, 0.032), (300, 0.043), (500, 0.051)))
  // CO2
  curve(((-30, 0.0155), (0, 0.020), (100, 0.029), (300, 0.041), (500, 0.052)))

  // ---------- 标注 ----------
  draw.content(P(xT(-45), yk(0.485)), text(size: fs(20))[饱和氨], anchor: "center")
  draw.content(P(xT(150), yk(0.62)), text(size: fs(20))[饱和水], anchor: "center")
  draw.line(P(xT(240), yk(0.60)), P(xT(290), yk(0.66)), stroke: 1.2pt)
  draw.content(P(xT(360), yk(0.62)), text(size: fs(20))[200 atm 的水], anchor: "west")
  draw.line(P(xT(350), yk(0.61)), P(xT(330), yk(0.68)), stroke: 1.2pt)
  draw.content(P(xT(30), yk(0.27)), text(size: fs(20))[乙二醇], anchor: "center")
  draw.line(P(xT(20), yk(0.26)), P(xT(50), yk(0.255)), stroke: 1.2pt)
  draw.content(P(xT(400), yk(0.29)), text(size: fs(20))[氢], anchor: "center")
  draw.content(P(xT(420), yk(0.20)), text(size: fs(20))[氦], anchor: "center")
  draw.content(P(xT(150), yk(0.125)), text(size: fs(20))[饱和 SO2], anchor: "center")
  draw.line(P(xT(80), yk(0.13)), P(xT(110), yk(0.145)), stroke: 1.2pt)
  draw.content(P(xT(260), yk(0.055)), text(size: fs(20))[空气], anchor: "center")
  draw.line(P(xT(230), yk(0.053)), P(xT(270), yk(0.044)), stroke: 1.2pt)
  draw.content(P(xT(70), yk(0.043)), text(size: fs(20))[氨], anchor: "center")
  draw.content(P(xT(70), yk(0.036)), text(size: fs(20))[蒸气], anchor: "center")
  draw.content(P(xT(460), yk(0.043)), text(size: fs(20))[$N_2$], anchor: "center")
  draw.content(P(xT(-20), yk(0.022)), text(size: fs(19))[空气与 $N_2$], anchor: "center")
  draw.content(P(xT(300), yk(0.034)), text(size: fs(19))[饱和蒸汽], anchor: "center")
  draw.line(P(xT(260), yk(0.036)), P(xT(290), yk(0.040)), stroke: 1.2pt)
  draw.content(P(xT(120), yk(0.0175)), text(size: fs(18))[$"CO"_2$], anchor: "center")
})
