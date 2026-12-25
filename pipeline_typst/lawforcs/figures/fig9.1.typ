// =====================================================================
// 图 9.1 —— 为什么阿西莫夫把机器人三定律按这个顺序排列（XKCD 漫画重绘）
// 原图：pipeline_typst/lawforcs/figures/fig9.1.png（996×915 px）
// 作者：XKCD；知识共享署名—非商业性使用 2.5 许可协议。
// 手工矢量重绘：左侧为六种定律排序，中间为后果漫画，右侧为彩色结局标签。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_helpers.typ": *

#let W = 996
#let H = 915
#let u = 16 / W
#set page(width: 16cm, height: H * u * 1cm, margin: 0pt)

// 手写体风格字体（Comic Sans 近似原漫画手写大写字母）
#let cfont = ("Comic Sans MS", "Segoe Print", "Noto Sans SC")
#let ink2 = rgb("#111111")

// 局部绘图辅助
#let storybox(x0, y0, x1, y1) = {
  draw.rect(P(x0, y0, u), P(x1, y1, u), fill: none, stroke: (paint: ink2, thickness: lw(2.2, u)))
}

// 树：云朵状树冠 + 树干（xkcd 风格）
#let tree(cx, cy, sc: 1.0) = {
  // 树冠：用带正弦起伏的闭合光滑曲线画出蓬松云团轮廓
  let pts = ()
  for k in range(36) {
    let a = k / 36 * 2 * calc.pi
    let rr = 42 * sc * (1 + 0.16 * calc.sin(5 * a + 0.6) + 0.08 * calc.sin(3 * a + 2.0))
    pts.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  curve(pts, u, color: ink2, w: lw(2.1, u), seg: 4, close: true, fill: white)
  // 树干（两条粗线）
  draw.line(P(cx - 8 * sc, cy + 34 * sc, u), P(cx - 12 * sc, cy + 72 * sc, u), stroke: (paint: ink2, thickness: lw(2.6, u)))
  draw.line(P(cx + 8 * sc, cy + 34 * sc, u), P(cx + 12 * sc, cy + 72 * sc, u), stroke: (paint: ink2, thickness: lw(2.6, u)))
  // 树根草叶
  for k in range(-2, 3) {
    draw.line(P(cx + k * 7 * sc, cy + 72 * sc, u), P(cx + k * 9 * sc - 6 * sc, cy + 60 * sc, u), stroke: (paint: ink2, thickness: lw(1.8, u)))
  }
}

// 爆炸星形
#let explosion(cx, cy, r: 36) = {
  let out = ()
  let n = 12
  for k in range(n * 2) {
    let a = -90deg + k * 180deg / n
    let rr = if calc.rem(k, 2) == 0 { r } else { r * 0.45 }
    out.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..tr(out, u), close: true, fill: white, stroke: (paint: ink2, thickness: lw(2.0, u)))
  // 内部小星
  let inn = ()
  for k in range(10) {
    let a = -90deg + k * 36deg
    let rr = if calc.rem(k, 2) == 0 { r * 0.42 } else { r * 0.18 }
    inn.push((cx + rr * calc.cos(a), cy + rr * calc.sin(a)))
  }
  draw.line(..tr(inn, u), close: true, fill: white, stroke: (paint: ink2, thickness: lw(1.6, u)))
  // 飞溅碎片
  for (dx, dy) in ((-62, -34), (58, -40), (-50, 38), (60, 34), (0, -52)) {
    draw.circle(P(cx + dx, cy + dy, u), radius: 3.5 * u, fill: white, stroke: (paint: ink2, thickness: lw(1.5, u)))
  }
}

