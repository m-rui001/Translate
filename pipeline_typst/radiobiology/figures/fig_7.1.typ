// =====================================================================
// 图 7.1 —— 理想分子流行病学生物标志物的判定标准（上半/下半）
// 原图：fig_7.1.png（934×546 px）
// 纯 CeTZ 手绘：淡黄色科研主题剪影底纹、紫色方框标题、蓝色虚线
// 横幅 "DETERMINING AN IDEAL BIOMARKER"、上下两组条目文字。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 934
#let H = 546
#let wcm = 14
#let u = wcm / W
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.2pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let T(x, y, s, size: 9.02pt, fill: black, anchor: "center", ..a) = {
  draw.content(P(x, y), text(size: size, fill: fill, ..a)[#s], anchor: anchor)
}

// 淡黄色背景剪影图形
#let deco(cx, cy, r, kind) = {
  let col = rgb("#f2e6b8")
  if kind == 0 {
    draw.circle(P(cx, cy), radius: r * u, fill: col, stroke: none)
  } else if kind == 1 {
    draw.rect(P(cx - r, cy - r * 0.7), P(cx + r, cy + r * 0.7), fill: col, stroke: none, radius: 6pt)
  } else {
    draw.line(P(cx - r, cy + r * 0.5), P(cx, cy - r * 0.6), P(cx + r, cy + r * 0.5), close: true, fill: col, stroke: none)
  }
}

// 方框标题（紫色边框）
#let titlebox(x1, y1, x2, y2, lines) = {
  draw.rect(P(x1, y1), P(x2, y2), fill: white.transparentize(15%), stroke: (paint: rgb("#3a2a7a"), thickness: 3pt))
  let yy = (y1 + y2) / 2 - (lines.len() - 1) * 14
  for ln in lines {
    T((x1 + x2) / 2, yy, ln, size: 8.61pt, fill: rgb("#4a2a8a"), weight: "bold")
    yy += 28
  }
}

// 条目（粗体开头 + 普通文本）
#let item(x, y, bold, rest, size: 9.84pt) = {
  T(x, y, bold, size: size, weight: "bold", anchor: "west")
  if rest != "" { T(x, y + 28, rest, size: size, anchor: "west") }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 淡黄背景装饰 =================
  deco(60, 40, 14, 0)
  deco(150, 26, 12, 1)
  deco(300, 30, 18, 2)
  deco(430, 20, 12, 0)
  deco(80, 220, 10, 1)
  deco(190, 250, 16, 0)
  deco(300, 210, 13, 2)
  deco(430, 250, 12, 1)
  deco(520, 230, 16, 0)
  deco(680, 250, 10, 1)
  deco(790, 240, 16, 0)
  deco(900, 250, 12, 2)
  deco(140, 480, 12, 0)
  deco(280, 490, 16, 1)
  deco(420, 470, 12, 0)
  deco(560, 500, 14, 2)
  deco(680, 470, 12, 0)
  deco(800, 490, 16, 1)
  deco(900, 470, 12, 0)
  // 几根斜线剪影
  for (x, y) in ((40, 100), (110, 90), (170, 120), (360, 180), (610, 180)) {
    draw.line(P(x, y), P(x + 30, y - 26), stroke: (paint: rgb("#f2e6b8"), thickness: 3pt))
  }

  // ================= 上半：左框 + 右条目 =================
  titlebox(80, 100, 405, 166, ([理想生物标志物], [用于分子流行病学研究]))
  item(490, 28, [检测方法的有效性], [测量生物标志物], size: 8.2pt)
  item(490, 88, [标志物的有效性], [（灵敏度、特异度、], size: 8.2pt)
  // 第三行补充
  T(490, 144, [可重复性与生物学合理性）], size: 8.2pt, anchor: "west")
  item(490, 180, [标志物与检测方法的适用性], [用于流行病学研究], size: 8.2pt)
  item(490, 238, [侵入性与可接受性], [样本采集的], size: 8.2pt)

  // ================= 横幅 =================
  draw.rect(P(20, 292), P(914, 330), fill: rgb("#cfe4f6"), stroke: (paint: rgb("#2a4a8a"), thickness: 2.4pt, dash: (6pt, 4pt)), radius: 18pt)
  T(467, 311, [确定理想生物标志物的标准], size: 10.25pt, fill: rgb("#3a2a8a"), weight: "bold")

  // ================= 下半：左条目 + 右框 =================
  let leftitems = (
    (348, "简便性", "培训与判读"),
    (408, "成本", "系统与耗材"),
    (468, "个体间变异", ""),
    (494, "检测通量", ""),
    (520, "本底与辐射特异性", ""),
  )
  for (yy, b, r) in leftitems {
    if r == "" {
      T(90, yy, b, size: 8.2pt, anchor: "west")
    } else {
      T(90, yy, b, size: 8.2pt, anchor: "west", weight: "bold")
      T(90, yy + 24, r, size: 8.2pt, anchor: "west")
    }
  }
  // 操作符对齐：Cost 的 "of" 排在同列
  titlebox(542, 366, 824, 430, ([理想生物标志物的], [一般考量]))
})
