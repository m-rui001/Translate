// =====================================================================
// 图 6.10 —— 蜱的移除方法：(a) 皮肤上的蜱（照片示意）；
//             (b) 用细头镊子夹取（照片示意）；(c) 贴近皮肤夹住口器垂直拔出
// 原图：6.10.jpg（1052×294）
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 1052
#let H = 294
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.8pt, lang: "zh")

#let tbody = rgb("#7a5230")
#let tbody-d = rgb("#4a2e16")
#let tabd = rgb("#a84838")
#let tabd-d = rgb("#6e2418")
#let tleg = rgb("#c08a3a")
#let tleg-d = rgb("#8a5a1a")
#let skinp = rgb("#f0c8b8")
#let skinp-d = rgb("#d8a898")
#let metal = rgb("#c8ccd0")
#let metal-d = rgb("#7a8088")
#let metal-l = rgb("#eef0f2")

// 蜱（背面观/侧面观）：cx, cy 为身体中心；legs-up: 腿朝上展开
#let tickback(cx, cy, r: 18, angle: 0deg) = {
  // 腿（8 条：每侧 4）
  for sgn in (-1, 1) {
    for (i, a) in ((-58deg, -30deg, 10deg, 48deg)).enumerate() {
      let b = angle + a
      let sx = cx + sgn * r * 0.5
      let sy = cy
      // 折线腿：先向外再折向
      let kx = sx + sgn * r * (0.9 + 0.25 * i) * calc.cos(b + 90deg * sgn * 0)
      let ky = sy + r * (0.9 - 0.1 * i) * calc.sin(b)
      draw.line(P(sx, sy), P(kx, ky), stroke: st(tleg-d, 4.2pt), line-cap: "round")
      draw.line(P(sx, sy), P(kx, ky), stroke: st(tleg, 2.4pt), line-cap: "round")
      let ex = kx + sgn * r * 0.45 * calc.cos(b + 50deg * sgn)
      let ey = ky + r * 0.45 * calc.sin(b + 50deg * sgn)
      draw.line(P(kx, ky), P(ex, ey), stroke: st(tleg-d, 3.6pt), line-cap: "round")
      draw.line(P(kx, ky), P(ex, ey), stroke: st(tleg, 2pt), line-cap: "round")
    }
  }
  // 身体（前半深棕，后半暗红褐）
  circle(cx, cy, r, fill: tbody, stroke: st(tbody-d, 1.8pt))
  circle(cx, cy + r * 0.35, r * 0.78, fill: tabd, stroke: st(tabd-d, 1.6pt))
  circle(cx - r * 0.25, cy - r * 0.3, r * 0.3, fill: rgb("#c8a070"), stroke: none)
  // 口器（前端小突起，朝上）
  pl(((cx - 0.3 * r, cy - r * 0.9), (cx + 0.3 * r, cy - r * 0.9), (cx + 0.16 * r, cy - r * 1.35), (cx - 0.16 * r, cy - r * 1.35)),
     fill: tleg, stroke: st(tleg-d, 1.4pt), close: true)
}

