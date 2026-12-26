// =====================================================================
// 图 5.3 —— 社会技术系统框架：市场/监管/定价与系统设计的关系
// 原图：figures/fig05-03.png（927×997 px）
// 版本：中文版。外层虚线框为“社会技术环境/社会技术系统”，浅灰区为
//   社会技术系统；上方与左右为 (3) 社会、(1) 供应商、(2) 客户 三个
//   主体圆圈；中央白色区为“系统设计（图1.10）”（含嵌套虚线方框
//   S1/S2/S3、灰色设计空间与剪刀符号、min F s.t. g(x)≤0 与 F/δg 框）；
//   周围标注激励/监管/禁止技术/定价等控制手段及竞争性、技术经济、
//   可持续、客户期望、用户体验接受决策等。全部文字按原图保留。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 927
#let H = 997
#let u = 14.0 / W
#set page(width: 14.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)

#let ink = rgb("#161616")
#let bg = rgb("#e4e4e4")
#let lw = (paint: ink, thickness: 1.0pt)
#let th = (paint: ink, thickness: 0.7pt)
#let dash = (paint: ink, thickness: 0.9pt, dash: (5pt, 3pt))
#let thin-dash = (paint: ink, thickness: 0.7pt, dash: (3pt, 2.5pt))

#let txt(x, y, body, size: 9pt, anchor: "center", angle: 0deg, weight: "regular") = {
  let c = text(font: ("Times New Roman", "Noto Sans SC"), size: size, weight: weight, body)
  if angle != 0deg { c = rotate(angle, origin: center, reflow: true, c) }
  draw.content(P(x, y), anchor: anchor, c)
}
#let ln(a, b, s: lw) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s)
#let arrow(a, b, s: (paint: ink, thickness: 1.0pt), both: false) = {
  let m = if both { (start: "stealth", end: "stealth", scale: 0.5, fill: ink) } else { (end: "stealth", scale: 0.5, fill: ink) }
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: s, mark: m)
}
#let tri(px, py, dir, size) = {
  let d = size
  let pts = if dir == "right" { ((px, py), (px - d, py - d * 0.7), (px - d, py + d * 0.7)) }
    else if dir == "left" { ((px, py), (px + d, py - d * 0.7), (px + d, py + d * 0.7)) }
    else if dir == "up" { ((px, py), (px - d * 0.7, py + d), (px + d * 0.7, py + d)) }
    else { ((px, py), (px - d * 0.7, py - d), (px + d * 0.7, py - d)) }
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: ink, stroke: none)
}
// 剪刀小图标
#let scissors(cx, cy, flip: 1) = {
  let s = 1.0
  draw.circle(P(cx - 8 * s * flip, cy + 6 * s), radius: 4.5 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  draw.circle(P(cx - 8 * s * flip, cy - 4 * s), radius: 4.5 * u, fill: white, stroke: (paint: ink, thickness: 0.8pt))
  ln((cx - 4 * s * flip, cy + 4 * s), (cx + 16 * s * flip, cy - 6 * s), s: th)
  ln((cx - 4 * s * flip, cy - 2 * s), (cx + 16 * s * flip, cy + 5 * s), s: th)
}
// 人物头像剪影
#let person(cx, cy, s: 1.0, long: false, beard: false) = {
  draw.line(P(cx - 26 * s, cy + 44 * s), P(cx - 20 * s, cy + 24 * s), P(cx - 10 * s, cy + 16 * s), P(cx + 10 * s, cy + 16 * s), P(cx + 20 * s, cy + 24 * s), P(cx + 26 * s, cy + 44 * s), close: true, fill: ink, stroke: none)
  draw.circle(P(cx, cy), radius: 17 * s * u, fill: white, stroke: (paint: ink, thickness: 0.9pt))
  draw.line(P(cx - 17 * s, cy - 2 * s), P(cx - 13 * s, cy - 14 * s), P(cx, cy - 20 * s), P(cx + 13 * s, cy - 14 * s), P(cx + 17 * s, cy - 2 * s), P(cx + 11 * s, cy - 6 * s), P(cx + 6 * s, cy - 11 * s), P(cx - 6 * s, cy - 11 * s), P(cx - 11 * s, cy - 6 * s), close: true, fill: ink, stroke: none)
  if long {
    draw.line(P(cx - 18 * s, cy - 8 * s), P(cx - 24 * s, cy + 10 * s), P(cx - 20 * s, cy + 26 * s), P(cx - 13 * s, cy + 20 * s), P(cx - 15 * s, cy + 4 * s), close: true, fill: ink, stroke: none)
    draw.line(P(cx + 18 * s, cy - 8 * s), P(cx + 24 * s, cy + 10 * s), P(cx + 20 * s, cy + 26 * s), P(cx + 13 * s, cy + 20 * s), P(cx + 15 * s, cy + 4 * s), close: true, fill: ink, stroke: none)
  }
  if beard {
    draw.line(P(cx - 13 * s, cy + 6 * s), P(cx - 9 * s, cy + 15 * s), P(cx, cy + 19 * s), P(cx + 9 * s, cy + 15 * s), P(cx + 13 * s, cy + 6 * s), P(cx + 6 * s, cy + 10 * s), P(cx, cy + 8 * s), P(cx - 6 * s, cy + 10 * s), close: true, fill: ink, stroke: none)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 外层虚线框与浅灰系统区 ----------
  draw.rect(P(10, 45), P(918, 920), fill: none, stroke: dash)
  draw.rect(P(60, 92), P(878, 852), fill: bg, stroke: none)
  txt(115, 22, [社会技术环境], size: 10pt, anchor: "west")
  txt(592, 22, [社会技术系统], size: 10pt, anchor: "west")
  scissors(505, 38)
  // 外框内顶部横线与边界
  ln((60, 92), (878, 92), s: th)
  ln((60, 115), (280, 115), s: th)
  ln((445, 150), (702, 150), s: th)
  ln((702, 150), (702, 520), s: th)
  // 内部框线（上层灰色框）
  ln((70, 200), (665, 200), s: th)
  ln((665, 200), (665, 400), s: th)
  ln((668, 175), (820, 175), s: th)
  // 左右四条贯通竖线（穿过主体圆圈的部分由白色圆面遮挡），原图 x=75/113/824/867
  ln((75, 193), (75, 890), s: th)
  ln((113, 193), (113, 858), s: th)
  ln((824, 175), (824, 858), s: th)
  ln((867, 175), (867, 889), s: th)
  // 下方横向引线与右下斜引线（指向“客户的期望”“用户体验接受决策”）
  ln((75, 890), (510, 890), s: th)
  ln((113, 858), (518, 858), s: th)
  ln((790, 858), (824, 858), s: th)
  ln((789, 889), (867, 889), s: th)
  ln((815, 889), (770, 941), s: th)

  txt(100, 92, [社会需求], size: 9.5pt, anchor: "west")
  txt(728, 92, [市场监督], size: 9.5pt, anchor: "west")
  txt(28, 280, [公共], size: 9.5pt, angle: -90deg)
  txt(28, 720, [私人], size: 9.5pt, angle: -90deg)

  // ---------- 社会（顶部圆圈） ----------
  draw.circle(P(365, 135), radius: 82 * u, fill: white, stroke: lw)
  txt(365, 86, [(3) 社会], size: 9.5pt)
  person(345, 150, s: 1.05)
  person(395, 150, s: 1.05, long: true)
  // 社会圆与右侧连线
  ln((447, 150), (700, 150), s: th)
  txt(640, 150, [经济], size: 9.5pt)
  txt(738, 150, [增长], size: 9.5pt)

  // ---------- 市场控制手段 ----------
  txt(135, 225, [市场], size: 9.5pt, anchor: "west")
  txt(195, 225, [由……控制], size: 9.5pt, anchor: "west")
  ln((130, 240), (290, 240), s: th)
  // (i)
  txt(196, 272, [(i) 激励], size: 9pt)
  txt(180, 298, [通过], size: 9pt)
  txt(196, 324, [激励措施], size: 9pt)
  // (ii)
  txt(350, 272, [(ii) 监管], size: 9pt)
  txt(360, 298, [通过], size: 9pt)
  txt(360, 324, [法律], size: 9pt)
  txt(360, 350, [约束], size: 9pt)
  // ...
  txt(505, 272, [⋯], size: 9.5pt)
  txt(505, 298, [通过], size: 9pt)
  txt(505, 324, [禁止的], size: 9pt)
  txt(505, 350, [技术], size: 9pt)
  // (iii)
  txt(655, 272, [(iii) 定价], size: 9pt)
  txt(655, 298, [通过], size: 9pt)
  txt(655, 324, [排放], size: 9pt)
  txt(608, 326, [噪声], size: 9pt)
  txt(752, 324, [税收、], size: 9pt)
  txt(752, 350, [交易], size: 9pt)

  // 向下的控制箭头
  arrow((320, 365), (320, 455), s: lw)
  arrow((505, 365), (505, 455), s: lw)
  arrow((680, 365), (680, 455), s: lw)
  // 左右竖线箭头（原图实测位置与方向：上带 y≈330–363，下带 y≈671–707）
  tri(75, 363, "down", 16); tri(113, 363, "down", 16)
  tri(824, 330, "up", 16); tri(867, 363, "down", 16)
  tri(75, 707, "down", 16); tri(113, 671, "up", 16)
  tri(824, 707, "down", 16); tri(867, 671, "up", 16)
  // 规范（原图为正立竖排两字）
  txt(184, 431, [规], size: 9.5pt)
  txt(184, 452, [范], size: 9.5pt)

  // ---------- 中央系统设计白区 ----------
  draw.rect(P(235, 415), P(732, 765), fill: white, stroke: none)
  // 嵌套虚线方框 S1/S2/S3
  draw.rect(P(408, 448), P(575, 612), fill: none, stroke: dash)
  draw.rect(P(423, 466), P(560, 597), fill: none, stroke: dash)
  draw.rect(P(440, 486), P(545, 582), fill: none, stroke: dash)
  draw.rect(P(440, 508), P(505, 582), fill: rgb("#8c8c8c"), stroke: none)
  draw.rect(P(430, 497), P(518, 595), fill: none, stroke: thin-dash)
  scissors(530, 470)
  txt(578, 606, [$S_3$], size: 9.5pt)
  txt(568, 625, [$S_2$], size: 9.5pt)
  txt(556, 646, [$S_1$], size: 9.5pt)

  // min F 框（min 与下方下标 x 分行排布，避免重叠）
  draw.rect(P(255, 516), P(375, 606), fill: rgb("#f2f2f2"), stroke: th)
  txt(305, 537, [min], size: 10pt)
  txt(305, 557, [$x$], size: 8pt)
  txt(337, 537, [$F$], size: 9.5pt)
  txt(315, 582, [$"s.t." g(x) <= 0$], size: 10pt)
  // F / δg 框
  draw.rect(P(618, 516), P(716, 600), fill: rgb("#f2f2f2"), stroke: th)
  txt(667, 540, [$F$], size: 9.5pt)
  txt(667, 572, [$delta g$], size: 9.5pt)

  // 主体圆圈：供应商（左）、客户（右）
  draw.circle(P(120, 545), radius: 82 * u, fill: white, stroke: lw)
  txt(120, 508, [(1) 供应商], size: 9.5pt)
  person(92, 565, s: 1.05, long: true)
  person(150, 565, s: 1.05)
  draw.circle(P(818, 525), radius: 80 * u, fill: white, stroke: lw)
  txt(818, 488, [(2) 客户], size: 9.5pt)
  person(790, 552, s: 1.05, beard: true)
  person(846, 552, s: 1.05, long: true)

  // 连接箭头与标注
  arrow((200, 545), (255, 545), s: lw)
  txt(222, 530, [$g$], size: 9.5pt)
  txt(392, 548, [$x$], size: 9.5pt)
  arrow((392, 562), (425, 562), s: lw)
  txt(592, 530, [$g$], size: 9.5pt)
  arrow((580, 560), (618, 560), s: lw)
  arrow((716, 558), (755, 558), s: lw)
  // w 竖直输入
  txt(680, 436, [$w$], size: 9.5pt)
  ln((680, 448), (680, 516), s: th)
  // F,δg 反馈回路
  ln((667, 600), (667, 715), s: th)
  ln((667, 715), (312, 715), s: th)
  ln((312, 715), (312, 606), s: th)
  tri(312, 612, "up", 11)
  txt(705, 715, [$F, delta g$], size: 9.5pt)

  // 中央区文字
  txt(420, 662, [竞争性], size: 9.5pt)
  txt(430, 688, [技术经济], size: 9.5pt)
  txt(522, 688, [系统], size: 9.5pt)
  txt(600, 688, [$S_i$], size: 9.5pt)
  txt(290, 752, [可持续], size: 9.5pt)
  txt(478, 752, [系统设计（图1.10）], size: 9.5pt)
  txt(180, 826, [客户的], size: 9.5pt)
  txt(322, 826, [期望], size: 9.5pt)
  txt(655, 850, [用户体验], size: 9.5pt)
  txt(655, 878, [接受决策], size: 9.5pt)
  txt(730, 828, [&], size: 9.5pt)

  // 底部两段文字（虚线框外）
  txt(140, 950, [对需求的不确定预期], size: 9.5pt)
  txt(115, 978, [不确定性], size: 9.5pt)
  txt(218, 978, [源于市场], size: 9.5pt)
  txt(520, 950, [不同客户的], size: 9.5pt)
  txt(520, 978, [控制（激励、监管、为影响定价）], size: 9pt)
})
