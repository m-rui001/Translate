// ============================================================
// 图 12-7（PNG 名为 ch12_fig08）：电影《Storks》角色头发的亚帧运动
// 原图 ch12_fig08.png（884×343）：顶部残留正文 “correct or not.”（上方
// 另有一行被裁切的文字），下方三幅并排画面——红卷发女孩的三个快速
// 过渡姿态（中幅带运动模糊）；底部深绿色分隔线。
// 角色画面为矢量示意近似（保留三姿态、发型与配色）。
// ============================================================
#set page(width: 884pt, height: 343pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)

// 椭圆
#let oval(cx, cy, rx, ry, fill, stroke: none, w: 0pt, rot: 0deg) = {
  let a = rot.rad()
  let pts = ()
  for i in range(22) {
    let t = i / 22 * 2 * calc.pi
    let x = rx * calc.cos(t)
    let y = ry * calc.sin(t)
    pts += (P(cx + x * calc.cos(a) - y * calc.sin(a), cy + x * calc.sin(a) + y * calc.cos(a)),)
  }
  draw.line(..pts, close: true, fill: fill, stroke: stroke)
}
// 平滑曲线
#let curve(pts, paint, w, close: false, fill: none) = {
  let q = ()
  for p in pts { q += (P(p.at(0), p.at(1)),) }
  draw.catmull(..q, close: close, fill: fill, stroke: (paint: paint, thickness: w, cap: "round"))
}

// 卷发团：以 (cx,cy) 为中心，半径 r，画多圈橙红色卷发（确定性）
#let hair(cx, cy, r, blur: false) = {
  // 外层暗红底
  oval(cx, cy, r * 1.06, r * 0.98, rgb(112, 42, 28))
  // 卷曲发束（多圈弧线）
  for i in range(26) {
    let th = i * 2.399963 + 0.4
    let rr = r * (0.4 + 0.62 * calc.rem(i * 0.37 + 0.1, 1))
    let x = cx + rr * calc.cos(th)
    let y = cy + rr * 0.92 * calc.sin(th)
    let rad = r * (0.22 + 0.14 * calc.abs(calc.sin(i * 1.3)))
    let col = if calc.rem(i, 4) == 0 { rgb(248, 168, 72) } else if calc.rem(i, 4) == 1 { rgb(232, 112, 44) } else if calc.rem(i, 4) == 2 { rgb(196, 72, 34) } else { rgb(250, 196, 104) }
    let pts = ()
    let a0 = i * 1.7
    for k in range(8) {
      let a = a0 + k / 7 * 4.6
      pts += (P(x + rad * calc.cos(a), y + rad * 0.88 * calc.sin(a)),)
    }
    draw.catmull(..pts, stroke: (paint: col, thickness: (if blur { 4.4pt } else { 3.0pt }), cap: "round"))
  }
  // 头顶几缕翘起的卷发
  for i in range(6) {
    let a = -2.2 + i * 0.42
    let x0 = cx + r * 0.75 * calc.cos(a)
    let y0 = cy + r * 0.72 * calc.sin(a)
    let pts = ((x0, y0), (x0 + 12 * calc.cos(a - 0.5), y0 + 12 * calc.sin(a - 0.5)),
      (x0 + 4, y0 + 22 * calc.sin(a)))
    curve(pts, rgb(236, 122, 48), if blur { 4pt } else { 2.8pt })
  }
}