// 侧视蜱（吸血膨大：背部黄褐圆顶 + 前侧暗红腹部 + 8 条金色腿 + 口器向下）
#let tickside(cx, cy, s: 1, legs_flat: false) = {
  // 腿（4 对，自背部两侧向上外弯曲）
  for sgn in (-1, 1) {
    let a0 = if legs_flat { 10deg } else { -10deg }
    for (i, a) in ((-50deg, -28deg, 2deg, 30deg)).enumerate() {
      let ang = a + a0
      let bx = cx + sgn * 22 * s
      let by = cy + 4 * s
      let ex = bx + sgn * (30 + i * 9) * s * calc.cos(ang * 0.55)
      let ey = by + (24 - i * 8) * s + 26 * s * calc.sin(ang * 0.55)
      let mx = (bx + ex) / 2 + sgn * 4 * s
      let my = (by + ey) / 2 - 10 * s
      curve(((bx, by), (mx, my), (ex, ey)), stroke: st(tleg-d, 7.5pt * s))
      curve(((bx, by), (mx, my), (ex, ey)), stroke: st(tleg, 4.5pt * s))
    }
  }
  // 腹部（暗红褐大椭圆，后半）
  circle(cx + 2 * s, cy + 18 * s, 30 * s, fill: tabd, stroke: st(tabd-d, 2.2pt * s))
  curve(((cx - 14 * s, cy + 4 * s), (cx + 2 * s, cy - 2 * s), (cx + 18 * s, cy + 6 * s)),
        stroke: st(rgb("#c86850"), 4 * s))
  // 背部盾板（黄褐色圆顶，前半）
  let dome = ((cx - 28 * s, cy + 6 * s), (cx - 26 * s, cy - 18 * s), (cx - 10 * s, cy - 36 * s),
              (cx + 8 * s, cy - 36 * s), (cx + 24 * s, cy - 18 * s), (cx + 28 * s, cy + 6 * s),
              (cx + 10 * s, cy + 22 * s), (cx - 12 * s, cy + 22 * s))
  curve(dome, fill: rgb("#b8843c"), stroke: st(rgb("#7a5220"), 2.2pt * s), close: true)
  let dome2 = ((cx - 18 * s, cy - 16 * s), (cx - 2 * s, cy - 32 * s), (cx + 14 * s, cy - 20 * s),
               (cx + 6 * s, cy - 4 * s), (cx - 10 * s, cy - 2 * s))
  curve(dome2, fill: rgb("#d8a858"), stroke: none, close: true)
  // 口器（向下伸出的小柱，端部小齿）
  draw.line(P(cx, cy + 46 * s), P(cx, cy + 66 * s), stroke: st(tleg-d, 8 * s))
  draw.line(P(cx, cy + 46 * s), P(cx, cy + 66 * s), stroke: st(tleg, 4.6 * s))
  if s == 1 {
    for i in range(3) {
      draw.line(P(cx - 6, cy + 66 + i * 6), P(cx + 6, cy + 66 + i * 6), stroke: st(tleg-d, 2.4pt))
    }
  }
}

