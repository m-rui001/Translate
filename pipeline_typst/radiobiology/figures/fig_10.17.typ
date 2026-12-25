// =====================================================================
// 图 10.17 —— 蛭形轮虫 Adineta vaga 生活史概览
// 原图：fig_10.17.png（与 10.18 共用旧合成图，含英文残留）
// 重绘：干燥（隐生）→ 水合 → 产卵 → 孤雌生殖/发育 → 成体的循环示意，
// 全中文标签，保留拉丁学名 Adineta vaga。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 900
#let H = 680
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 10pt, lang: "en")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 10pt, anchor: "center", ..a) = draw.content(P(x, y), text(size: size, ..a)[#s], anchor: anchor)

#let ink = rgb("#2a2a3a")
#let blue = rgb("#1f4e8c")
#let lblue = rgb("#cfe4f4")
#let tan = rgb("#c8a070")
#let ltan = rgb("#e8d4b4")
#let pink = rgb("#d88a9a")
#let lpink = rgb("#f4d8de")

// 顶点旋转的椭圆多边形
#let ell(cx, cy, rx, ry, ang: 0deg, fill: none, stroke: none, th: 1pt) = {
  let ca = calc.cos(ang)
  let sa = calc.sin(ang)
  let pts = ()
  for i in range(40) {
    let a = i / 40 * 2 * calc.pi
    let ex = rx * calc.cos(a)
    let ey = ry * calc.sin(a)
    pts.push(P(cx + ex * ca - ey * sa, cy + ex * sa + ey * ca))
  }
  draw.line(..pts, close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: th) })
}

