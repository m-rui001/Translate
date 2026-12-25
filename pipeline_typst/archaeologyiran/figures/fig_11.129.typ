// =====================================================================
// 图 11.129 —— 波斯波利斯露台，阿帕达纳北侧浮雕场景（Curtis & Razmjou 2005: 65）
// 原图：figures/fig_11.129.jpg（491×729）
// 说明：自上而下五层进贡行列（Apadana 北阶梯浮雕）：每层左侧为引领者与
//       持物侍者，中段为持碗/持器皿的朝贡者，右侧或为马/骆驼/驴及随行、
//       或为成列捧碗者，最右为柏树；地面有基线。人物衣冠（圆帽/带檐帽/
//       王冠）、须发、长袍、手持物（碗、罐、长杖）及动物按原图位置简化重绘。
//       线描人物为示意近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 491
#let H = 729
#let u = 11.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 5.6pt, lang: "zh", region: "cn")

#let ink = rgb("#1c1c1c")
#let dark = rgb("#3a3a3a")
#let grey = rgb("#6a6a6a")

// 折线
#let pl(pts, th: 0.7pt, col: ink, close: false, fill: none) = {
  let arr = ()
  for p in pts { arr.push(P(p.at(0), p.at(1))) }
  draw.line(close: close, ..arr, stroke: (paint: col, thickness: th), fill: fill)
}
// 椭圆（圆用 draw.circle + 半径元组）
#let ell(x, y, rx, ry, th: 0.7pt, fill: white, col: ink) = {
  draw.circle(P(x, y), radius: (rx * L, ry * L), fill: fill, stroke: (paint: col, thickness: th))
}
// 人物：x 中心，by 脚底基线，h 身高
// hat: "round"（圆帽）/ "brim"（带檐帽）/ "crown"（王冠）/ "bare"
// bowl: 是否双手捧碗；staff: 是否持长杖；vessel: 是否捧罐
#let person(x, by, h: 112, hat: "round", bowl: false, staff: false, vessel: false, lead: false) = {
  let hy = by - h          // 头顶
  // 长袍（上窄下宽）
  let robe = ((x - 10, hy + 24), (x + 10, hy + 24), (x + 17, hy + 80), (x + 16, by), (x - 16, by), (x - 17, hy + 80))
  pl(robe, th: 0.7pt, close: true, fill: white)
  // 袍身褶线
  draw.line(P(x - 4, hy + 40), P(x - 5, by - 2), stroke: (paint: grey, thickness: 0.4pt))
  draw.line(P(x + 4, hy + 40), P(x + 5, by - 2), stroke: (paint: grey, thickness: 0.4pt))
  // 腰带/袍边饰（若为引领者画竖条纹）
  if lead {
    for i in range(4) {
      draw.line(P(x - 9 + i * 6, hy + 48), P(x - 10 + i * 6, by - 6), stroke: (paint: ink, thickness: 0.4pt))
    }
  }
  // 头
  ell(x, hy + 11, 7.5, 9)
  // 须发
  if hat != "bare" {
    // 脑后头发
    pl(((x - 8, hy + 6), (x - 10, hy + 16), (x - 8, hy + 22), (x - 2, hy + 20)), th: 0.6pt, close: true, fill: ink)
  }
  // 胡须（朝右，楔形）
  pl(((x + 2, hy + 13), (x + 9, hy + 15), (x + 11, hy + 22), (x + 4, hy + 24)), th: 0.5pt, close: true, fill: ink)
  // 帽饰
  if hat == "round" {
    pl(((x - 8, hy + 5), (x, hy - 3), (x + 8, hy + 5), (x + 8, hy + 8), (x - 8, hy + 8)), th: 0.6pt, close: true, fill: white)
    for i in range(3) {
      draw.line(P(x - 5 + i * 5, hy + 6), P(x - 4 + i * 5, hy), stroke: (paint: ink, thickness: 0.4pt))
    }
  } else if hat == "brim" {
    pl(((x - 11, hy + 5), (x, hy - 2), (x + 11, hy + 5), (x + 9, hy + 9), (x - 9, hy + 9)), th: 0.6pt, close: true, fill: white)
    draw.line(P(x - 12, hy + 8), P(x + 12, hy + 8), stroke: (paint: ink, thickness: 0.6pt))
  } else if hat == "王冠" {
    pl(((x - 9, hy + 6), (x - 8, hy - 6), (x - 4, hy), (x - 2, hy - 9), (x + 1, hy - 1), (x + 4, hy - 9), (x + 6, hy), (x + 9, hy - 6), (x + 9, hy + 6)), th: 0.6pt, close: true, fill: white)
    for i in range(5) {
      draw.line(P(x - 7 + i * 3.5, hy + 4), P(x - 7 + i * 3.5, hy - 1), stroke: (paint: ink, thickness: 0.4pt))
    }
  }
  // 持碗/罐/杖
  if bowl {
    pl(((x - 6, hy + 44), (x + 12, hy + 44), (x + 9, hy + 56), (x - 3, hy + 56)), th: 0.6pt, close: true, fill: white)
    draw.line(P(x - 8, hy + 52), P(x + 2, hy + 48), stroke: (paint: ink, thickness: 0.6pt))
    draw.line(P(x + 2, hy + 48), P(x + 12, hy + 50), stroke: (paint: ink, thickness: 0.6pt))
  }
  if vessel {
    ell(x + 4, hy + 44, 6, 8, th: 0.6pt)
    draw.line(P(x - 2, hy + 34), P(x + 10, hy + 34), stroke: (paint: ink, thickness: 0.7pt))
    draw.line(P(x - 2, hy + 54), P(x + 10, hy + 54), stroke: (paint: ink, thickness: 0.7pt))
  }
  if staff {
    draw.line(P(x + 12, hy + 24), P(x + 14, by), stroke: (paint: ink, thickness: 0.8pt))
    draw.line(P(x + 2, hy + 50), P(x + 13, hy + 48), stroke: (paint: ink, thickness: 0.6pt))
  }
  // 前伸手臂（牵手/前引）
  draw.line(P(x + 8, hy + 30), P(x + 24, hy + 54), stroke: (paint: ink, thickness: 0.6pt))
}

