// =====================================================================
// 图 12.1 —— LCI 数据放大方法（倒三角漏斗）及电池示例（CeTZ 手工重绘）
// 原图：figures/fig12.1.png（1382×711 px）
// 左侧两条向下箭头分别表示不确定性由低到高、准确性/数据可得性由高到低；
// 中间倒三角按 Method 0–7 列出数据放大方法；右侧给出对应电池实例。
// 坐标沿用原图像素（左上原点，y 向下），由 P(x, y) 换算。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1382
#let H = 711
#let u = 16.2 / W
#set page(width: 16.2cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.4pt, fill: black, lang: "en")
#let P(x, y) = (x * u, -y * u)

// 向下渐变箭头条及底部三角箭头
#let down-bar(xa, xb, label) = {
  // 由浅灰到深灰的 16 段渐变
  for k in range(16) {
    let t = k / 15
    let yy0 = 52 + t * 536
    let yy1 = 52 + (t + 1 / 15) * 536
    draw.rect(P(xa, yy0), P(xb, yy1), fill: rgb(int(calc.round(198 - 88 * t)), int(calc.round(198 - 88 * t)), int(calc.round(198 - 88 * t))), stroke: none)
  }
  // 底部三角箭头
  let xm = (xa + xb) / 2
  draw.line(P(xa - 9, 588), P(xb + 9, 588), P(xm, 628), close: true, fill: rgb("#777777"), stroke: none)
  // 竖排白色文字
  draw.content(P(xm, 320), text(size: 8.8pt, fill: white, weight: "bold", rotate(-90deg, reflow: true, label)), anchor: "center")
}

// 中间倒三角漏斗：按纵向分段绘制渐变灰
#let funnel() = {
  let ytop = 52
  let ybot = 700
  let n = 28
  for k in range(n) {
    let t0 = k / n
    let t1 = (k + 1) / n
    let ya = ytop + t0 * (ybot - ytop)
    let yb = ytop + t1 * (ybot - ytop)
    let xla = 187 + (462 - 187) * t0
    let xra = 755 + (505 - 755) * t0
    let xlb = 187 + (462 - 187) * t1
    let xrb = 755 + (505 - 755) * t1
    let g = int(calc.round(200 - 58 * t0))
    let c = rgb(g, g, g)
    draw.line(P(xla, ya), P(xra, ya), P(xrb, yb), P(xlb, yb), close: true, fill: c, stroke: none)
  }
}

#context canvas({
  // 白色满幅底板，固定画布包围盒
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------------- 左侧两条箭头 ----------------
  draw.content(P(44, 22), text(size: 9.6pt, weight: "bold")[低], anchor: "center")
  draw.content(P(129, 22), text(size: 9.6pt, weight: "bold")[高], anchor: "center")
  down-bar(28, 62, [不确定性])
  down-bar(111, 145, [准确性、数据/时间可得性、MRL])
  draw.content(P(44, 664), text(size: 9.6pt, weight: "bold")[高], anchor: "center")
  draw.content(P(129, 664), text(size: 9.6pt, weight: "bold")[低], anchor: "center")

  // ---------------- 标题 ----------------
  draw.content(P(471, 20), text(size: 10.4pt, weight: "bold")[LCI 数据放大方法], anchor: "center")
  draw.content(P(1110, 20), text(size: 10.4pt, weight: "bold")[电池示例], anchor: "center")

  // ---------------- 漏斗与分隔虚线 ----------------
  funnel()
  let dashes = (152, 242, 333, 420, 505, 592, 650)
  for y in dashes {
    draw.line(P(176, y), P(1378, y), stroke: (paint: rgb("#9a9a9a"), thickness: 0.8pt, dash: "dashed"))
  }

  // ---------------- 中间：Method 0–7 ----------------
  let mx = 478
  let methods = (
    ([方法 0], [获取工厂数据/LCI 数据库], 70, 93),
    ([方法 1], [过程模拟], 162, 185),
    ([方法 2], [高级过程计算], 252, 275),
    ([方法 3], [基础过程计算], 343, 366),
    ([方法 4], [化学计量], 430, 452),
    ([方法 5], [分子结构建模], 517, 540),
    ([方法 6], [代理数据], 604, 627),
    ([方法 7], [省略], 660, 683),
  )
  for (head, sub, yh, ys) in methods {
    draw.content(P(mx, yh), text(size: 7.0pt, weight: "bold", head), anchor: "center")
    draw.content(P(mx, ys), text(size: 6.9pt, sub), anchor: "center")
  }

  // ---------------- 右侧：电池示例 ----------------
  let ex = (
    (70, [基于两家现有电池工厂的电池组生产]),
    (96, [自上而下清单数据（Sun et al., 2020）]),
    (162, [使用过程模拟软件模拟电池级硫酸钴]),
    (188, [由铜矿生产（Rinne et al., 2021）]),
    (252, [详细自下而上过程模型，计算潜在电芯工厂的]),
    (278, [物质与能量流（Jinasena et al.,]),
    (304, [2021）]),
    (343, [线性物质与能量平衡方程，将固态电池]),
    (369, [实验室生产放大至工业规模]),
    (395, [生产（Troy et al., 2017）]),
    (440, [磷酸铁锂（LiFePO#sub[4]）生产的清单数据]),
    (466, [基于化学计量计算（Majeau-Bettez et al., 2011）]),
    (517, [–]),
    (603, [以冶金级硅代理硅合金负极]),
    (629, [（Philippot et al., 2019）]),
    (650, [钠离子正极材料的简化筛选评估]),
    (673, [因数据可得性有限（Baumann et al.,]),
    (696, [2022）]),
  )
  for (y, line) in ex {
    draw.content(P(760, y), text(size: 6.4pt, line), anchor: "west")
  }
})
