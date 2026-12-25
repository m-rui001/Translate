// 图 11.28 卡扣式铁氧体磁环（实物示意）与 1 匝/2 匝阻抗-频率曲线
#import "./_kit.typ": *
#fig(640, 356, 12.0, u => {
  let bc = rgb("#1f4e9c")
  // ---------- 左侧卡扣磁环示意 ----------
  // 电缆
  ln(u, (8, 168), (230, 56), stroke: 3.0pt + rgb("#bdbdbd"))
  ln(u, (198, 68), (252, 36), stroke: 3.0pt + rgb("#9a9a9a"))
  // 磁环主体（白色多边形盒子）
  pl(u, ((66, 112), (106, 92), (186, 124), (192, 178), (146, 214), (70, 182)), close: true, fill: rgb("#f2f2f2"), stroke: 1.0pt + ink)
  pl(u, ((66, 112), (70, 182), (146, 214), (150, 190), (90, 168), (84, 126)), fill: rgb("#e4e4e4"), stroke: 0.8pt + ink, close: true)
  pl(u, ((66, 112), (106, 92), (186, 124), (146, 190), (70, 182), (146, 214)), stroke: 0.7pt + ink)
  // 内部穿线孔
  rect(u, 100, 122, 148, 168, fill: rgb("#3a3a3a"), stroke: 0.6pt + ink)
  // 卡扣细节
  ln(u, (72, 132), (142, 162), stroke: 0.8pt + ink)
  ln(u, (78, 160), (140, 188), stroke: 0.8pt + ink)
  // 顶部标签
  pl(u, ((112, 106), (146, 116), (152, 132), (118, 122)), close: true, fill: rgb("#555555"), stroke: 0.4pt + ink)
  // 标注
  txt(u, 58, 66, "74271733", size: 8pt, weight: "bold", anchor: "left")
  txt(u, 20, 228, "$phi$ 4.5 - 8.0", size: 7pt, anchor: "left")
  txt(u, 12, 256, "WE-STAR-FIX 卡扣铁氧体", size: 7pt, weight: "bold", anchor: "left")
  txt(u, 12, 272, "灵活的电缆固定", size: 7pt, weight: "bold", anchor: "left")

  // ---------- 右侧曲线图 ----------
  let x0 = 372.0
  let y0 = 296.0
  let x1 = 628.0
  let y1 = 52.0
  let lx(f) = x0 + calc.log(f) / 3.0 * (x1 - x0)
  let ly(z) = y0 - calc.log(z) / 3.0 * (y0 - y1)
  // 网格
  for d in range(0, 4) {
    for m in (1, 2, 3, 4, 5, 6, 7, 8, 9) {
      let f = calc.pow(10, d) * m
      let x = lx(f)
      ln(u, (x, y1), (x, y0), stroke: 0.25pt + rgb("#bdbdbd"))
    }
  }
  for d in range(0, 4) {
    for m in (2, 3, 4, 5, 6, 7, 8, 9) {
      let z = calc.pow(10, d) * m
      let y = ly(z)
      ln(u, (x0, y), (x1, y), stroke: 0.25pt + rgb("#bdbdbd"))
    }
  }
  rect(u, x0, y1, x1, y0, stroke: 0.7pt + ink)
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000")) {
    let x = lx(calc.pow(10, i))
    txt(u, x, y0 + 12, lab, size: 6pt)
  }
  for (i, lab) in ((0, "1"), (1, "10"), (2, "100"), (3, "1000")) {
    let y = ly(calc.pow(10, i))
    txt(u, x0 - 6, y, lab, size: 6pt, anchor: "right")
  }
  txt(u, 500, y0 + 26, "频率 [MHz]", size: 7pt)
  txt(u, 348, 174, "阻抗[$Omega$]", size: 7pt, angle: 90deg)
  // 1 turn（黑实线）
  curve(u, ((x0, ly(17)), (lx(2), ly(30)), (lx(5), ly(60)), (lx(10), ly(110)), (lx(20), ly(170)), (lx(50), ly(250)), (lx(100), ly(300)), (lx(200), ly(330)), (lx(300), ly(335)), (lx(500), ly(310)), (lx(1000), ly(250))), stroke: 1.4pt + ink)
  // 2 turns（红虚线）
  curve(u, ((x0, ly(45)), (lx(2), ly(90)), (lx(5), ly(220)), (lx(10), ly(420)), (lx(20), ly(640)), (lx(50), ly(900)), (lx(100), ly(1050)), (lx(200), ly(900)), (lx(500), ly(520)), (lx(1000), ly(280))), stroke: 1.3pt + red, dash: (5pt, 3pt))
  // 图例
  ln(u, (430, 222), (462, 222), stroke: 1.3pt + ink)
  txt(u, 468, 222, "1回合", size: 6.5pt, anchor: "left")
  ln(u, (536, 222), (568, 222), stroke: 1.3pt + red, dash: (5pt, 3pt))
  txt(u, 574, 222, "2圈", size: 6.5pt, anchor: "left")
})
