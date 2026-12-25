// 图 K.2 ITU 划分的 ISM 频段分布图（ITU 区域边界，示意地图）
// CeTZ 手绘：经纬网格、±20° 灰色低纬带、ITU Region 1/2/3 粗边界与标签、简化陆地轮廓。
#import "./_kit.typ": *

#fig(689, 422, 15.5, u => {
  let x0 = 58.0
  let x1 = 660.0
  let y0 = 38.0
  let y1 = 391.0
  let xOf(lon) = x0 + (lon + 190.0) / 380.0 * (x1 - x0)
  let yOf(lat) = 255.0 - lat * 2.4
  let gc = rgb("#8a8a8a")
  let land = rgb("#b9b9b9")
  // 背景低纬带（20°S–20°N）
  rect(u, x0, yOf(20), x1, yOf(-20), fill: rgb("#e6e6e6"), stroke: none)
  // 经纬网格（经度每 20°，纬度每 15°）
  for lon in range(-190, 191, step: 20) {
    let x = xOf(lon)
    if x >= x0 - 0.1 and x <= x1 + 0.1 {
      ln(u, (x, y0), (x, y1), stroke: 0.5pt + gc)
    }
  }
  for lat in range(-60, 76, step: 15) {
    let y = yOf(lat)
    if y >= y0 and y <= y1 {
      ln(u, (x0, y), (x1, y), stroke: 0.5pt + gc)
    }
  }
  // 北回归线与南回归线（虚线）
  ln(u, (x0, yOf(23.5)), (x1, yOf(23.5)), stroke: (paint: gray, thickness: 0.6pt, dash: (5pt, 4pt)))
  ln(u, (x0, yOf(-23.5)), (x1, yOf(-23.5)), stroke: (paint: gray, thickness: 0.6pt, dash: (5pt, 4pt)))

  // ---------- 简化陆地轮廓（仅作世界地图示意） ----------
  let poly = (pts) => draw.line(..pts.map(p => P(u, xOf(p.at(0)), yOf(p.at(1)))), close: true, stroke: 0.6pt + gray, fill: land)
  // 北美
  poly(((-165, 65), (-150, 70), (-125, 70), (-95, 72), (-80, 62), (-60, 52), (-70, 42), (-82, 28), (-97, 18), (-105, 22), (-120, 32), (-130, 50), (-150, 60)))
  // 南美
  poly(((-80, 10), (-62, 8), (-50, -2), (-38, -10), (-45, -25), (-58, -38), (-70, -50), (-73, -35), (-78, -15), (-80, 0)))
  // 欧洲
  poly(((-10, 38), (0, 50), (10, 55), (25, 70), (40, 68), (38, 55), (28, 45), (18, 38), (5, 36)))
  // 非洲
  poly(((-17, 30), (5, 36), (32, 32), (44, 12), (50, -12), (40, -30), (20, -35), (10, -20), (-5, 5), (-15, 15)))
  // 亚洲
  poly(((40, 68), (80, 75), (140, 72), (160, 62), (145, 45), (125, 35), (120, 20), (100, 5), (80, 10), (60, 22), (45, 35), (35, 50)))
  // 澳大利亚
  poly(((115, -20), (140, -18), (153, -27), (148, -38), (125, -35), (114, -28)))
  // 格陵兰
  poly(((-50, 72), (-25, 78), (-20, 70), (-35, 62)))
  // 南极（底边带）
  draw.line(P(u, x0, yOf(-58)), P(u, x1, yOf(-58)), stroke: 0.5pt + gray)

  // ---------- ITU 区域粗边界 ----------
  let bw = 2.2pt + black
  // 左缘上下缺口与 Region 2/3 边界
  draw.line(P(u, x0, y0), P(u, x0, yOf(72)), P(u, xOf(-175), yOf(55)), P(u, x0, yOf(32)), P(u, x0, yOf(5)), stroke: bw)
  draw.line(P(u, x0, yOf(5)), P(u, xOf(-140), yOf(5)), P(u, xOf(-140), y1), stroke: bw)
  // Region 2 / Region 1 分界（A/B 与 C/B 分界）
  draw.line(P(u, xOf(-30), y0), P(u, xOf(-30), yOf(65)), P(u, xOf(-50), yOf(48)), P(u, xOf(-50), yOf(8)), P(u, xOf(-20), yOf(-8)), P(u, xOf(-20), y1), stroke: bw)
  // Region 1 / Region 3 分界（欧洲/亚洲及太平洋界）
  let wavy = ((20, 30), (35, 39), (50, 36), (65, 42), (80, 40), (95, 45), (110, 42), (125, 47), (140, 44), (155, 50), (170, 46), (190, 40))
  draw.line(..wavy.map(p => P(u, xOf(p.at(0)), yOf(p.at(1)))), stroke: bw)
  // 右侧 Region 1 下界斜线
  draw.line(P(u, x1, yOf(22)), P(u, xOf(140), yOf(-55)), stroke: bw)
  // 顶部/底部 A B C 字母
  txt(u, xOf(-24), y0 + 12, [B], size: 12pt, weight: "bold")
  txt(u, xOf(24), y0 + 12, [A], size: 12pt, weight: "bold")
  txt(u, xOf(-158), y0 + 12, [C], size: 12pt, weight: "bold")
  txt(u, xOf(-18), y1 - 12, [B], size: 12pt, weight: "bold")
  txt(u, xOf(70), y1 - 12, [A], size: 12pt, weight: "bold")
  txt(u, xOf(-150), y1 - 12, [C], size: 12pt, weight: "bold")

  // ---------- REGION 标签框 ----------
  let rbox(x, y, s) = {
    let w = 104.0
    let h = 42.0
    rect(u, x - w / 2, y - h / 2, x + w / 2, y + h / 2, fill: white, stroke: 2pt + black)
    txt(u, x, y, s, size: 13pt)
  }
  rbox(125, 198, [区域2])
  rbox(418, 178, [区域1])
  rbox(130, 357, [区域3])
  rbox(545, 357, [区域3])

  // ---------- 经纬度标注 ----------
  let lons = ((-170, "170"), (-160, "160"), (-140, "140"), (-120, "120"), (-100, "100"), (-80, "80"), (-60, "60"), (-40, "40"), (-20, "20"), (0, "0"), (20, "20"), (40, "40"), (60, "60"), (80, "80"), (100, "100"), (120, "120"), (140, "140"), (160, "160"), (180, "180"), (-180, "170"))
  for (lo, s) in lons {
    let x = if lo == -180 { x1 - 22 } else if lo == -170 { x0 } else { xOf(lo) }
    txt(u, x, y0 - 12, s, size: 8pt)
    txt(u, x, y1 + 12, s, size: 8pt)
  }
  txt(u, x0 - 12, y0 + 2, [170], size: 8pt, angle: 90deg)
  txt(u, x1 + 12, y0 + 2, [170], size: 8pt, angle: 90deg)
  txt(u, x0 - 12, y1, [170], size: 8pt, angle: 90deg)
  txt(u, x1 + 12, y1, [170], size: 8pt, angle: 90deg)
  for (la, s) in ((75, "75°"), (60, "60°"), (40, "40°"), (30, "30°"), (20, "20°"), (0, "0°"), (-20, "20°"), (-40, "40°"), (-60, "60°")) {
    txt(u, x0 - 8, yOf(la), s, size: 8pt, anchor: "right")
    txt(u, x1 + 8, yOf(la), s, size: 8pt, anchor: "left")
  }
  // 地图外框
  draw.rect(P(u, x0, y0), P(u, x1, y1), stroke: 1.1pt + black, fill: none)
})
