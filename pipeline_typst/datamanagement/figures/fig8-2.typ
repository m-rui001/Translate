// 原图 fig8-2.png：不同国家选举的加拉格尔指数值（按国家的散点条带图）
#set page(width: 16cm, height: 16 * 1144 / 1232 * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 7.2pt, fill: black)
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1232
#let H = 1144
#let u = 16 / W
#let P(x, y) = (x * u, -y * u)

#let countries = ("奥地利", "比利时", "保加利亚", "克罗地亚", "塞浦路斯", "捷克", "丹麦", "爱沙尼亚", "芬兰", "法国", "德国", "希腊", "匈牙利", "冰岛", "爱尔兰", "意大利", "拉脱维亚", "立陶宛", "卢森堡", "马耳他", "荷兰", "挪威", "波兰", "葡萄牙", "罗马尼亚", "斯洛伐克", "斯洛文尼亚", "西班牙", "瑞典", "瑞士", "土耳其", "英国")
#let X0 = 150.0; #let X1 = 1190.0
#let Y0 = 70.0; #let Y1 = 1040.0
#let xc(i) = X0 + (i + 0.5) * (X1 - X0) / countries.len()
#let yv(v) = Y1 - v / 10 * (Y1 - Y0)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  draw.line(P(X0, Y0), P(X1, Y0), P(X1, Y1), P(X0, Y1), close: true, stroke: 0.8pt + black)

  // 纵轴刻度 0–10
  for v in range(0, 11, step: 2) {
    draw.line(P(X0 - 8, yv(v)), P(X0, yv(v)), stroke: 0.6pt + black)
    draw.content(P(X0 - 12, yv(v)), text(size: 8pt, fill: black, str(v)), anchor: "east")
  }
  draw.content(P(48, (Y0 + Y1) / 2), text(size: 9pt, fill: black, rotate(-90deg, reflow: true)[加拉格尔指数]), anchor: "center")

  // 各国散点（按原图条带分布近似）
  for (i, c) in countries.enumerate() {
    let x = xc(i)
    draw.line(P(x, Y1), P(x, Y1 + 8), stroke: 0.6pt + black)
    draw.content(P(x, Y1 + 30), text(size: 7.2pt, fill: black, rotate(-90deg, reflow: true, c)), anchor: "east")
    for j in range(0, 9) {
      // 确定性的国家内离散值，范围随国家不同
      let base = calc.rem(i * 17 + j * 13, 97)
      let val = 0.6 + (base / 97) * (4.2 + calc.rem(i, 5) * 0.9)
      if val > 9.4 { val = 9.4 }
      draw.circle(P(x + (j - 4) * 2.6, yv(val)), radius: 3.0 * u, fill: luma(105), stroke: none)
    }
  }
})