// 柏树：cx 中心，top 顶端 y，bot 底端 y，w 最大半宽
#let cypress(cx, top, bot, w: 30) = {
  let h = bot - top
  let pts = ()
  let n = 14
  for i in range(n + 1) {
    let t = i / n
    let yy = top + t * h
    let ww = w * calc.sin(calc.pi * (t * 0.86 + 0.07)) * (1 - 0.25 * t)
    pts.push((cx - ww, yy))
  }
  for i in range(0, n + 1) {
    let t = 1 - i / n
    let yy = top + t * h
    let ww = w * calc.sin(calc.pi * (t * 0.86 + 0.07)) * (1 - 0.25 * t)
    pts.push((cx + ww, yy))
  }
  pl(pts, th: 0.7pt, close: true, fill: dark)
  // 主干与斜枝（白色细线，形成鱼骨纹）
  draw.line(P(cx, top + 14), P(cx, bot), stroke: (paint: white, thickness: 0.9pt))
  for i in range(11) {
    let yy = top + 18 + i * (h - 30) / 11
    let ww = w * 0.8 * calc.sin(calc.pi * ((i + 1) / 12 * 0.86 + 0.07))
    draw.line(P(cx, yy), P(cx - ww, yy + 9), stroke: (paint: white, thickness: 0.7pt))
    draw.line(P(cx, yy), P(cx + ww, yy + 9), stroke: (paint: white, thickness: 0.7pt))
  }
  // 树干
  pl(((cx - 3, bot - 6), (cx + 3, bot - 6), (cx + 3, bot + 8), (cx - 3, bot + 8)), th: 0.5pt, close: true, fill: rgb("#555555"))
}

