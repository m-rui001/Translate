// 图 9.8  RHIC 复合体（左，航拍示意）与 EIC 升级后布局（右，环形示意图）
#import "@preview/cetz:0.5.3": canvas, draw
#set page(width: 15cm, height: 7.19cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 6.5pt)
#let W = 1358
#let H = 651
#let u = 15 / W
#let P(x, y) = (x * u, -y * u)
// 椭圆采样（CeTZ 0.5.3 无 draw.ellipse）：用闭合折线近似
#let ell(c, rx, ry, stroke: 1pt, fill: none, n: 96) = {
  let pts = ()
  for i in range(n) {
    let t = i / n * 2 * calc.pi
    pts.push((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)))
  }
  draw.line(..pts, close: true, stroke: stroke, fill: fill)
}
#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // ================= 左：RHIC 复合体航拍图（矢量示意） =================
  draw.rect(P(0, 112), P(792, 651), fill: rgb("#39533f"), stroke: none)
  // 林间空地与道路浅色带
  draw.line(P(0, 500), P(240, 470), P(420, 540), P(600, 520), P(792, 560), P(792, 651), P(0, 651), close: true, fill: rgb("#8a8f72"), stroke: none)
  draw.line(P(360, 150), P(720, 190), P(700, 360), P(430, 330), close: true, fill: rgb("#5d7357"), stroke: none)
  // RHIC 环（黄、蓝两条重叠的椭圆轨迹）
  ell(P(420, 210), 352 * u, 68 * u, stroke: (paint: rgb("#f0c419"), thickness: 1.8pt))
  ell(P(424, 224), 350 * u, 64 * u, stroke: (paint: rgb("#2f7fd6"), thickness: 1.5pt))
  // 环上实验区小标记
  for x in (130, 300, 470, 640) {
    draw.rect(P(x - 8, 168 + (x - 130) * 0.04), P(x + 8, 178 + (x - 130) * 0.04), fill: white, stroke: (paint: rgb("#777"), thickness: 0.4pt))
  }
  // AGS 环（绿色）、Booster（蓝色小环）、LINAC（红箭头）
  ell(P(292, 440), 104 * u, 34 * u, stroke: (paint: rgb("#28b34a"), thickness: 1.6pt))
  ell(P(258, 408), 60 * u, 18 * u, stroke: (paint: rgb("#2b8bd0"), thickness: 1.4pt))
  draw.line(P(58, 380), P(98, 372), P(100, 380), P(60, 388), close: true, fill: rgb("#d9413a"), stroke: none)
  // TANDEMS 束线（橙黄折线）
  draw.line(P(270, 438), P(330, 560), P(560, 590), P(760, 600), stroke: (paint: rgb("#e2a52a"), thickness: 1.4pt))
  // 实验大厅建筑（浅灰块）
  draw.rect(P(470, 330), P(560, 450), fill: rgb("#d8d8d0"), stroke: (paint: rgb("#888"), thickness: 0.4pt))
  draw.rect(P(560, 450), P(740, 520), fill: rgb("#cfcfc6"), stroke: (paint: rgb("#888"), thickness: 0.4pt))
  // 文字标签
  draw.content(P(436, 240), anchor: "center", text(8pt, weight: "bold", fill: white)[RHIC])
  draw.content(P(58, 290), anchor: "center", text(7pt, weight: "bold", fill: white)[SPHENIX])
  draw.content(P(404, 336), anchor: "center", text(7pt, weight: "bold", fill: white)[STAR])
  draw.content(P(52, 352), anchor: "center", text(6.5pt, fill: white)[直线加速器])
  draw.content(P(156, 374), anchor: "center", text(6.5pt, fill: white)[EBIS])
  draw.content(P(214, 358), anchor: "center", text(6.5pt, fill: white)[NSRL])
  draw.content(P(140, 418), anchor: "center", text(6.5pt, weight: "bold", fill: white)[增强器])
  draw.content(P(292, 440), anchor: "center", text(6.5pt, weight: "bold", fill: white)[AGS])
  draw.content(P(700, 616), anchor: "center", text(6.5pt, fill: white)[TANDEMS])

  // ================= 右：EIC 示意图 =================
  let cx = 1090
  let cy = 285
  // 外层红环（电子注入/储存环外轮廓）
  ell(P(cx, cy), 218 * u, 205 * u, stroke: (paint: rgb("#c0392b"), thickness: 2.2pt))
  // 黄色离子对撞环
  ell(P(cx, cy), 196 * u, 184 * u, stroke: (paint: rgb("#e8b30e"), thickness: 2pt))
  // 蓝色电子储存环
  ell(P(cx, cy), 174 * u, 162 * u, stroke: (paint: rgb("#3aa0d8"), thickness: 2.4pt))
  // 顶部电子注入线（细蓝线进入环）
  draw.line(P(cx - 70, cy - 190), P(cx - 30, cy - 150), stroke: (paint: rgb("#3aa0d8"), thickness: 1.2pt))
  draw.content(P(cx - 78, cy - 196), anchor: "north", text(6pt, fill: rgb("#3a86c8"))[电子\
    注入\
    线])
  // 左上电子储存环标注
  draw.content(P(cx - 176, cy - 120), anchor: "center", text(6pt, fill: rgb("#3a86c8"))[电子\
    储存\
    ring])
  // 右上可能的一圈注入器与冷却器
  ell(P(cx + 148, cy - 128), 16 * u, 10 * u, stroke: (paint: rgb("#7d6bb0"), thickness: 2pt))
  draw.content(P(cx + 80, cy - 138), anchor: "center", text(6pt, fill: rgb("#3a86c8"))[电子\
    冷却器])
  draw.content(P(cx + 100, cy - 105), anchor: "center", text(6pt, fill: rgb("#3a86c8"))[可能\
    在-能量\
    离子注入器])
  draw.line(P(cx + 160, cy - 120), P(cx + 190, cy - 96), stroke: (paint: rgb("#c0392b"), thickness: 1.4pt))
  draw.line(P(cx + 190, cy - 96), P(cx + 206, cy - 80), stroke: (paint: rgb("#c0392b"), thickness: 1.4pt))
  draw.content(P(cx + 216, cy - 122), anchor: "west", text(6pt, fill: rgb("#c0392b"))[注入器\
    直线加速器])
  draw.content(P(cx + 216, cy - 84), anchor: "west", text(6pt, fill: rgb("#c0392b"))[polarised\
    电子\
    源])
  // 两个探测器位置（橙色方块）
  draw.rect(P(cx - 204, cy + 20), P(cx - 166, cy + 44), fill: rgb("#e07b39"), stroke: none)
  draw.rect(P(cx - 18, cy + 156), P(cx + 18, cy + 180), fill: rgb("#e07b39"), stroke: none)
  draw.content(P(cx - 170, cy - 10), anchor: "east", text(6pt, fill: rgb("#e07b39"))[可能\
    探测器\
    location])
  draw.content(P(cx - 2, cy + 212), anchor: "north", text(6pt, fill: rgb("#e07b39"))[可能\
    探测器\
    location])
  // 环中心 EIC 与右中离子对撞环标注
  draw.content(P(cx, cy - 10), anchor: "center", text(8pt, weight: "bold")[EIC])
  draw.content(P(cx + 162, cy + 2), anchor: "west", text(6pt, fill: rgb("#d0a000"))[离子\
    对撞机\
    ring])
  draw.content(P(cx + 190, cy + 112), anchor: "west", text(6pt, fill: rgb("#e8b30e"))[离子])
  draw.content(P(cx + 174, cy - 20), anchor: "west", text(6pt, fill: rgb("#3a86c8"))[电子])
  draw.line(P(cx + 130, cy + 30), P(cx + 50, cy + 90), stroke: (paint: rgb("#3a86c8"), thickness: 1.2pt), mark: (end: "stealth", close: true, fill: rgb("#3a86c8"), scale: 0.5))
  // 左下方：电子注入（RCS）
  draw.content(P(cx - 244, cy + 160), anchor: "east", text(6pt, fill: rgb("#c0392b"))[电子\
    注入\
    (rapid cycling\
    同步)])
  // 底部：(极化)离子源与 AGS 绿色环
  draw.content(P(cx - 240, cy + 300), anchor: "west", text(6.5pt, fill: rgb("#3a9a50"))[(polarised)\
    离子源])
  draw.line(P(cx - 210, cy + 318), P(cx - 190, cy + 340), P(cx - 160, cy + 352), stroke: (paint: rgb("#2e9a4a"), thickness: 1.6pt))
  draw.circle(P(cx - 148, cy + 360), radius: 14 * u, stroke: (paint: rgb("#2e9a4a"), thickness: 1.8pt), fill: none)
  draw.circle(P(cx - 92, cy + 366), radius: 58 * u, stroke: (paint: rgb("#2e9a4a"), thickness: 2.4pt), fill: none)
  // 绿色束线注入底部黄色/红色环
  draw.line(P(cx - 80, cy + 308), P(cx - 10, cy + 250), P(cx + 36, cy + 190), P(cx + 30, cy + 100), P(cx + 20, cy + 78),
    stroke: (paint: rgb("#3a9a50"), thickness: 1.8pt))
  draw.content(P(cx - 76, cy + 430), anchor: "center", text(6pt, fill: rgb("#2e9a4a"))[alternating\
    梯度\
    同步])
})
