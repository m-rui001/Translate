// =====================================================================
// 图 Cameras_and_Film__sportscar-1m-world —— 1 米处蓝色跑车的含噪块状渲染
// 原图：figures/Cameras_and_Film__sportscar-1m-world.jpg（1700×797 px）
// 语义：灰阶渐变棚拍背景（顶部深灰带、中部浅灰、底部地面）；一辆
//   低矮流线型蓝色跑车（左后/右前侧面视角），车身由蓝/青/黑/白色
//   小方块拼成（低采样渲染的马赛克噪点），双轮为黑圈+白辐块；车底
//   有灰色投影，右侧地面一条细黑线。以下为简化像素块示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 1700
#let H = 797
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#101418")
#let blue1 = rgb("#2f78d8")
#let blue2 = rgb("#58a8e8")
#let blue3 = rgb("#1f4fa8")
#let cyan = rgb("#8fd4f0")
#let pal = (blue1, blue2, blue3, cyan, blue1, blue2)

#let rnd(i) = {
  let v = calc.sin(i * 12.9898 + 4.1414) * 43758.5453
  v - calc.floor(v)
}
#let poly(pts, fill: none, s: none) = draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: s)

// 车身轮廓（简化流线型跑车侧面）
#let body = ((85, 430), (120, 360), (220, 335), (420, 320), (520, 285), (640, 215), (840, 150), (1040, 155), (1180, 205), (1320, 250), (1500, 275), (1590, 295), (1610, 330), (1590, 410), (1520, 460), (1420, 475), (1300, 470), (1180, 520), (700, 535), (420, 540), (260, 520), (150, 495), (95, 465))

#context canvas({
  // ---------- 背景：棚拍灰阶渐变 ----------
  draw.rect(P(0, 0), P(W, H), fill: rgb("#c8c8c8"), stroke: none)
  // 顶部深灰带
  draw.rect(P(0, 0), P(W, 92), fill: rgb("#6a6a6a"), stroke: none)
  for i in range(30) {
    let f = i / 30
    draw.rect(P(0, 92 + f * 300), P(W, 92 + (f + 0.04) * 300), fill: rgb(int(106 + (232 - 106) * calc.min(1, f + 0.1)), int(106 + (232 - 106) * calc.min(1, f + 0.1)), int(106 + (232 - 106) * calc.min(1, f + 0.1))), stroke: none)
  }
  // 地面
  draw.rect(P(0, 600), P(W, H), fill: rgb("#efefef"), stroke: none)
  draw.rect(P(0, 600), P(W, 630), fill: rgb("#dedede"), stroke: none)

  // ---------- 地面阴影 ----------
  draw.circle(P(850, 575), radius: (540 * u, 38 * u), fill: rgb("#c2c2c2"), stroke: none)
  draw.circle(P(830, 580), radius: (430 * u, 26 * u), fill: rgb("#a8a8a8"), stroke: none)

  // ---------- 车身蓝色底 + 随机块状马赛克 ----------
  poly(body, fill: rgb("#2a5fb8"))
  // 车窗深色区
  poly(((600, 300), (690, 210), (890, 165), (1000, 215), (880, 285)), fill: rgb("#1c3a66"))
  poly(((690, 215), (840, 180), (930, 205), (850, 265)), fill: rgb("#3a6a9a"))
  // 车身马赛克方块（按行带填充，位置/颜色确定性伪随机）
  for i in range(900) {
    let x = 90 + rnd(i * 4 + 1) * 1510
    let y = 150 + rnd(i * 4 + 2) * 375
    // 粗略判定是否在车身范围内：按高度确定左右范围
    let ok = if y < 220 { x > 620 and x < 1080 } else if y < 340 { x > 220 and x < 1560 } else { x > 100 and x < 1600 }
    if ok {
      let sz = 16 + rnd(i * 4 + 3) * 26
      let idx = int(calc.floor(rnd(i * 4 + 4) * 6))
      let c = pal.at(calc.rem(idx, 6))
      draw.rect(P(x, y), P(x + sz, y + sz * 0.7), fill: c, stroke: none)
    }
  }
  // 车顶/高光带青色块
  for i in range(160) {
    let x = 640 + rnd(i * 3 + 7) * 460
    let y = 160 + rnd(i * 3 + 8) * 100
    if y > 220 - (x - 640) * 0.22 {
      draw.rect(P(x, y), P(x + 22, y + 12), fill: cyan, stroke: none)
    }
  }
  // 深色底边与保险杠暗块
  poly(((90, 440), (260, 505), (700, 520), (1420, 475), (1600, 410), (1590, 455), (1500, 480), (1300, 490), (1180, 530), (700, 545), (420, 548), (220, 525), (120, 485)), fill: rgb("#14305e"))
  for i in range(180) {
    let x = 120 + rnd(i * 5 + 2) * 1450
    let y = 440 + rnd(i * 5 + 3) * 90
    draw.rect(P(x, y), P(x + 20, y + 11), fill: if rnd(i) > 0.5 { ink } else { blue3 }, stroke: none)
  }

  // ---------- 车轮（黑块圈 + 白/银辐块） ----------
  for (cx, cy, r) in ((345, 478, 108), (1140, 468, 112)) {
    draw.circle(P(cx, cy), radius: r * u, fill: rgb("#1a1a1a"), stroke: none)
    draw.circle(P(cx, cy), radius: r * 0.82 * u, fill: rgb("#3a3a3a"), stroke: none)
    // 白色轮辐块（十字 + 对角）
    for k in range(8) {
      let a = k * 45deg
      let x1 = cx + r * 0.14 * calc.cos(a)
      let y1 = cy + r * 0.14 * calc.sin(a)
      let x2 = cx + r * 0.76 * calc.cos(a)
      let y2 = cy + r * 0.76 * calc.sin(a)
      draw.line(P(x1, y1), P(x2, y2), stroke: (paint: rgb("#d8d8d8"), thickness: 11pt))
      if calc.rem(k, 2) == 0 {
        draw.line(P(x1 + 8, y1 + 6), P(x2 + 8, y2 + 6), stroke: (paint: rgb("#f4f4f4"), thickness: 6pt))
      }
    }
    draw.circle(P(cx, cy), radius: r * 0.20 * u, fill: rgb("#b8b8b8"), stroke: none)
    draw.circle(P(cx, cy), radius: r * 0.08 * u, fill: rgb("#303030"), stroke: none)
  }

  // ---------- 右下细黑线 ----------
  draw.line(P(1515, 512), P(1650, 505), stroke: (paint: ink, thickness: 1.4pt))
})