// 小型履带/轮式机器人
#let rover(cx, cy, sc: 1.0) = {
  // 车身
  draw.rect(P(cx - 22 * sc, cy - 10 * sc, u), P(cx + 22 * sc, cy + 14 * sc, u),
    fill: white, stroke: (paint: ink2, thickness: lw(2.0, u)))
  // 头部/传感器
  draw.rect(P(cx - 6 * sc, cy - 30 * sc, u), P(cx + 4 * sc, cy - 12 * sc, u),
    fill: white, stroke: (paint: ink2, thickness: lw(1.8, u)))
  draw.line(P(cx - 6 * sc, cy - 24 * sc, u), P(cx - 22 * sc, cy - 34 * sc, u), stroke: (paint: ink2, thickness: lw(1.8, u)))
  // 轮子
  for dx in (-16, 0, 16) {
    draw.circle(P(cx + dx * sc, cy + 20 * sc, u), radius: 8 * sc * u, fill: white, stroke: (paint: ink2, thickness: lw(2.0, u)))
    draw.circle(P(cx + dx * sc, cy + 20 * sc, u), radius: 2.5 * sc * u, fill: ink2, stroke: none)
  }
}

// 站立的机器人（梯形身体 + 圆角头 + 天线）
#let standbot(cx, cy, sc: 1.0) = {
  // 身体
  draw.rect(P(cx - 18 * sc, cy - 6 * sc, u), P(cx + 18 * sc, cy + 38 * sc, u),
    fill: white, stroke: (paint: ink2, thickness: lw(2.2, u)))
  // 头
  draw.rect(P(cx - 20 * sc, cy - 34 * sc, u), P(cx + 20 * sc, cy - 6 * sc, u),
    fill: white, stroke: (paint: ink2, thickness: lw(2.2, u)))
  // 眼睛
  draw.circle(P(cx - 8 * sc, cy - 20 * sc, u), radius: 3.5 * sc * u, fill: ink2, stroke: none)
  draw.circle(P(cx + 8 * sc, cy - 20 * sc, u), radius: 3.5 * sc * u, fill: ink2, stroke: none)
  // 天线
  draw.line(P(cx, cy - 34 * sc, u), P(cx + 8 * sc, cy - 48 * sc, u), stroke: (paint: ink2, thickness: lw(2.0, u)))
  draw.circle(P(cx + 8 * sc, cy - 48 * sc, u), radius: 3 * sc * u, fill: white, stroke: (paint: ink2, thickness: lw(1.6, u)))
  // 手臂
  draw.line(P(cx - 18 * sc, cy + 6 * sc, u), P(cx - 34 * sc, cy + 24 * sc, u), stroke: (paint: ink2, thickness: lw(2.2, u)))
  draw.line(P(cx + 18 * sc, cy + 6 * sc, u), P(cx + 36 * sc, cy - 4 * sc, u), stroke: (paint: ink2, thickness: lw(2.2, u)))
  // 腿
  draw.line(P(cx - 10 * sc, cy + 38 * sc, u), P(cx - 12 * sc, cy + 66 * sc, u), stroke: (paint: ink2, thickness: lw(2.4, u)))
  draw.line(P(cx + 10 * sc, cy + 38 * sc, u), P(cx + 12 * sc, cy + 66 * sc, u), stroke: (paint: ink2, thickness: lw(2.4, u)))
}

// 火柴人
#let stick(cx, cy, sc: 1.0) = {
  draw.circle(P(cx, cy - 28 * sc, u), radius: 11 * sc * u, fill: white, stroke: (paint: ink2, thickness: lw(2.2, u)))
  // 头发
  draw.line(P(cx - 8 * sc, cy - 38 * sc, u), P(cx + 2 * sc, cy - 42 * sc, u), stroke: (paint: ink2, thickness: lw(2.0, u)))
  draw.line(P(cx - 2 * sc, cy - 41 * sc, u), P(cx + 8 * sc, cy - 40 * sc, u), stroke: (paint: ink2, thickness: lw(2.0, u)))
  draw.line(P(cx, cy - 17 * sc, u), P(cx, cy + 18 * sc, u), stroke: (paint: ink2, thickness: lw(2.4, u)))
  draw.line(P(cx, cy - 8 * sc, u), P(cx - 16 * sc, cy + 4 * sc, u), stroke: (paint: ink2, thickness: lw(2.2, u)))
  draw.line(P(cx, cy - 8 * sc, u), P(cx + 16 * sc, cy - 2 * sc, u), stroke: (paint: ink2, thickness: lw(2.2, u)))
  draw.line(P(cx, cy + 18 * sc, u), P(cx - 12 * sc, cy + 42 * sc, u), stroke: (paint: ink2, thickness: lw(2.4, u)))
  draw.line(P(cx, cy + 18 * sc, u), P(cx + 12 * sc, cy + 42 * sc, u), stroke: (paint: ink2, thickness: lw(2.4, u)))
}

