// =====================================================================
// 图 11.107 —— 新埃兰/阿契美尼德时期岩壁浮雕线图（王与侍从、被缚者行列）
// 原图：figures/fig_11.107.jpg（626×382）
// 说明：阶梯状岩面轮廓内：左侧两名持矛卫士，中为坐于宝座、手持杯的王者
//       与双脚凳，其后一名侍从；上方中央为带翼神人（翼日轮）；右侧一排
//       八名束腰长衣、双手背缚的立像；最右为戴尖帽跪坐者。
//       图内小方框标注比较地点缩写：A (Per.) / A (Sus.) / L (Sus.) /
//       C–J (Per) / C–J (Sus.) / E (Per) / K (Per) / K (Sus.)；
//       底部为 B (Per) / B (Sus) / B (Bab) / D–J (Bab)。
//       人物以简化线条重绘，标注文字与位置照原图。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 626
#let H = 382
#let u = 14.0 / W
#let P(x, y) = (x * u, -y * u)
#let L = u * 1cm

#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "DejaVu Serif", "Noto Serif SC"), size: 6.4pt, lang: "zh", region: "cn")

#let ink = rgb("#1a1a1a")

// 方框标注
#let boxl(x0, y0, x1, y1, s) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.content(P((x0 + x1) / 2, (y0 + y1) / 2), text(size: 6.4pt)[#s], anchor: "center")
}
// 站立人物（长衣、束腰，面向右）
#let man(cx, base, h, cap: "round", bind: false) = {
  let r = h * 0.065
  // 头 + 帽
  draw.circle(P(cx, base - h + r), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  if cap == "点" {
    draw.line(close: true, P(cx - r, base - h + r * 0.6), P(cx, base - h - r * 1.6), P(cx + r, base - h + r * 0.6),
      fill: white, stroke: (paint: ink, thickness: 0.8pt))
  } else if cap == "round" {
    draw.line(P(cx - r, base - h + r * 0.7), P(cx, base - h - r * 0.2), P(cx + r, base - h + r * 0.7),
      stroke: (paint: ink, thickness: 0.9pt))
  }
  // 长衣
  draw.line(close: true, P(cx - h * 0.085, base - h + 2 * r), P(cx + h * 0.085, base - h + 2 * r),
    P(cx + h * 0.12, base - h * 0.55), P(cx + h * 0.13, base), P(cx - h * 0.13, base),
    P(cx - h * 0.11, base - h * 0.55), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 腰带
  draw.line(P(cx - h * 0.1, base - h * 0.52), P(cx + h * 0.1, base - h * 0.52), stroke: (paint: ink, thickness: 0.8pt))
  // 衣褶
  for i in range(3) {
    draw.line(P(cx - h * 0.05 + i * h * 0.05, base - h * 0.46), P(cx - h * 0.06 + i * h * 0.055, base - h * 0.08),
      stroke: (paint: ink, thickness: 0.45pt))
  }
  // 手臂
  if bind {
    draw.line(P(cx - h * 0.08, base - h * 0.72), P(cx - h * 0.15, base - h * 0.6), P(cx + h * 0.02, base - h * 0.56),
      stroke: (paint: ink, thickness: 0.7pt))
  } else {
    draw.line(P(cx + h * 0.08, base - h * 0.72), P(cx + h * 0.15, base - h * 0.6), stroke: (paint: ink, thickness: 0.7pt))
  }
  // 脚
  draw.line(P(cx - h * 0.11, base), P(cx + h * 0.16, base), stroke: (paint: ink, thickness: 1.0pt))
}
// 持矛卫士
#let guard(cx, base, h) = {
  man(cx, base, h, cap: "round")
  // 长矛
  draw.line(P(cx + h * 0.22, base - h * 1.18), P(cx + h * 0.22, base), stroke: (paint: ink, thickness: 0.9pt))
  draw.line(close: true, P(cx + h * 0.22, base - h * 1.28), P(cx + h * 0.25, base - h * 1.16), P(cx + h * 0.19, base - h * 1.16),
    fill: white, stroke: (paint: ink, thickness: 0.7pt))
}
// 坐像王者（宝座 + 杯 + 脚凳）
#let king(cx, base) = {
  let h = 78
  let r = 6.5
  // 宝座靠背
  draw.line(close: true, P(cx - 24, base), P(cx - 24, base - 58), P(cx - 12, base - 62), P(cx - 12, base),
    fill: white, stroke: (paint: ink, thickness: 0.9pt))
  // 头与冠
  draw.circle(P(cx + 2, base - 66), radius: r * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(close: true, P(cx - 6, base - 70), P(cx + 2, base - 80), P(cx + 10, base - 70),
    fill: white, stroke: (paint: ink, thickness: 0.8pt))
  // 胡须
  draw.line(P(cx - 2, base - 62), P(cx - 1, base - 52), P(cx + 6, base - 54), stroke: (paint: ink, thickness: 0.7pt))
  // 身躯与长衣
  draw.line(close: true, P(cx - 8, base - 58), P(cx + 10, base - 58), P(cx + 22, base - 30), P(cx + 24, base - 4),
    P(cx - 8, base - 4), fill: white, stroke: (paint: ink, thickness: 0.9pt))
  // 伸出的持杯手
  draw.line(P(cx + 10, base - 48), P(cx + 26, base - 44), stroke: (paint: ink, thickness: 0.8pt))
  draw.line(close: true, P(cx + 26, base - 52), P(cx + 34, base - 52), P(cx + 32, base - 44), P(cx + 28, base - 44),
    fill: white, stroke: (paint: ink, thickness: 0.7pt))
  // 脚凳
  draw.rect(P(cx + 16, base - 8), P(cx + 44, base), fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(cx + 16, base - 4), P(cx + 44, base - 4), stroke: (paint: ink, thickness: 0.5pt))
  // 腿
  draw.line(P(cx + 4, base - 10), P(cx + 18, base - 10), stroke: (paint: ink, thickness: 0.9pt))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ==================== 岩面阶梯状外轮廓 ====================
  draw.line(close: true, ..((10, 9), (110, 9), (112, 16), (300, 14), (304, 8), (420, 10), (422, 30),
    (560, 28), (562, 55), (619, 55), (620, 100), (604, 102), (604, 344), (10, 344)).map(p => P(p.at(0), p.at(1))),
    fill: white, stroke: (paint: ink, thickness: 1.1pt))

  // ==================== 左侧：两名卫士 + 王者 + 侍从 ====================
  guard(44, 330, 116)
  guard(86, 330, 110)
  king(175, 330)
  // 侍从（王后持扇者）
  man(238, 330, 88, cap: "round")
  // 侍从举扇/拂
  draw.line(P(250, 262), P(262, 240), stroke: (paint: ink, thickness: 0.8pt))
  let fan = range(8).map(k => {
    let a = -60deg + k * 18deg
    P(264 + 9 * calc.cos(a), 234 + 9 * calc.sin(a))
  })
  draw.line(close: true, ..fan, fill: white, stroke: (paint: ink, thickness: 0.7pt))

  // ==================== 上方中央：带翼神人（翼日轮） ====================
  let wx = 372
  let wy = 120
  // 双翼（向两侧展开的羽排线）
  for side in (-1, 1) {
    for k in range(5) {
      let yy = wy - 20 + k * 7
      draw.line(P(wx + side * 16, yy), P(wx + side * (64 - k * 3), yy + 3), stroke: (paint: ink, thickness: 1.0pt))
    }
    draw.line(P(wx + side * 14, wy - 26), P(wx + side * 52, wy - 20), P(wx + side * 64, wy + 8), P(wx + side * 16, wy + 12),
      stroke: (paint: ink, thickness: 0.9pt))
    // 尾羽
    for k in range(3) {
      draw.line(P(wx + side * 20, wy + 16 + k * 5), P(wx + side * 40, wy + 26 + k * 4), stroke: (paint: ink, thickness: 0.8pt))
    }
  }
  // 中央圆盘与神人身
  draw.circle(P(wx, wy), radius: 15 * L, fill: white, stroke: (paint: ink, thickness: 1.0pt))
  draw.circle(P(wx, wy), radius: 10 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  // 神人头与高冠
  draw.circle(P(wx, wy - 42), radius: 6 * L, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(close: true, P(wx - 6, wy - 46), P(wx - 3, wy - 62), P(wx + 3, wy - 62), P(wx + 6, wy - 46),
    fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.line(P(wx, wy - 36), P(wx, wy - 15), stroke: (paint: ink, thickness: 0.8pt))
  // 手中小环
  draw.line(P(wx - 8, wy - 34), P(wx - 18, wy - 26), stroke: (paint: ink, thickness: 0.7pt))
  draw.circle(P(wx - 20, wy - 24), radius: 4 * L, fill: white, stroke: (paint: ink, thickness: 0.7pt))
  draw.line(P(wx + 8, wy - 34), P(wx + 18, wy - 26), stroke: (paint: ink, thickness: 0.7pt))

  // ==================== 右侧：被缚的立像行列（8 人） ====================
  for i in range(8) {
    man(280 + i * 36, 330, 92, cap: "round", bind: true)
  }
  // 最右：尖帽跪坐/躬身者
  man(600, 330, 84, cap: "点", bind: true)
  draw.line(P(600, 330), P(616, 330), stroke: (paint: ink, thickness: 1.0pt))

  // 地面基线
  draw.line(P(10, 334), P(604, 334), stroke: (paint: ink, thickness: 1.2pt))

  // ==================== 标注方框 ====================
  // 左上
  boxl(82, 68, 150, 92, [L(Sus.)])
  boxl(173, 34, 239, 66, [A (Per.)])
  boxl(96, 96, 176, 122, [A (Sus.)])
  // 翼神周围（上）
  boxl(246, 138, 279, 158, [C(Per)])
  boxl(292, 158, 325, 178, [D (Per)])
  boxl(364, 158, 396, 178, [F(Per.)])
  boxl(420, 145, 452, 165, [G (Per)])
  boxl(468, 140, 501, 160, [H (Per.)])
  boxl(516, 155, 549, 176, [I (Per.)])
  boxl(576, 160, 610, 181, [J(Per.)])
  // 右上
  boxl(559, 108, 592, 130, [K(Per)])
  boxl(559, 130, 592, 148, [K (Sus.)])
  // 中排（Sus.）
  boxl(246, 190, 279, 208, [C(Sus.)])
  boxl(292, 196, 325, 214, [D(Sus.)])
  boxl(337, 190, 370, 208, [E(Sus.)])
  boxl(378, 196, 411, 214, [F(Sus.)])
  boxl(424, 192, 457, 210, [G(Sus.)])
  boxl(472, 196, 505, 214, [H(Sus.)])
  boxl(524, 198, 557, 216, [I(Sus.)])
  boxl(574, 196, 607, 214, [J (Sus.)])
  // 中下：E (Per)
  boxl(338, 278, 371, 296, [E(Per)])
  // 底部
  boxl(122, 344, 194, 366, [B (Per)])
  boxl(196, 338, 228, 349, [B (Sus)])
  boxl(196, 349, 228, 360, [B(Bab)])
  boxl(248, 336, 280, 347, [D(Bab)])
  boxl(302, 338, 334, 349, [E(Bab)])
  boxl(354, 338, 386, 349, [F(Bab)])
  boxl(406, 338, 438, 349, [G(Bab)])
  boxl(456, 338, 488, 349, [H(Bab)])
  boxl(510, 338, 542, 349, [I(Bab)])
  boxl(564, 338, 596, 349, [J(Bab)])
})
