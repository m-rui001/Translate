// ============================================================
// 图 4.6 —— 双手握持 Sony PlayStation 游戏手柄（俯视照片，
// 简化为矢量插画：D-pad、SONY 标志、SELECT/START、双模拟摇杆、
// 三角/方块/圆圈/叉按钮与双手拇指位置）
// 原图：figures/fig_4_6.png（921×583 px）；坐标系沿用原图像素（y 向下）
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 921
#let H = 583
#let wcm = 14
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#141414")
#let skin = rgb("#e6b792")
#let skin2 = rgb("#b88a68")

#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en", size: 10pt)

#let poly(pts, fill, stroke: none, sw: 1.6pt) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), fill: fill,
    stroke: if stroke == none { none } else { (paint: stroke, thickness: sw) }, close: true)
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 照片外框
  draw.rect(P(5, 5), P(916, 578), fill: none, stroke: (paint: rgb("#888888"), thickness: 2.4pt))

  // ================= 手臂与手掌（左） =================
  let lhand = ((40, 575), (70, 480), (120, 400), (160, 320), (195, 250), (228, 195),
    (268, 160), (315, 150), (352, 158), (368, 176), (360, 200), (326, 220), (298, 250),
    (280, 286), (300, 296), (332, 300), (336, 330), (318, 356), (286, 372), (262, 392),
    (250, 430), (258, 480), (270, 530), (262, 575))
  poly(lhand, skin, stroke: skin2, sw: 1.8pt)
  // 左拇指（伸向手柄中部）
  let lthumb = ((278, 292), (322, 314), (350, 362), (368, 420), (376, 470), (358, 494),
    (338, 470), (322, 420), (296, 376), (262, 340))
  poly(lthumb, skin, stroke: skin2, sw: 1.8pt)
  // 左拇指指甲
  draw.line(P(350, 448), P(368, 442), P(374, 468), P(358, 478), P(346, 466),
    fill: rgb("#f4d6c0"), stroke: (paint: skin2, thickness: 1.2pt), close: true)

  // ================= 手臂与手掌（右，镜像） =================
  let rhand = ((880, 575), (850, 480), (802, 400), (762, 320), (726, 250), (694, 195),
    (654, 160), (606, 150), (570, 158), (552, 176), (560, 200), (594, 220), (622, 250),
    (640, 286), (620, 296), (588, 300), (584, 330), (602, 356), (634, 372), (658, 392),
    (670, 430), (662, 480), (650, 530), (658, 575))
  poly(rhand, skin, stroke: skin2, sw: 1.8pt)
  // 右拇指
  let rthumb = ((642, 292), (600, 314), (572, 362), (554, 420), (548, 468), (566, 492),
    (586, 468), (602, 420), (628, 378), (658, 340))
  poly(rthumb, skin, stroke: skin2, sw: 1.8pt)
  draw.line(P(556, 448), P(538, 442), P(532, 468), P(548, 478), P(560, 466),
    fill: rgb("#f4d6c0"), stroke: (paint: skin2, thickness: 1.2pt), close: true)

  // ================= 手柄主体 =================
  // 左握把
  poly(((236, 238), (282, 206), (318, 240), (346, 360), (372, 470), (356, 540), (288, 560),
    (240, 520), (214, 430), (206, 340)), rgb("#2a2a2e"), stroke: rgb("#111111"), sw: 2pt)
  // 右握把
  poly(((684, 238), (638, 206), (602, 240), (574, 360), (548, 470), (564, 540), (632, 560),
    (680, 520), (706, 430), (714, 340)), rgb("#2a2a2e"), stroke: rgb("#111111"), sw: 2pt)
  // 中央机身
  draw.rect(P(292, 188), P(628, 372), radius: 26 * u, fill: rgb("#303034"),
    stroke: (paint: rgb("#111111"), thickness: 2pt))
  // 肩键（L/R）
  draw.rect(P(288, 96), P(382, 140), radius: 10 * u, fill: rgb("#26262a"), stroke: rgb("#111111"))
  draw.rect(P(540, 96), P(634, 140), radius: 10 * u, fill: rgb("#26262a"), stroke: rgb("#111111"))

  // 中间面板（浅一档的深灰）
  draw.rect(P(330, 150), P(590, 260), radius: 16 * u, fill: rgb("#36363a"), stroke: none)

  // ---------- 左侧 D-pad ----------
  draw.rect(P(296, 150), P(342, 240), radius: 4 * u, fill: rgb("#3a3a3e"), stroke: rgb("#111111"))
  draw.rect(P(276, 172), P(362, 218), radius: 4 * u, fill: rgb("#3a3a3e"), stroke: rgb("#111111"))
  // 方向小三角（上/下/左/右）
  for (ax, ay, dx, dy) in ((319, 168, 0, -1), (319, 222, 0, 1), (285, 195, -1, 0), (353, 195, 1, 0)) {
    let nx = -dy
    let ny = dx
    draw.line(P(ax + dx * 8, ay + dy * 8), P(ax - dx * 5 + nx * 6, ay - dy * 5 + ny * 6),
      P(ax - dx * 5 - nx * 6, ay - dy * 5 - ny * 6), fill: rgb("#7a7a80"), stroke: none, close: true)
  }

  // ---------- SONY 与功能键 ----------
  draw.content(P(460, 158), anchor: "center", text(size: 13pt, weight: "bold", style: "italic", fill: rgb("#e8e8e8"))[SONY])
  draw.rect(P(392, 180), P(428, 196), radius: 2 * u, fill: rgb("#242428"), stroke: rgb("#555555"))
  draw.content(P(410, 188), anchor: "center", text(size: 4.2pt, fill: rgb("#cccccc"))[选择键])
  draw.rect(P(482, 180), P(518, 196), radius: 2 * u, fill: rgb("#242428"), stroke: rgb("#555555"))
  draw.content(P(500, 188), anchor: "center", text(size: 4.2pt, fill: rgb("#cccccc"))[开始键])
  // 中央模拟键（小圆）
  draw.circle(P(456, 210), radius: 12 * u, fill: rgb("#8a8a90"), stroke: rgb("#555555"))

  // ---------- 双模拟摇杆 ----------
  for (cx, cy) in ((382, 258), (512, 258)) {
    draw.circle(P(cx, cy), radius: 44 * u, fill: rgb("#1e1e22"), stroke: rgb("#111111"))
    draw.circle(P(cx, cy), radius: 34 * u, fill: rgb("#333338"), stroke: (paint: rgb("#4a4a50"), thickness: 2pt))
    draw.circle(P(cx - 8, cy - 10), radius: 10 * u, fill: rgb("#4a4a50"))
  }
  // 摇杆下方底座
  draw.circle(P(382, 330), radius: 26 * u, fill: rgb("#2a2a2e"), stroke: rgb("#111111"))
  draw.circle(P(512, 330), radius: 26 * u, fill: rgb("#2a2a2e"), stroke: rgb("#111111"))

  // ---------- 右侧动作按钮 ----------
  // 三角（绿）
  draw.line(P(596, 140), P(580, 168), P(612, 168), fill: rgb("#2a2a2e"),
    stroke: (paint: rgb("#5fbf8a"), thickness: 2.6pt), close: true)
  // 方块（粉）
  draw.rect(P(544, 162), P(576, 194), fill: rgb("#2a2a2e"), stroke: (paint: rgb("#e08aa8"), thickness: 2.6pt))
  // 圆圈（红）
  draw.circle(P(630, 178), radius: 16 * u, fill: rgb("#2a2a2e"), stroke: (paint: rgb("#e06a6a"), thickness: 2.6pt))
  // 叉（蓝）
  draw.line(P(580, 200), P(604, 224), stroke: (paint: rgb("#7aa8e0"), thickness: 2.6pt))
  draw.line(P(604, 200), P(580, 224), stroke: (paint: rgb("#7aa8e0"), thickness: 2.6pt))

  // 前方手掌覆盖（拇指已画在手柄之上；手掌边缘再压一层）
  poly(lthumb, skin, stroke: skin2, sw: 1.8pt)
  poly(rthumb, skin, stroke: skin2, sw: 1.8pt)
}, length: 1cm)
