// =====================================================================
// 图 10.14 —— 电子（低 LET）与 α 粒子（高 LET）在 DNA 分子中产生的
// 电离事件（灰色圆点）比较。左侧为细胞/细胞核与黄色低 LET 径迹，
// 右侧为 DNA 双螺旋与低 LET 稀疏、高 LET 密集电离点。图内保留
// 原图底部 Fig. 10.15 说明文字（原图如此）。
// 原图：fig_10.14.png（1241×568 px）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1241
#let H = 568
#let wcm = 16
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 6.5pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 6.5pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)
#let purple = rgb("#6a3d8c")
#let lpurple = rgb("#d8c8e8")
#let cyan = rgb("#9ad4ec")
#let yellow = rgb("#f0e060")

// 闭合多边形扫描填充
#let fillpoly(pts, color) = {
  let ymin = 9999.0
  let ymax = -9999.0
  for p in pts {
    ymin = calc.min(ymin, p.at(1))
    ymax = calc.max(ymax, p.at(1))
  }
  let y = ymin
  while y <= ymax {
    let xs = ()
    let n = pts.len()
    for i in range(n) {
      let a = pts.at(i)
      let b = pts.at(calc.rem(i + 1, n))
      let y1 = a.at(1)
      let y2 = b.at(1)
      if (y1 <= y and y < y2) or (y2 <= y and y < y1) {
        xs.push(a.at(0) + (y - y1) / (y2 - y1) * (b.at(0) - a.at(0)))
      }
    }
    xs = xs.sorted()
    let k = 0
    while k + 1 < xs.len() {
      draw.line(P(xs.at(k), y), P(xs.at(k + 1), y), stroke: (paint: color, thickness: 2.4 * 1pt))
      k += 2
    }
    y += 3
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 顶部文字 =================
  T(15, 8, [断裂（SSBs）及双链断裂（DSBs），DNA], size: 9.1pt, anchor: "west")
  T(15, 28, [DSBs 是最严重的 DNA 损伤。未修复的 DNA], size: 9.1pt, anchor: "west")

  // ================= 左：细胞与核 =================
  // 不规则细胞外形（用大圆+小圆近似）
  draw.circle(P(250, 330), radius: 205 * u, fill: lpurple, stroke: none)
  draw.circle(P(180, 260), radius: 90 * u, fill: lpurple, stroke: none)
  draw.circle(P(330, 240), radius: 100 * u, fill: lpurple, stroke: none)
  draw.circle(P(210, 440), radius: 110 * u, fill: lpurple, stroke: none)
  // 核膜（紫色断续弧段）
  draw.circle(P(290, 345), radius: 150 * u, fill: rgb("#c8b4e0"), stroke: none)
  for i in range(0, 16) {
    let a0 = (i * 22.5) * 1deg
    let a1 = (i * 22.5 + 18) * 1deg
    draw.line(P(290 + 150 * calc.cos(a0), 345 + 150 * calc.sin(a0)), P(290 + 150 * calc.cos(a1), 345 + 150 * calc.sin(a1)), stroke: (paint: rgb("#5a2d8a"), thickness: 8pt))
  }
  // 染色质缠绕（许多细曲线）
  for k in range(14) {
    let rr = 40 + k * 7
    let prev = P(290 + rr * calc.cos(k * 0.5), 345 + rr * 0.65 * calc.sin(k * 0.5))
    for j in range(1, 21) {
      let a = (k * 0.5 + j * 0.7) * 1rad
      let cur = P(290 + rr * calc.cos(a), 345 + rr * 0.65 * calc.sin(a))
      draw.line(prev, cur, stroke: (paint: rgb("#8a6aac"), thickness: 1.2pt))
      prev = cur
    }
  }
  // 核仁
  draw.circle(P(255, 355), radius: 58 * u, fill: rgb("#8a6aac"), stroke: none)
  // 黄色电子径迹（虚线）
  let pts = ((10, 320), (120, 310), (300, 300), (520, 290), (640, 295))
  for i in range(pts.len() - 1) {
    let a = pts.at(i)
    let b = pts.at(i + 1)
    // 分段虚线
    for j in range(0, 12) {
      let t1 = j / 12
      let t2 = (j + 0.5) / 12
      draw.line(P(a.at(0) + (b.at(0) - a.at(0)) * t1, a.at(1) + (b.at(1) - a.at(1)) * t1), P(a.at(0) + (b.at(0) - a.at(0)) * t2, a.at(1) + (b.at(1) - a.at(1)) * t2), stroke: (paint: yellow, thickness: 4pt))
    }
  }
  // 黄色分支
  for line in (((300, 300), (340, 215), (390, 250)), ((390, 250), (420, 330), (455, 360)), ((340, 215), (345, 190))) {
    for i in range(line.len() - 1) {
      let a = line.at(i)
      let b = line.at(i + 1)
      for j in range(0, 8) {
        let t1 = j / 8
        let t2 = (j + 0.5) / 8
        draw.line(P(a.at(0) + (b.at(0) - a.at(0)) * t1, a.at(1) + (b.at(1) - a.at(1)) * t1), P(a.at(0) + (b.at(0) - a.at(0)) * t2, a.at(1) + (b.at(1) - a.at(1)) * t2), stroke: (paint: yellow, thickness: 3.4pt))
      }
    }
  }
  // 指向核内的小箭头/电离点（淡黄）
  for (dx, dy) in ((455, 355), (400, 255), (340, 215), (300, 300)) {
    draw.circle(P(dx, dy), radius: 4 * u, fill: yellow, stroke: none)
  }

  // ================= 右：DNA 双螺旋 =================
  // 两条粗紫带
  let helixA = ()
  let helixB = ()
  for i in range(0, 121) {
    let t = i / 120
    let x = 860 + t * 360
    let ph = t * 6.2 * calc.pi
    let y1 = 80 + t * 430 + 55 * calc.sin(ph)
    let y2 = 80 + t * 430 - 55 * calc.sin(ph)
    helixA.push((x, y1))
    helixB.push((x, y2))
  }
  // 蓝/青色填充碱基对横档（连接两条带）
  for i in range(0, 60) {
    let j = i * 2
    let x = helixA.at(j).at(0)
    let y1 = helixA.at(j).at(1)
    let y2 = helixB.at(j).at(1)
    let c = if calc.rem(i, 2) == 0 { cyan } else { lpurple }
    draw.line(P(x, y1), P(x, y2), stroke: (paint: c, thickness: 12pt))
  }
  // 紫色主链
  for i in range(helixA.len() - 1) {
    draw.line(P(helixA.at(i).at(0), helixA.at(i).at(1)), P(helixA.at(i + 1).at(0), helixA.at(i + 1).at(1)), stroke: (paint: purple, thickness: 7pt))
    draw.line(P(helixB.at(i).at(0), helixB.at(i).at(1)), P(helixB.at(i + 1).at(0), helixB.at(i + 1).at(1)), stroke: (paint: purple, thickness: 7pt))
  }

  // 低 LET 电子径迹（黑色折线，稀疏灰点）
  let epts = ((745, 85), (800, 130), (850, 100), (890, 140), (880, 190), (840, 130), (895, 155), (940, 200), (900, 230), (960, 180), (910, 250), (1110, 130))
  for i in range(epts.len() - 1) {
    let a = epts.at(i)
    let b = epts.at(i + 1)
    draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: black, thickness: 2.4pt))
  }
  let egray = ((745, 85), (800, 130), (850, 100), (880, 150), (870, 195), (900, 210), (1000, 175), (1110, 130), (770, 75), (835, 60))
  for p in egray {
    draw.circle(P(p.at(0), p.at(1)), radius: 7 * u, fill: rgb("#666666"), stroke: none)
  }
  // 电子标签
  T(640, 90, [电子], size: 7.8pt, anchor: "west")
  T(640, 112, [（低 LET）], size: 7.8pt, anchor: "west")

  // 高 LET α 粒子径迹（黑色斜线，密集灰点）
  let apts = ((780, 465), (860, 420), (1000, 400), (1120, 390), (1240, 385))
  draw.line(P(780, 465), P(1240, 385), stroke: (paint: black, thickness: 2.4pt))
  // 类梳状分支（电离事件点阵）
  for i in range(0, 26) {
    let t = i / 25
    let x = 780 + t * 460
    let y = 465 - t * 80
    let side = if calc.rem(i, 2) == 0 { 1 } else { -1 }
    draw.line(P(x, y), P(x + 8, y - side * 14), stroke: (paint: black, thickness: 1.8pt))
    draw.circle(P(x + 8, y - side * 14), radius: 6 * u, fill: rgb("#666666"), stroke: none)
  }
  // 额外落到 DNA 上的密集灰点
  for i in range(0, 12) {
    let x = 800 + i * 14
    let y = 440 + 12 * calc.sin(i * 0.8)
    draw.circle(P(x, y), radius: 6 * u, fill: rgb("#666666"), stroke: none)
  }
  // α 标签
  T(700, 445, [α 粒子], size: 7.8pt, anchor: "west")
  T(700, 467, [（高 LET）], size: 7.8pt, anchor: "west")
  // 图例
  draw.circle(P(670, 520), radius: 7 * u, fill: rgb("#666666"), stroke: none)
  T(690, 520, [电离事件], size: 7.8pt, anchor: "west")

  // 底部说明
  T(870, 555, [图 10.15  DNA 分子中电离（灰点）的比较], size: 7.8pt, anchor: "center")
})