// 波浪箭头（顺时针段）
#let qarrow(x0, y0, cx, cy, x1, y1, color, th: 4pt) = {
  let prev = P(x0, y0)
  for i in range(1, 25) {
    let t = i / 24
    let x = (1 - t) * (1 - t) * x0 + 2 * (1 - t) * t * cx + t * t * x1
    let y = (1 - t) * (1 - t) * y0 + 2 * (1 - t) * t * cy + t * t * y1
    draw.line(prev, P(x, y), stroke: (paint: color, thickness: th))
    prev = P(x, y)
  }
  let dx = x1 - cx
  let dy = y1 - cy
  let l = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / l
  let uy = dy / l
  draw.line(P(x1, y1), P(x1 - ux * 24 - uy * 13, y1 - uy * 24 + ux * 13), stroke: (paint: color, thickness: th))
  draw.line(P(x1, y1), P(x1 - ux * 24 + uy * 13, y1 - uy * 24 - ux * 13), stroke: (paint: color, thickness: th))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 标题
  T(450, 36, [蛭形轮虫 Adineta vaga 生活史概览], size: 16pt, weight: "bold", fill: blue)

  // 中央浅蓝圆形背景
  draw.circle(P(450, 350), radius: 205 * u, fill: rgb("#f2f8fc"), stroke: none)
  draw.circle(P(450, 350), radius: 205 * u, fill: none, stroke: (paint: rgb("#bcd8ec"), thickness: 1.6pt, dash: (array: (6pt, 5pt), phase: 0pt)))

  // ================= 四个阶段 =================
  // 1) 顶部：干燥（隐生）
  ell(450, 150, 62, 34, ang: 0deg, fill: tan, stroke: rgb("#8a6a3a"), th: 1.6pt)
  ell(450, 150, 46, 22, ang: 0deg, fill: ltan, stroke: rgb("#a88858"), th: 1.2pt)
  for i in range(5) {
    draw.line(P(414 + i * 18, 132), P(414 + i * 18, 168), stroke: (paint: rgb("#a88858"), thickness: 1.4pt))
  }
  T(450, 100, [干燥状态（隐生）], size: 12pt, weight: "bold", fill: rgb("#8a5a1a"))
  T(450, 198, [A. vaga 脱水后收缩成桶状], size: 8.6pt, fill: rgb("#6a5a4a"))

  // 2) 右侧：水合活跃的轮虫
  // 身体：纺锤形
  ell(660, 350, 26, 82, ang: -8deg, fill: rgb("#9ac8e8"), stroke: blue, th: 1.8pt)
  // 头冠（纤毛环）
  for i in range(9) {
    let a = (-160 + i * 17.5) * 1deg
    draw.line(P(650 + 22 * calc.cos(a), 280 + 16 * calc.sin(a)), P(650 + 38 * calc.cos(a), 280 + 28 * calc.sin(a)), stroke: (paint: blue, thickness: 1.6pt))
  }
  draw.circle(P(650, 282), radius: 17 * u, fill: rgb("#cfe4f4"), stroke: blue, th: 1.4pt)
  // 咀嚼囊与肠道
  draw.circle(P(652, 304), radius: 8 * u, fill: rgb("#7ab0d8"), stroke: blue, th: 1pt)
  draw.line(P(654, 318), P(662, 392), stroke: (paint: rgb("#6a9ac8"), thickness: 6pt))
  for i in range(4) {
    draw.line(P(640 + i * 1.5, 330 + i * 16), P(674 + i * 1.5, 334 + i * 16), stroke: (paint: rgb("#e8f2fa"), thickness: 2pt))
  }
  // 足与趾
  draw.line(P(660, 428), P(664, 452), stroke: (paint: blue, thickness: 4pt))
  draw.line(P(664, 452), P(656, 466), stroke: (paint: blue, thickness: 2pt))
  draw.line(P(664, 452), P(672, 466), stroke: (paint: blue, thickness: 2pt))
  // 点状纹理
  for i in range(12) {
    let yy = 310 + i * 9
    draw.circle(P(640 + calc.rem(i * 7, 40), yy), radius: 1.4 * u, fill: rgb("#5a8ab8"))
  }
  T(760, 330, [水合状态], size: 12pt, weight: "bold", fill: blue)
  T(760, 356, [恢复活动与摄食], size: 8.6pt, fill: ink)

  // 3) 底部：产卵
  ell(450, 540, 64, 26, ang: 0deg, fill: rgb("#9ac8e8"), stroke: blue, th: 1.8pt)
  draw.circle(P(394, 526), radius: 14 * u, fill: rgb("#cfe4f4"), stroke: blue, th: 1.2pt)
  for i in range(3) {
    draw.line(P(380 + i * 10, 534), P(374 + i * 10, 546), stroke: (paint: blue, thickness: 1.4pt))
  }
  draw.line(P(512, 540), P(530, 540), stroke: (paint: blue, thickness: 4pt))
  for dx in (548, 574, 600) {
    ell(dx, 538, 11, 15, ang: 8deg, fill: lpink, stroke: pink, th: 1.6pt)
    draw.circle(P(dx, 538), radius: 3.4 * u, fill: pink)
  }
  T(490, 596, [产卵], size: 12pt, weight: "bold", fill: rgb("#a83a5a"))
  T(490, 622, [成体持续产孤雌生殖卵], size: 8.6pt, fill: ink)

  // 4) 左侧：卵 / 孤雌生殖
  ell(240, 344, 14, 20, ang: 0deg, fill: lpink, stroke: pink, th: 1.6pt)
  draw.circle(P(240, 344), radius: 4.4 * u, fill: pink)
  ell(218, 370, 12, 17, ang: -12deg, fill: lpink, stroke: pink, th: 1.4pt)
  ell(262, 374, 12, 17, ang: 12deg, fill: lpink, stroke: pink, th: 1.4pt)
  ell(240, 398, 15, 9, ang: 0deg, fill: rgb("#f4ecdc"), stroke: rgb("#b89a6a"), th: 1.2pt)
  T(140, 332, [孤雌生殖], size: 12pt, weight: "bold", fill: rgb("#a83a5a"))
  T(140, 358, [（无性繁殖）], size: 10pt, fill: rgb("#a83a5a"))
  T(140, 382, [卵直接发育为成体], size: 8.6pt, fill: ink)

  // 中央说明
  T(450, 350, [生活史], size: 13pt, weight: "bold", fill: rgb("#3a5a7a"))
  T(450, 376, [以孤雌生殖为主], size: 8.6pt, fill: rgb("#3a5a7a"))

  // ================= 环状箭头（顺时针） =================
  qarrow(500, 120, 690, 120, 700, 260, rgb("#4a7ab0"))     // 干燥 → 水合
  qarrow(700, 440, 700, 560, 590, 545, rgb("#4a7ab0"))     // 水合 → 产卵
  qarrow(380, 560, 300, 560, 290, 450, rgb("#4a7ab0"))     // 产卵 → 卵
  qarrow(290, 260, 300, 160, 380, 145, rgb("#4a7ab0"))     // 卵 → 干燥

  // 底部注释
  T(450, 656, [注：A. vaga 在干燥（隐生）后可长期存活，复水后恢复活动并继续繁殖。], size: 8.6pt, fill: rgb("#555555"))
})