// 镊子（水平扁平金属条，x0..x1, y 中心，双条）
#let tweezers(x0, x1, y, gap: 12) = {
  // 上条
  pl(((x0, y - gap), (x1, y - gap + 3), (x1, y + 2), (x0, y - 2)),
     fill: metal, stroke: st(metal-d, 1.6pt), close: true)
  // 下条
  pl(((x0, y + 2), (x1, y - 2), (x1, y + gap - 3), (x0, y + gap)),
     fill: metal, stroke: st(metal-d, 1.6pt), close: true)
  // 高光
  draw.line(P(x0 + 10, y - gap + 5), P(x1 - 10, y - gap + 8), stroke: st(metal-l, 2.4pt))
  draw.line(P(x0 + 10, y + 5), P(x1 - 10, y + 1), stroke: st(metal-l, 2pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= (a) 皮肤上的蜱（照片示意）=================
  // 深色背景
  draw.rect(P(16, 8), P(262, 248), fill: rgb("#1e1a18"), stroke: none)
  // 粉色手指（自左下向右上斜伸）
  let finger = ((16, 150), (60, 108), (120, 74), (190, 50), (240, 42), (262, 76), (262, 170),
                (262, 248), (16, 248))
  curve(finger, fill: skinp, stroke: st(skinp-d, 1.6pt), close: true)
  // 皮肤纹理（细浅线）
  for i in range(8) {
    curve(((40, 200 + i * 6), (110, 160 + i * 12), (200, 140 + i * 14), (258, 150 + i * 14)),
          stroke: st(rgb("#e8b8a8"), 1.2pt))
  }
  // 蜱（背面观，位于手指上）
  tickback(138, 98, r: 15)
  // 咬痕（小红斑）
  circle(146, 130, 7, fill: rgb("#d87868"), stroke: none)
  circle(146, 130, 3.4, fill: rgb("#b84838"), stroke: none)
  txt(140, 278, [(a)], size: 9pt)

  // ================= (b) 镊子夹取（照片示意）=================
  // 背景（米灰皮肤 + 深色）
  draw.rect(P(348, 2), P(596, 250), fill: rgb("#d8c8b0"), stroke: none)
  draw.rect(P(348, 2), P(430, 90), fill: rgb("#2a2622"), stroke: none)
  // 患者皮肤（右下方）
  curve(((470, 250), (500, 180), (560, 150), (596, 150), (596, 250)), fill: rgb("#d8b898"), stroke: st(rgb("#b89878"), 1.4pt), close: true)
  // 左手手指（左侧，捏住镊子）
  curve(((352, 60), (372, 40), (402, 48), (416, 86), (420, 130), (400, 150), (372, 136), (352, 100)),
        fill: rgb("#e8b890"), stroke: st(rgb("#b88860"), 1.6pt), close: true)
  // 指甲
  curve(((370, 46), (392, 40), (402, 58), (386, 74), (368, 64)), fill: rgb("#f4d8c0"), stroke: st(rgb("#c8a888"), 1.2pt), close: true)
  // 右手手指（右侧，捏住镊子）
  curve(((468, 110), (486, 82), (520, 70), (556, 78), (580, 108), (590, 160), (572, 220), (520, 246),
         (476, 236), (462, 196), (470, 150)),
        fill: rgb("#e0b088"), stroke: st(rgb("#b08058"), 1.6pt), close: true)
  // 指甲（右手）
  curve(((474, 104), (494, 82), (520, 80), (530, 100), (510, 122), (486, 124)),
        fill: rgb("#f4d8c0"), stroke: st(rgb("#c8a888"), 1.2pt), close: true)
  // 白色塑料镊子（自上而下，末端圆勺）
  curve(((428, 2), (458, 2), (462, 120), (466, 172), (462, 210), (448, 232), (432, 210), (428, 172), (430, 120)),
        fill: rgb("#f4f4f0"), stroke: st(rgb("#b8b8b0"), 1.6pt), close: true)
  // 镊子凹槽
  draw.rect(P(436, 2), P(442, 120), fill: rgb("#dcdcd4"), stroke: none)
  // 圆勺内凹
  circle(447, 192, 22, fill: rgb("#e8e8e0"), stroke: st(rgb("#c0c0b8"), 1.4pt))
  // 勺中的蜱（棕红小椭圆）
  circle(447, 194, 9, fill: tbody, stroke: st(tbody-d, 1.4pt))
  circle(447, 198, 6, fill: tabd, stroke: none)
  draw.line(P(438, 186), P(432, 180), stroke: st(tleg-d, 1.8pt))
  draw.line(P(456, 186), P(462, 180), stroke: st(tleg-d, 1.8pt))
  txt(470, 278, [(b)], size: 9pt)

  // ================= (c) 垂直拔出示意（左右两幅）=================
  // ---- 左：镊子贴皮肤夹住口器 ----
  // 皮肤（底部横带）
  draw.rect(P(622, 222), P(1036, 250), fill: rgb("#f4d8c0"), stroke: none)
  draw.line(P(622, 222), P(760, 218), stroke: st(rgb("#e0b898"), 1.4pt))
  draw.line(P(780, 218), P(1036, 222), stroke: st(rgb("#e0b898"), 1.4pt))
  // 皮肤隆起（被蜱叮咬处小丘）
  curve(((744, 222), (760, 206), (782, 206), (796, 222)), fill: rgb("#f4d8c0"), stroke: st(rgb("#e0b898"), 1.4pt), close: true)
  // 蜱（侧视，腿展开）
  tickside(770, 168, s: 0.92)
  // 镊子（水平，从左侧伸入并夹住口器）
  tweezers(648, 796, 202, gap: 12)
  // 镊尖夹住处（竖直小钳口）
  draw.rect(P(786, 194), P(796, 216), fill: metal, stroke: st(metal-d, 1.6pt))
  // 钳口上方小压片
  pl(((772, 190), (796, 192), (796, 200), (772, 198)), fill: metal, stroke: st(metal-d, 1.4pt), close: true)

  // ---- 右：镊子向上抬起，蜱被完整拔出 ----
  draw.rect(P(862, 222), P(1042, 250), fill: rgb("#f4d8c0"), stroke: none)
  // 皮肤小丘与残留口器痕
  curve(((900, 222), (916, 208), (936, 208), (950, 222)), fill: rgb("#f4d8c0"), stroke: st(rgb("#e0b898"), 1.4pt), close: true)
  draw.line(P(930, 214), P(930, 222), stroke: st(rgb("#c88868"), 2.4pt))
  // 向上灰色箭头
  draw.line(P(930, 58), P(930, 14), stroke: st(rgb("#8a8a8a"), 7pt), mark: (end: "triangle", fill: rgb("#8a8a8a"), scale: 2.4))
  // 蜱（被抬起，位于镊子上方）
  tickside(930, 168, s: 0.92)
  // 镊子（水平，位于蜱下方）
  tweezers(808, 956, 202, gap: 12)
  draw.rect(P(946, 194), P(956, 216), fill: metal, stroke: st(metal-d, 1.6pt))
  pl(((932, 190), (956, 192), (956, 200), (932, 198)), fill: metal, stroke: st(metal-d, 1.4pt), close: true)
  txt(840, 278, [(c)], size: 9pt)
})
