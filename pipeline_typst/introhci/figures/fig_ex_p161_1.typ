// ============================================================
// 练习题图(p161 第 1 题)-- 小组任务聊天室界面截图
// 左侧主聊天窗:标题(Round 2: Group Task!)+倒计时、Members 列表(紫色)、
// Pinned Resources 黄色横幅、helperBot 提示与成员对话气泡、输入框;
// 右侧:投票面板弹出框(Yes 66% / No 33%)。
// 原图:figures/fig_ex_p161_1.png(1538×739 px);坐标系沿用原图像素(y 向下)
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1538
#let H = 739
#let wcm = 16
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#let ink = rgb("#1a1a1a")
#let purple = rgb("#d7b3e0")
#let yellow = rgb("#f7efbf")
#let teal = rgb("#2b8a7e")
#let sans = ("Arial", "Liberation Sans", "Noto Sans SC")
#set page(width: wcm * 1cm, height: wcm * H / W * 1cm, margin: 0pt)
#set text(font: sans, lang: "en", size: 9pt)

#let L(pts, th: 1.4pt, paint: ink, fill: none, close: false) = {
  draw.line(..pts.map(((x, y)) => P(x, y)), stroke: (paint: paint, thickness: th),
    fill: fill, close: close)
}
// 圆角矩形
#let R(x0, y0, x1, y1, r: 10, fill: white, th: 1.4pt, paint: ink) = {
  draw.rect(P(x0, y0), P(x1, y1), radius: r * u, fill: fill,
    stroke: (paint: paint, thickness: th))
}
// 文本(默认左对齐)
#let T(x, y, body, size: 9pt, fill: ink, bold: false, anchor: "west", font: sans) = {
  draw.content(P(x, y), anchor: anchor,
    text(font: font, size: size, fill: fill, weight: if bold { "bold" } else { "regular" }, body))
}
// 链接文字(青绿色下划线)
#let link(x, y, body, size: 7.5pt, anchor: "west") = {
  draw.content(P(x, y), anchor: anchor,
    text(font: sans, size: size, fill: teal, body))
  let w = if anchor == "center" { 250 } else { 250 }
  L(((x - (if anchor == "center" { w / 2 } else { 0 }), y + 7),
     (x + (if anchor == "center" { w / 2 } else { w }), y + 7)), th: 0.7pt, paint: teal)
}