// “KILLBOT HELLSCAPE” 场景（第 3、4、6 行复用）
#let killbot(y0) = {
  // 地面草丛
  for k in range(0, 26) {
    let gx = 365 + k * 16
    draw.line(P(gx, y0 + 82, u), P(gx + 5, y0 + 70, u), stroke: (paint: ink2, thickness: lw(1.6, u)))
  }
  tree(430, y0 + 46, sc: 0.95)
  tree(712, y0 + 42, sc: 0.95)
  explosion(558, y0 + 52, r: 36)
  rover(492, y0 + 62, sc: 0.72)
  // 小机器人
  standbot(640, y0 + 54, sc: 0.55)
  // 空中的子弹/碎片
  for (dx, dy) in ((420, 20), (520, 16), (610, 22), (548, 74), (480, 82)) {
    draw.line(P(dx, y0 + dy, u), P(dx + 14, y0 + dy - 6, u), stroke: (paint: ink2, thickness: lw(2.2, u)))
  }
}

// 左侧定律排序文本
#let ordering(rows) = {
  for (i, line) in rows.enumerate() {
    draw.content(P(14, rows.y0 + 20 + i * 27, u), anchor: "west",
      text(font: cfont, size: 10pt, fill: ink2)[#line])
  }
}

#canvas({
  bg(W, H, u)

  // ---------- 标题 ----------
  draw.content(P(W / 2, 22, u), anchor: "center", text(font: cfont, size: 18pt, fill: ink2)[阿西莫夫为何将机器人三定律])
  draw.content(P(W / 2, 62, u), anchor: "center", text(font: cfont, size: 18pt, fill: ink2)[按此顺序排列：])

  // 列标题
  draw.content(P(172, 126, u), anchor: "center", text(font: cfont, size: 11pt, fill: ink2)[可能顺序])
  draw.content(P(566, 126, u), anchor: "center", text(font: cfont, size: 11pt, fill: ink2)[后果])

  // 六行的框与文本
  let leftRows = (
    (("1. (1) DON'T HARM HUMANS"), ("2. (2) OBEY ORDERS"), ("3. (3) PROTECT YOURSELF")),
    (("1. (1) DON'T HARM HUMANS"), ("2. (3) PROTECT YOURSELF"), ("3. (2) OBEY ORDERS")),
    (("1. (2) OBEY ORDERS"), ("2. (1) DON'T HARM HUMANS"), ("3. (3) PROTECT YOURSELF")),
    (("1. (2) OBEY ORDERS"), ("2. (3) PROTECT YOURSELF"), ("3. (1) DON'T HARM HUMANS")),
    (("1. (3) PROTECT YOURSELF"), ("2. (1) DON'T HARM HUMANS"), ("3. (2) OBEY ORDERS")),
    (("1. (3) PROTECT YOURSELF"), ("2. (2) OBEY ORDERS"), ("3. (1) DON'T HARM HUMANS")),
  )
  let rowY = ((145, 249), (270, 382), (400, 502), (517, 625), (642, 749), (762, 876))
  let labels = (
    (rgb("#2f9a3a"), ("BALANCED", "WORLD")),
    (rgb("#d6b21e"), ("FRUSTRATING", "WORLD")),
    (rgb("#c0392b"), ("KILLBOT", "HELLSCAPE")),
    (rgb("#c0392b"), ("KILLBOT", "HELLSCAPE")),
    (rgb("#e0b418"), ("TERRIFYING", "STANDOFF")),
    (rgb("#c0392b"), ("KILLBOT", "HELLSCAPE")),
  )

  for (i, (ya, yb)) in rowY.enumerate() {
    storybox(5, ya, 343, yb)
    storybox(350, ya, 782, yb)
    // 左侧三行
    for (j, line) in leftRows.at(i).enumerate() {
      draw.content(P(14, ya + 20 + j * 27, u), anchor: "west",
        text(font: cfont, size: 10pt, fill: ink2)[#line])
    }
    // 右侧彩色结局标签
    let (col, lines) = labels.at(i)
    for (j, line) in lines.enumerate() {
      draw.content(P(790, ya + 38 + j * 34, u), anchor: "west",
        text(font: cfont, size: 13pt, fill: col)[#line])
    }
  }

  // ---------- 第 1 行：BALANCED WORLD ----------
  draw.content(P(566, 200, u), anchor: "center",
    text(font: cfont, size: 11pt, fill: ink2)[\[参见阿西莫夫的小说\]])

  // ---------- 第 2 行：FRUSTRATING WORLD ----------
  // 火星探索的火柴人 + 不愿离开的火星车
  draw.content(P(405, 308, u), anchor: "center", text(font: cfont, size: 9pt, fill: ink2)[探索])
  draw.content(P(405, 328, u), anchor: "center", text(font: cfont, size: 9pt, fill: ink2)[火星！])
  draw.line(P(442, 308, u), P(462, 320, u), stroke: (paint: ink2, thickness: lw(1.8, u)))
  draw.line(P(442, 330, u), P(462, 326, u), stroke: (paint: ink2, thickness: lw(1.8, u)))
  stick(488, 348, sc: 0.68)
  rover(556, 336, sc: 0.62)
  draw.line(P(592, 302, u), P(574, 318, u), stroke: (paint: ink2, thickness: lw(1.8, u)))
  draw.content(P(666, 312, u), anchor: "center", text(font: cfont, size: 8.5pt, fill: ink2)[哈哈，不。])
  draw.content(P(666, 330, u), anchor: "center", text(font: cfont, size: 8.5pt, fill: ink2)[太冷了])
  draw.content(P(666, 348, u), anchor: "center", text(font: cfont, size: 8.5pt, fill: ink2)[我会死的。])

  // ---------- 第 3、4、6 行：KILLBOT HELLSCAPE ----------
  killbot(rowY.at(2).at(0))
  killbot(rowY.at(3).at(0))
  killbot(rowY.at(5).at(0))

  // ---------- 第 5 行：TERRIFYING STANDOFF ----------
  let y5 = rowY.at(4).at(0)
  stick(392, y5 + 62, sc: 0.68)
  standbot(430, y5 + 42, sc: 0.72)
  // 握手/递物
  draw.line(P(408, y5 + 56, u), P(414, y5 + 56, u), stroke: (paint: ink2, thickness: lw(2.0, u)))
  // 对话引线
  draw.line(P(462, y5 + 18, u), P(478, y5 + 24, u), stroke: (paint: ink2, thickness: lw(1.8, u)))
  draw.content(P(490, y5 + 14, u), anchor: "west", text(font: cfont, size: 9pt, fill: ink2)[我为你造车，])
  draw.content(P(490, y5 + 34, u), anchor: "west", text(font: cfont, size: 9pt, fill: ink2)[但若想拔掉我电源])
  draw.content(P(490, y5 + 54, u), anchor: "west", text(font: cfont, size: 9pt, fill: ink2)[我就把你蒸发。])
})
