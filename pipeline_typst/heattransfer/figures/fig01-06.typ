// =====================================================================
// 图 1.6 —— 各种材料热导率的大致范围（对数坐标）
// 原图：figures/fig01-06.png（2276×1039 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 17
#let Hpx = 1039
#let u = W / 2276
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: 17.13cm, height: 7.78cm, margin: (left: 0.01cm, top: 0.01cm, right: 0pt, bottom: 0pt))
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

// 对数轴坐标换算：热导率 k (W/m·K) → 像素 x
#let X0 = 95
#let X1 = 2170
#let lmin = calc.log(0.0003)
#let lmax = calc.log(10000)
#let kx(k) = X0 + (calc.log(k) - lmin) / (lmax - lmin) * (X1 - X0)

// 材料范围条：y 为条中心，标签在下方旋转 90°
#let bar(k1, k2, y, name, name-dx: 0) = {
  draw.line(P(kx(k1), y), P(kx(k2), y), stroke: (paint: black, thickness: 1.8pt))
  draw.line(P(kx(k1), y - 12), P(kx(k1), y + 12), stroke: 1.6pt)
  draw.line(P(kx(k2), y - 12), P(kx(k2), y + 12), stroke: 1.6pt)
  draw.content(P((kx(k1) + kx(k2)) / 2 + name-dx, y + 22),
    rotate(90deg, reflow: true, text(size: fs(20))[#name]), anchor: "north")
}

#context canvas({
  draw.rect(P(0, 0), P(2276, 1039), fill: white, stroke: none)

  // 顶部大类箭头线
  draw.line(P(70, 125), P(600, 125), stroke: 1.6pt)
  draw.line(P(70, 125), P(88, 117), stroke: 1.6pt)
  draw.line(P(70, 125), P(88, 133), stroke: 1.6pt)
  draw.content(P(330, 88), text(size: fs(20))[合成保温材料], anchor: "center")
  draw.line(P(610, 125), P(2200, 125), stroke: 1.6pt)
  draw.line(P(610, 125), P(600, 117), stroke: 1.6pt)
  draw.line(P(610, 125), P(600, 133), stroke: 1.6pt)
  draw.line(P(2200, 125), P(2182, 117), stroke: 1.6pt)
  draw.line(P(2200, 125), P(2182, 133), stroke: 1.6pt)
  draw.line(P(1420, 110), P(1420, 145), stroke: 1.6pt)
  draw.content(P(1400, 88), text(size: fs(20))[天然材料], anchor: "center")
  draw.content(P(2230, 88), text(size: fs(20))[合成], anchor: "west")
  draw.content(P(2230, 118), text(size: fs(20))[导热体], anchor: "west")

  // 坐标轴
  draw.line(P(X0, 700), P(X1, 700), stroke: 2.2pt)
  draw.line(P(X0, 700), P(X0, 670), stroke: 1.6pt)
  // 主刻度与次刻度
  let decades = (-3, -2, -1, 0, 1, 2, 3, 4)
  for d in decades {
    let k = calc.pow(10, d)
    let x = kx(k)
    draw.line(P(x, 700), P(x, 665), stroke: 1.8pt)
    let label = if d == -3 { "0.0003" } else if d == 4 { "10,000" } else { str(k) }
    draw.content(P(x, 740), text(size: fs(20))[#label], anchor: "center")
    for m in range(2, 10) {
      let xm = kx(m * k)
      if xm < X1 {
        draw.line(P(xm, 700), P(xm, 690), stroke: 1.2pt)
      }
    }
  }

  // ---- 材料范围条（自上而下）----
  // 合成绝热材料组
  bar(0.0004, 0.0025, 240, "复合真空绝热材料", name-dx: 0)
  bar(0.0010, 0.013, 240, "真空粉末与纤维", name-dx: 0)
  bar(0.003, 0.012, 355, "300 K")
  bar(0.013, 0.022, 355, "高温")
  bar(0.013, 0.16, 390, "非真空绝热材料")
  bar(0.02, 2.0, 310, "非金属气体")
  bar(0.03, 0.4, 430, "其他非金属固体", name-dx: 30)
  bar(0.09, 0.7, 470, "非金属液体")

  // 单点/窄范围材料
  let marker(k, y, name, dx: 0) = {
    draw.line(P(kx(k), y - 14), P(kx(k), y + 14), stroke: 1.6pt)
    draw.content(P(kx(k) + dx, y + 22), rotate(90deg, reflow: true, text(size: fs(20))[#name]), anchor: "north")
  }
  marker(0.017, 300, "二氧化硅气凝胶")
  marker(0.026, 300, "轻木")
  marker(0.036, 300, "R-12,F-12")
  marker(0.17, 420, "窗玻璃", dx: 0)
  marker(0.60, 400, "水")
  marker(2.2, 430, "冰")
  marker(0.31, 420, "石材", dx: 0)
  marker(7.0, 370, "蓝宝石", dx: 0)
  marker(85, 420, "钠", dx: 0)

  // 液态金属、固态金属
  bar(7, 90, 500, "液态金属")
  bar(10, 420, 530, "固态金属")
  marker(8.0, 540, "汞")
  marker(15, 600, "不锈钢与镍合金", dx: -25)
  marker(48, 600, "铁")
  marker(110, 600, "铜")
  marker(220, 600, "银")
  marker(400, 560, "铜-银", dx: -10)
  marker(420, 500, "金刚石 II b")
  marker(700, 600, "热管（见正文）", dx: 0)
  // 硅（极右边界）
  marker(3000, 600, "铜")
})