// ---------- 头像(动物/机器人) ----------
// helperBot 圆头像
#let avatar-bot(cx, cy, r: 22) = {
  draw.circle(P(cx, cy), radius: r * u, fill: rgb("#1f9d6b"), stroke: none)
  draw.rect(P(cx - 13, cy - 8), P(cx + 13, cy + 10), radius: 3 * u,
    fill: rgb("#5b7fa6"), stroke: (paint: white, thickness: 1.5pt))
  draw.circle(P(cx - 5, cy + 1), radius: 2.2 * u, fill: white, stroke: none)
  draw.circle(P(cx + 5, cy + 1), radius: 2.2 * u, fill: white, stroke: none)
  draw.line(P(cx, cy - 8), P(cx, cy - 14), stroke: (paint: white, thickness: 1.5pt))
}
// rabbit 圆头像
#let avatar-rabbit(cx, cy, r: 22) = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: rgb("#2a8a6a"), thickness: 2.2pt))
  // 身体
  draw.circle(P(cx + 1, cy + 5), radius: 11 * u, fill: rgb("#5a5a5a"), stroke: none)
  // 长耳
  L(((cx - 8, cy - 4), (cx - 12, cy - 18), (cx - 6, cy - 16), (cx - 2, cy - 4)),
    fill: rgb("#5a5a5a"), th: 0pt, close: true)
  L(((cx + 2, cy - 6), (cx + 5, cy - 18), (cx + 10, cy - 14), (cx + 7, cy - 3)),
    fill: rgb("#5a5a5a"), th: 0pt, close: true)
  draw.circle(P(cx + 6, cy + 3), radius: 2 * u, fill: white, stroke: none)
}
// easy 泛用动物头像(色块与耳朵/颈)
#let avatar-animal(cx, cy, r: 22, body: rgb("#e08a2e"), kind: "horse") = {
  draw.circle(P(cx, cy), radius: r * u, fill: white, stroke: (paint: rgb("#2a8a6a"), thickness: 2.2pt))
  if kind == "horse" {
    draw.rect(P(cx - 13, cy - 2), P(cx + 2, cy + 9), radius: 3 * u, fill: body, stroke: none)
    L(((cx + 2, cy + 2), (cx + 10, cy - 10), (cx + 16, cy - 8), (cx + 15, cy - 1),
       (cx + 9, cy + 1)), fill: body, th: 0pt, close: true)
    // 鬃毛与腿
    L(((cx + 4, cy - 8), (cx + 12, cy - 14), (cx + 10, cy - 6)), fill: rgb("#7a4518"), th: 0pt, close: true)
    for dx in (-11, -5, 1) {
      L(((cx + dx, cy + 8), (cx + dx, cy + 18)), th: 2.0pt, paint: body)
    }
    draw.circle(P(cx + 12, cy - 6), radius: 1.4 * u, fill: ink, stroke: none)
  } else {
    // giraffe: 长颈
    L(((cx - 3, cy + 10), (cx - 2, cy - 12), (cx + 4, cy - 18), (cx + 9, cy - 15),
       (cx + 6, cy - 6), (cx + 5, cy + 10)), fill: body, th: 0pt, close: true)
    for (dx, dy) in ((0, -6), (3, -1), (-2, 2), (1, 6)) {
      draw.circle(P(cx + dx, cy + dy), radius: 1.8 * u, fill: rgb("#9a6a1e"), stroke: none)
    }
    draw.circle(P(cx + 5, cy - 14), radius: 1.3 * u, fill: ink, stroke: none)
    L(((cx + 2, cy - 18), (cx + 1, cy - 23)), th: 1.4pt, paint: body)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 主聊天窗 =================
  draw.rect(P(8, 8), P(1010, 730), fill: white, stroke: (paint: ink, thickness: 4.5pt))
  // 标题与倒计时
  T(45, 56, [Round 2: Group Task! Please complete this task with your team.], size: 8.8pt, bold: true)
  T(45, 98, [Time Left: 6:49], size: 8.8pt, bold: true)

  // ---------- 左侧 Members 栏 ----------
  draw.rect(P(14, 142), P(220, 722), fill: purple, stroke: none)
  draw.rect(P(14, 142), P(220, 180), fill: rgb("#d4d4d4"), stroke: none)
  T(28, 162, [Members], size: 6.8pt, bold: true)
  let members = ("smallRabbit (you)", "conventionalHorse", "newGorilla",
                 "inspiredRhino", "delightedGiraffe")
  for (i, m) in members.enumerate() {
    T(28, 206 + i * 24, m, size: 5.8pt, fill: rgb("#333333"))
  }

  // ---------- Pinned Resources 横幅 ----------
  R(243, 152, 950, 258, r: 8, fill: yellow, th: 0.8pt, paint: rgb("#e6dc9a"))
  T(265, 178, [Pinned Resources], size: 7.0pt, bold: true)
  link(570, 204, [Click to review the case you read.], size: 6.4pt, anchor: "center")
  link(570, 230, [Click to review the jury instructions.], size: 6.4pt, anchor: "center")
  T(915, 176, [Collapse (-)], size: 6.2pt, fill: rgb("#888888"), anchor: "east")

  // ---------- helperBot 消息 ----------
  T(265, 282, [helperBot], size: 6.2pt, fill: rgb("#444444"))
  avatar-bot(282, 326, r: 22)
  R(306, 292, 872, 398, r: 12, fill: rgb("#ececec"), th: 0)
  T(320, 318, [Please think about the scenario you just read. If you have teammates,], size: 5.6pt)
  T(320, 344, [discuss and try to come to agreement! If you are by yourself, write], size: 5.6pt)
  T(320, 370, [out your thoughts.], size: 5.6pt)

  // ---------- 自己发送的消息(右侧绿色气泡) ----------
  R(710, 412, 862, 464, r: 14, fill: rgb("#cfe8b8"), th: 0)
  T(730, 438, [Hi everyone!], size: 6.4pt)
  avatar-rabbit(896, 438, r: 22)

  // ---------- conventionalHorse ----------
  T(265, 486, [conventionalHorse], size: 6.2pt, fill: rgb("#444444"))
  avatar-animal(282, 528, r: 22, body: rgb("#e08a2e"), kind: "horse")
  R(316, 504, 408, 554, r: 12, fill: rgb("#ececec"), th: 0)
  T(334, 530, [Hey], size: 6.4pt)

  // ---------- delightedGiraffe ----------
  T(265, 580, [delightedGiraffe], size: 6.2pt, fill: rgb("#444444"))
  avatar-animal(282, 622, r: 22, body: rgb("#f0c23a"), kind: "giraffe")
  R(316, 596, 552, 646, r: 12, fill: rgb("#ececec"), th: 0)
  T(334, 622, [So what do you all think?], size: 6.4pt)

  // ---------- 输入框 ----------
  R(245, 660, 956, 702, r: 18, fill: rgb("#eeeeee"), th: 0)
  T(266, 682, [Type a message...], size: 6.4pt, fill: rgb("#999999"))

  // ================= 右侧投票面板(弹出) =================
  draw.rect(P(1018, 158), P(1524, 322), fill: white, stroke: (paint: ink, thickness: 3.6pt))
  draw.rect(P(1022, 182), P(1520, 318), fill: yellow, stroke: none)
  T(1038, 192, [Pinned Resources], size: 5.8pt, bold: true)
  T(1494, 190, [Collapse (-)], size: 5.0pt, fill: rgb("#888888"), anchor: "east")
  // 链接(小)
  draw.content(P(1205, 206), anchor: "center",
    text(font: sans, size: 4.8pt, fill: teal)[Click to review the case you read.])
  L(((1140, 214), (1380, 214)), th: 0.4pt, paint: teal)
  draw.content(P(1205, 222), anchor: "center",
    text(font: sans, size: 4.8pt, fill: teal)[Click to review the jury instructions.])
  L(((1140, 230), (1380, 230)), th: 0.4pt, paint: teal)
  T(1038, 240, [It’s Time to Vote!], size: 6.8pt, bold: true)
  T(1038, 260, [Is this person the ‘asshole’?], size: 5.6pt)
  // 投票按钮
  R(1145, 278, 1272, 306, r: 8, fill: rgb("#b0b0b0"), th: 0)
  T(1208, 292, [Yes (66%)], size: 5.4pt, bold: true, anchor: "center")
  R(1285, 278, 1412, 306, r: 8, fill: rgb("#b5dfb0"), th: 0)
  T(1348, 292, [No (33%)], size: 5.4pt, bold: true, anchor: "center")
}, length: 1cm)