// 一张女孩画面：cx 中心，kind "left"/"mid"/"right"
#let girl(cx, kind) = {
  let blur = kind == "mid"
  let cy = if kind == "mid" { 168 } else { 156 }
  // 背景暗调
  draw.rect(P(cx - 128, 122), P(cx + 130, 284), fill: rgb(22, 23, 28), stroke: none)
  // 背景柔光（暖灰）
  oval(cx - 40, 190, 90, 70, rgb(38, 38, 44))

  // 身体/裙子（暗紫红）
  let body-col = rgb(88, 42, 72)
  let body-hi = rgb(120, 60, 96)
  if kind == "right" {
    // 张开双臂的姿态
    curve(((cx - 30, 206), (cx - 58, 198), (cx - 78, 186)), rgb(236, 196, 162), 11pt)
    curve(((cx + 30, 204), (cx + 62, 194), (cx + 88, 176)), rgb(236, 196, 162), 11pt)
    oval(cx - 84, 183, 12, 9, rgb(242, 206, 172), rot: 25deg)
    oval(cx + 94, 172, 13, 9, rgb(242, 206, 172), rot: -25deg)
  } else if kind == "left" {
    // 左手抬起靠近脸侧
    curve(((cx - 34, 210), (cx - 64, 196), (cx - 72, 176)), rgb(236, 196, 162), 10pt)
    oval(cx - 74, 170, 12, 13, rgb(242, 206, 172), rot: -18deg)
  }
  // 裙身
  curve(((cx - 28, 204), (cx - 38, 240), (cx - 44, 284)), rgb(0, 0, 0, 0), 1pt)
  draw.line(P(cx - 32, 286), P(cx - 22, 208), stroke: 34pt + body-col)
  draw.line(P(cx + 32, 286), P(cx + 22, 208), stroke: 34pt + body-col)
  draw.line(P(cx - 22, 286), P(cx + 22, 286), stroke: 34pt + body-col)
  // 裙面亮部
  draw.line(P(cx - 12, 282), P(cx - 8, 214), stroke: 12pt + body-hi)
  // 紫色围巾/领口
  curve(((cx - 24, 204), (cx - 6, 218), (cx + 8, 228), (cx + 22, 212), (cx + 28, 202)),
    rgb(94, 64, 148), 11pt)

  // 头发（先画，后画脸盖住中心）
  hair(cx - 2, cy - 4, 48, blur: blur)

  // 脸
  let skin = rgb(244, 208, 178)
  let skin-sh = rgb(214, 170, 140)
  oval(cx, cy, 24, 30, skin, stroke: 1.6pt + rgb(150, 104, 86), rot: if kind == "mid" { 6deg } else { 0deg })
  // 脸颊阴影（右侧）
  oval(cx + 12, cy + 4, 11, 22, skin-sh, rot: 6deg)
  // 刘海/额前卷发（压在脸上缘）
  for i in range(5) {
    let t = i / 4
    let x0 = cx - 24 + t * 48
    oval(x0, cy - 26 - 4 * calc.sin(i * 1.9), 9, 7, rgb(236, 114, 42), rot: (-10 + i * 5) * 1deg)
  }
  // 眼睛（大而亮，橄榄绿/褐色）
  let ey = cy - 3
  for ex in (cx - 10, cx + 10) {
    oval(ex, ey, 6.5, 7.5, rgb(250, 246, 238), stroke: 1.4pt + rgb(64, 40, 30))
    oval(ex, ey + 0.5, 4.0, 5.0, rgb(112, 134, 62))
    draw.circle(P(ex, ey + 1), radius: 2.2, fill: rgb(24, 18, 14), stroke: none)
    draw.circle(P(ex - 1.4, ey - 1.6), radius: 1.2, fill: rgb(255, 255, 255), stroke: none)
    // 上眼睫
    curve(((ex - 7, ey - 4), (ex, ey - 9), (ex + 7, ey - 4)), rgb(74, 40, 26), 2.2pt)
  }
  // 眉毛（红棕色）
  curve(((cx - 18, ey - 14), (cx - 10, ey - 17), (cx - 3, ey - 15)), rgb(150, 74, 40), 2.6pt)
  curve(((cx + 3, ey - 15), (cx + 10, ey - 17), (cx + 18, ey - 14)), rgb(150, 74, 40), 2.6pt)
  // 鼻子小点与雀斑
  draw.circle(P(cx, cy + 8), radius: 1.8, fill: rgb(196, 130, 104), stroke: none)
  for f in ((-15, 6), (-12, 9), (-17, 10), (13, 6), (16, 9), (11, 10)) {
    draw.circle(P(cx + f.at(0), cy + f.at(1)), radius: 1.1, fill: rgb(196, 130, 100), stroke: none)
  }
  // 嘴（微笑）
  if kind == "right" {
    oval(cx, cy + 18, 9, 5, rgb(150, 52, 54), stroke: 1.4pt + rgb(100, 34, 38))
    oval(cx, cy + 20, 5, 2.6, rgb(226, 120, 116))
  } else {
    curve(((cx - 8, cy + 17), (cx - 2, cy + 20), (cx + 6, cy + 17)), rgb(120, 44, 42), 2.4pt)
  }
  // 运动模糊帧：叠两层半透明偏移影像
  if blur {
    oval(cx + 22, cy - 18, 42, 40, rgb(232, 126, 54, 60))
    oval(cx - 26, cy + 14, 40, 34, rgb(232, 126, 54, 55))
    curve(((cx + 28, 196), (cx + 70, 178), (cx + 100, 160)), rgb(236, 190, 156, 120), 12pt)
  }
}

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(884, 343), fill: white, stroke: none)

  // ===== 顶部残余正文（上方一行被页面上缘裁切） =====
  draw.content(P(32, 0), anchor: "north-west", box(width: 700pt, height: 6pt, clip: true, align(bottom, text(size: 19pt, fill: rgb(20, 20, 20))[
      properties make it a popular modern choice.
    ])))
  draw.content(P(32, 47), anchor: "west", text(size: 19pt, fill: rgb(20, 20, 20))[correct or not.])

  // ===== 三幅画面：x 54..310、328..595、612..884，y 122..284 =====
  girl(182, "left")
  girl(462, "mid")
  girl(748, "right")

  // ===== 底部深绿色分隔线 =====
  draw.line(P(14, 302), P(836, 302), stroke: 5pt + rgb(0, 71, 49))
})
