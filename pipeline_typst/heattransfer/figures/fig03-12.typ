// =====================================================================
// 图 3.12 —— 大型电站锅炉（蒸发受热面）剖视图
// 原图：figures/fig03-12.png（1847×2006 px）
// 说明：照片/剖视图用灰阶矢量示意近似，保留比例尺“~2 m”。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let Hpx = 2006
#let u = W / 1847
#let P(x, y) = (x * u * 1cm, -y * u * 1cm)
#set page(width: W * 1cm, height: Hpx * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), lang: "en")
#let fs(n) = n * u * 1cm

#context canvas({
  draw.rect(P(0, 0), P(1847, 2006), fill: white, stroke: none)
  // 外框与背景
  draw.rect(P(120, 60), P(1700, 1780), fill: rgb("#ededed"), stroke: 1.6pt)
  draw.rect(P(160, 100), P(1660, 1740), fill: rgb("#d9d9d9"), stroke: none)

  // ---------- 外壳与炉膛 ----------
  draw.line(..(P(180, 170), P(1640, 120), P(1680, 200), P(1620, 900), P(1640, 1340), P(520, 1450), P(200, 1300)), close: true, fill: rgb("#c2c2c2"), stroke: 2.4pt)
  // 上部顶棚管束
  for i in range(48) {
    draw.line(P(200 + i * 30, 150), P(220 + i * 30, 230), stroke: (paint: rgb("#666"), thickness: 2pt))
  }
  // 左右水冷壁（竖直管线）
  for i in range(16) {
    let y = 230 + i * 62
    draw.line(P(230, y), P(260, y + 24), stroke: (paint: rgb("#777"), thickness: 3pt))
    draw.line(P(1580, y), P(1610, y + 24), stroke: (paint: rgb("#777"), thickness: 3pt))
  }

  // 中部受热面管屏（斜向细线，形成密集排布）
  for i in range(28) {
    let x = 360 + i * 40
    draw.line(..(P(x, 240), P(x - 100, 780), P(x - 50, 1210)), curve: "catmull-rom", stroke: 1.6pt)
  }
  // 蛇形管束
  for k in range(5) {
    let y = 300 + k * 110
    for j in range(10) {
      let x = 520 + j * 95
      draw.line(P(x, y), P(x, y + 75), stroke: 1.4pt)
      draw.line(P(x, y + 75), P(x + 95, y + 75), stroke: 1.4pt)
    }
  }

  // 上部汽包（左上大圆筒）
  draw.circle(P(300, 170), radius: 80 * u * 1cm, fill: rgb("#a8a8a8"), stroke: 2pt)
  draw.circle(P(300, 170), radius: 50 * u * 1cm, fill: rgb("#6f6f6f"), stroke: 1.6pt)

  // 底部料斗（锥形）
  draw.line(..(P(300, 1300), P(560, 1430), P(900, 1450), P(1200, 1400), P(1450, 1360), P(1500, 1500), P(1380, 1700), P(1000, 1740), P(620, 1700), P(420, 1560)), close: true, fill: rgb("#b8b8b8"), stroke: 2.2pt)
  // 料斗斜线
  for i in range(18) {
    let x = 500 + i * 55
    draw.line(P(x, 1630), P(x + 30, 1700), stroke: 1pt)
  }

  // 右侧燃烧器组（多个小管口/喷嘴）
  for i in range(3) {
    for j in range(4) {
      let x = 1470 + i * 75
      let y = 1150 + j * 85
      draw.circle(P(x, y), radius: 26 * u * 1cm, fill: rgb("#8c8c8c"), stroke: 1.8pt)
      draw.circle(P(x, y), radius: 12 * u * 1cm, fill: rgb("#3d3d3d"), stroke: none)
    }
  }
  // 右侧平台/支架
  draw.rect(P(1360, 900), P(1700, 1120), fill: rgb("#d4d4d4"), stroke: 1.4pt)
  for i in range(6) {
    draw.line(P(1400 + i * 50, 900), P(1400 + i * 50, 1120), stroke: 1pt)
  }

  // 底部平台与支柱
  for i in range(7) {
    let x = 240 + i * 230
    draw.line(P(x, 1720), P(x, 1800), stroke: (paint: rgb("#666"), thickness: 6pt))
  }
  draw.line(P(160, 1800), P(1660, 1800), stroke: (paint: rgb("#666"), thickness: 6pt))

  // ---------- 比例尺 ~2 m ----------
  draw.line(P(1750, 1450), P(1750, 1730), stroke: 1.8pt)
  draw.line(P(1750, 1450), P(1740, 1470), stroke: 1.8pt)
  draw.line(P(1750, 1450), P(1760, 1470), stroke: 1.8pt)
  draw.line(P(1750, 1730), P(1740, 1710), stroke: 1.8pt)
  draw.line(P(1750, 1730), P(1760, 1710), stroke: 1.8pt)
  draw.content(P(1770, 1590), rotate(-90deg, reflow: true, text(size: fs(24))[~2 m]), anchor: "center")
})