// 四足动物（马/骆驼/驴）：cx 中心，by 脚底基线，h 身高（到背），kind: "horse"/"camel"/"donkey"
#let animal(cx, by, h: 86, kind: "马", len: 110) = {
  let top = by - h
  let hw = len / 2
  if kind == "骆驼" {
    // 两峰
    pl(((cx - hw, top + 14), (cx - hw + 8, top - 4), (cx - hw + 26, top + 6), (cx - 20, top + 16), (cx - 8, top - 2), (cx + 12, top + 10), (cx + hw - 4, top + 22), (cx + hw, top + 40), (cx + 20, top + 46), (cx - hw + 8, top + 44), (cx - hw, top + 32)), th: 0.7pt, close: true, fill: white)
    // 头颈（左上）
    pl(((cx - hw + 6, top + 26), (cx - hw - 16, top - 2), (cx - hw - 24, top + 4), (cx - hw - 16, top + 22), (cx - hw + 4, top + 46)), th: 0.7pt, close: true, fill: white)
    ell(cx - hw - 20, top + 2, 8, 5)
  } else if kind == "驴" {
    pl(((cx - hw, top + 12), (cx - hw + 6, top), (cx + 10, top + 4), (cx + hw, top + 14), (cx + hw - 2, top + 36), (cx + 10, top + 44), (cx - hw + 6, top + 40)), th: 0.7pt, close: true, fill: white)
    // 长耳
    pl(((cx - hw, top + 16), (cx - hw - 12, top - 10), (cx - hw - 6, top - 12), (cx - hw + 6, top + 6)), th: 0.7pt, close: true, fill: white)
    pl(((cx - hw + 4, top + 12), (cx - hw - 4, top - 14), (cx - hw + 2, top - 15), (cx - hw + 12, top + 4)), th: 0.7pt, close: true, fill: white)
    ell(cx - hw - 10, top + 8, 9, 5)
  } else {
    pl(((cx - hw, top + 4), (cx - hw + 12, top - 2), (cx + 10, top), (cx + hw, top + 12), (cx + hw - 4, top + 36), (cx + 10, top + 44), (cx - hw + 8, top + 40)), th: 0.7pt, close: true, fill: white)
    // 马颈与头（左上，朝左）
    pl(((cx - hw + 8, top + 12), (cx - hw - 12, top - 18), (cx - hw - 4, top - 24), (cx - hw - 22, top - 26), (cx - hw - 8, top + 6), (cx - hw + 6, top + 34)), th: 0.7pt, close: true, fill: white)
    // 鬃毛
    for i in range(5) {
      draw.line(P(cx - hw - 6 + i * 2, top - 16 + i * 7), P(cx - hw + 4 + i * 2, top - 8 + i * 7), stroke: (paint: ink, thickness: 0.6pt))
    }
  }
  // 四腿
  let lx = (cx - hw + 12, cx - hw + 24, cx + hw - 26, cx + hw - 14)
  for i in range(4) {
    draw.line(P(lx.at(i), top + 36), P(lx.at(i) - (if i < 2 { 5 } else { -4 }), by), stroke: (paint: ink, thickness: 1.0pt))
  }
  // 尾巴
  draw.line(P(cx + hw - 2, top + 12), P(cx + hw + 8, top + 40), stroke: (paint: ink, thickness: 0.8pt))
  // 鞍/挽具
  if kind != "骆驼" {
    pl(((cx - 6, top + 2), (cx + 12, top + 4), (cx + 12, top + 26), (cx - 6, top + 24)), th: 0.5pt, close: true, fill: rgb("#8a8a8a"))
  }
}

// 车轮与车厢（第一层右侧）
#let wheel(cx, cy, r: 22) = {
  draw.circle(P(cx, cy), radius: r * L, stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(cx, cy), radius: (r - 4) * L, stroke: (paint: ink, thickness: 0.5pt))
  for i in range(8) {
    let a = 2 * calc.pi * i / 8
    draw.line(P(cx, cy), P(cx + (r - 4) * calc.cos(a), cy + (r - 4) * calc.sin(a)), stroke: (paint: ink, thickness: 0.5pt))
  }
  draw.circle(P(cx, cy), radius: 4 * L, fill: ink, stroke: none)
}
#let chariot(x, y) = {
  // 车厢（矩形 + 弧形顶）
  pl(((x, y), (x + 36, y), (x + 36, y + 62), (x + 28, y + 70), (x, y + 70)), th: 0.8pt, close: true, fill: white)
  pl(((x + 2, y + 70), (x + 2, y + 82), (x + 34, y + 82), (x + 34, y + 70)), th: 0.6pt, close: true, fill: white)
  // 辕杆（斜向左下）
  draw.line(P(x, y + 76), P(x - 46, y + 34), stroke: (paint: ink, thickness: 0.8pt))
  wheel(x + 32, y + 98, r: 24)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 第一层（进贡行列：马与车） ====================
  let b1 = 128
  draw.line(P(6, b1 + 10), P(478, b1 + 10), stroke: (paint: ink, thickness: 0.6pt))
  // 左侧引领者（王冠）与两名侍者
  person(28, b1, h: 118, hat: "王冠", lead: true)
  person(56, b1, h: 116, hat: "brim")
  person(92, b1, h: 116, hat: "round", bowl: true)
  person(128, b1, h: 116, hat: "round", bowl: true)
  person(164, b1, h: 114, hat: "round", vessel: true)
  // 中部：牵马者 + 马 + 车
  person(206, b1, h: 114, hat: "round", bowl: true)
  person(232, b1, h: 110, hat: "round")
  animal(276, 118, h: 84, kind: "马", len: 94)
  // 马背上的骑手/驭者
  pl(((262, 28), (272, 26), (282, 40), (280, 70), (262, 70)), th: 0.7pt, close: true, fill: white)
  ell(270, 20, 7, 8)
  chariot(346, 34)
  cypress(432, 14, 122, w: 34)

  // ==================== 第二层（马） ====================
  let b2 = 272
  draw.line(P(6, b2 + 8), P(478, b2 + 8), stroke: (paint: ink, thickness: 0.6pt))
  // 左端柏树（局部）
  cypress(8, 180, 262, w: 14)
  person(36, b2, h: 112, hat: "round", lead: true)
  person(72, b2, h: 112, hat: "round")
  // 引马者
  person(122, b2, h: 114, hat: "round", staff: true)
  // 马
  animal(178, 264, h: 80, kind: "马", len: 112)
  // 后面三名侍者
  person(252, b2, h: 110, hat: "round", vessel: true)
  person(292, b2, h: 110, hat: "round", bowl: true)
  person(334, b2, h: 110, hat: "round", bowl: true)
  cypress(432, 168, 286, w: 34)

  // ==================== 第三层（成列捧碗者） ====================
  let b3 = 420
  draw.line(P(6, b3 + 8), P(478, b3 + 8), stroke: (paint: ink, thickness: 0.6pt))
  cypress(8, 330, 412, w: 14)
  person(38, b3, h: 114, hat: "round", lead: true)
  person(74, b3, h: 114, hat: "round")
  person(112, b3, h: 112, hat: "round", bowl: true)
  person(148, b3, h: 112, hat: "round", bowl: true)
  person(184, b3, h: 112, hat: "round", bowl: true)
  person(220, b3, h: 112, hat: "round", bowl: true)
  person(256, b3, h: 112, hat: "round", bowl: true)
  person(292, b3, h: 112, hat: "round", bowl: true)
  person(328, b3, h: 112, hat: "round", bowl: true)
  person(364, b3, h: 112, hat: "round", bowl: true)
  cypress(432, 312, 430, w: 34)

  // ==================== 第四层（骆驼） ====================
  let b4 = 564
  draw.line(P(6, b4 + 8), P(478, b4 + 8), stroke: (paint: ink, thickness: 0.6pt))
  cypress(8, 472, 556, w: 14)
  person(38, b4, h: 114, hat: "round", lead: true)
  person(74, b4, h: 114, hat: "round")
  person(112, b4, h: 112, hat: "brim", bowl: true)
  person(148, b4, h: 112, hat: "round", bowl: true)
  person(184, b4, h: 112, hat: "round", bowl: true)
  person(226, b4, h: 112, hat: "round", staff: true)
  animal(320, 556, h: 104, kind: "骆驼", len: 150)
  // 驼背上的囊
  ell(300, 458, 10, 8, th: 0.6pt)
  cypress(432, 456, 572, w: 34)

  // ==================== 第五层（驴与随行） ====================
  let b5 = 710
  draw.line(P(6, b5 + 8), P(478, b5 + 8), stroke: (paint: ink, thickness: 0.6pt))
  cypress(8, 612, 700, w: 14)
  person(38, b5, h: 112, hat: "round", lead: true)
  person(74, b5, h: 112, hat: "round")
  person(112, b5, h: 112, hat: "round", bowl: true)
  person(148, b5, h: 112, hat: "round", vessel: true)
  person(182, b5, h: 110, hat: "round", vessel: true)
  person(214, b5, h: 112, hat: "round", staff: true)
  animal(268, 700, h: 70, kind: "驴", len: 96)
  // 骑驴者
  ell(276, 622, 7, 8)
  pl(((266, 630), (286, 630), (288, 664), (264, 664)), th: 0.7pt, close: true, fill: white)
  // 右侧三人
  person(330, b5, h: 112, hat: "round", staff: true)
  person(380, b5, h: 112, hat: "round", bowl: true)
  person(414, b5, h: 112, hat: "round", bowl: true)
  cypress(464, 600, 714, w: 22)
})
