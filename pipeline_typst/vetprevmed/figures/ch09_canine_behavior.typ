// =====================================================================
// 图 ch09_canine_behavior —— 评估犬类行为：15 种姿态（左 8 种放松/积极，右 7 种紧张/攻击）
// 原图：ch09_canine_behavior.png（1000 × 3000 px）
// 每格一只酒红剪影犬 + 中文标签 + 拇指标记（绿：良好；红：警示；黄：不确定）
// =====================================================================
#set page(width: 11cm, height: 33cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Source Han Sans SC", "Microsoft YaHei"), lang: "zh", region: "cn")
#import "@preview/cetz:0.5.3": canvas, draw

#let u = 11 / 1000
#let P(x, y) = (x * u, -y * u)

// 配色
#let dog-fill = rgb("#c8385a")
#let dog-line = rgb("#6b0a18")
#let maroon = rgb("#8a1020")
#let green = rgb("#5cb85c")
#let red = rgb("#e03030")
#let amber = rgb("#f0b400")
#let dl = (paint: dog-line, thickness: 1.0pt)

// 单只狗：局部 0..100 × 0..84，映射到 (x1,y1)-(x2,y2)
#let boxdog(x1, y1, x2, y2, draw-fn) = {
  let Q(x, y) = P(x1 + x / 100 * (x2 - x1), y1 + y / 84 * (y2 - y1))
  draw-fn(Q)
}

// ---- 姿态：站立（tail：0 下垂 / 1 上举 / 2 平伸；head：0 平 / 1 高 / 2 低） ----
#let pose-stand(tail: 1, head: 1) = (Q => {
  // 尾巴
  if tail == 1 {
    draw.catmull(Q(24, 30), Q(10, 16), Q(4, 2), Q(8, 0), Q(16, 12), Q(28, 24), close: true, fill: dog-fill, stroke: dl)
  } else if tail == 2 {
    draw.catmull(Q(24, 30), Q(8, 26), Q(0, 24), Q(0, 30), Q(8, 34), Q(26, 38), close: true, fill: dog-fill, stroke: dl)
  } else {
    draw.catmull(Q(24, 30), Q(12, 42), Q(10, 56), Q(14, 58), Q(20, 46), Q(28, 38), close: true, fill: dog-fill, stroke: dl)
  }
  // 四条腿
  draw.catmull(Q(25, 40), Q(21, 56), Q(22, 70), Q(26, 76), Q(34, 74), Q(34, 68), Q(32, 56), Q(36, 42), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(37, 42), Q(36, 58), Q(38, 72), Q(44, 76), Q(50, 72), Q(46, 64), Q(48, 50), Q(48, 42), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(64, 44), Q(62, 58), Q(64, 72), Q(68, 78), Q(76, 74), Q(76, 68), Q(72, 56), Q(76, 42), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(74, 40), Q(74, 56), Q(76, 70), Q(82, 74), Q(90, 70), Q(86, 64), Q(84, 50), Q(84, 38), close: true, fill: dog-fill, stroke: dl)
  // 躯干
  draw.catmull(Q(24, 28), Q(38, 20), Q(60, 18), Q(78, 22), Q(86, 32), Q(82, 44), Q(70, 48), Q(50, 48), Q(34, 44), Q(23, 38), close: true, fill: dog-fill, stroke: dl)
  // 颈 + 头
  if head == 2 {
    // 低头（颈向前下方）
    draw.catmull(Q(74, 30), Q(80, 38), Q(86, 46), Q(94, 48), Q(98, 54), Q(94, 60), Q(86, 58), Q(80, 50), Q(72, 42), Q(70, 36), close: true, fill: dog-fill, stroke: dl)
    draw.line(Q(78, 40), Q(76, 33), Q(84, 38), close: true, fill: dog-fill, stroke: dl)
  } else if head == 1 {
    // 抬头（颈上扬，嘴张开）
    draw.catmull(Q(74, 26), Q(78, 12), Q(84, 4), Q(92, 4), Q(96, 10), Q(98, 16), Q(92, 22), Q(86, 26), Q(80, 34), Q(72, 34), close: true, fill: dog-fill, stroke: dl)
    draw.line(Q(80, 6), Q(82, 0), Q(88, 4), close: true, fill: dog-fill, stroke: dl)
  } else {
    // 平头
    draw.catmull(Q(74, 24), Q(80, 16), Q(86, 14), Q(94, 16), Q(96, 22), Q(92, 28), Q(86, 30), Q(80, 32), Q(74, 34), close: true, fill: dog-fill, stroke: dl)
    draw.line(Q(82, 15), Q(82, 9), Q(88, 14), close: true, fill: dog-fill, stroke: dl)
  }
})

// ---- 姿态：躺卧（放松） ----
#let pose-lie(Q) = {
  draw.catmull(Q(14, 46), Q(4, 50), Q(2, 58), Q(8, 60), Q(18, 54), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(12, 44), Q(38, 38), Q(70, 38), Q(86, 44), Q(92, 54), Q(82, 60), Q(50, 60), Q(22, 58), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(82, 40), Q(92, 36), Q(98, 38), Q(98, 48), Q(92, 52), Q(84, 50), close: true, fill: dog-fill, stroke: dl)
  draw.line(Q(86, 40), Q(84, 34), Q(90, 38), close: true, fill: dog-fill, stroke: dl)
}

// ---- 姿态：玩耍式鞠躬（前低后高，尾上举） ----
#let pose-play(Q) = {
  // 尾巴上举
  draw.catmull(Q(22, 18), Q(10, 10), Q(2, 2), Q(4, 0), Q(14, 6), Q(26, 14), close: true, fill: dog-fill, stroke: dl)
  // 后腿 + 臀部（高）
  draw.catmull(Q(18, 16), Q(30, 10), Q(44, 14), Q(46, 30), Q(38, 44), Q(30, 52), Q(24, 46), Q(22, 32), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(24, 38), Q(22, 54), Q(24, 68), Q(30, 72), Q(36, 68), Q(32, 58), Q(34, 44), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(36, 40), Q(36, 56), Q(40, 70), Q(46, 72), Q(52, 68), Q(48, 58), Q(48, 44), close: true, fill: dog-fill, stroke: dl)
  // 身体前倾（胸低）
  draw.catmull(Q(40, 20), Q(52, 24), Q(66, 34), Q(72, 42), Q(60, 52), Q(46, 44), Q(40, 34), close: true, fill: dog-fill, stroke: dl)
  // 前腿前伸
  draw.catmull(Q(60, 46), Q(66, 58), Q(76, 64), Q(94, 64), Q(96, 58), Q(82, 58), Q(70, 52), Q(66, 44), close: true, fill: dog-fill, stroke: dl)
  // 头（低，张嘴）
  draw.catmull(Q(70, 34), Q(80, 30), Q(90, 32), Q(96, 38), Q(98, 46), Q(90, 48), Q(84, 44), Q(78, 48), Q(70, 42), close: true, fill: dog-fill, stroke: dl)
  draw.line(Q(78, 32), Q(78, 26), Q(84, 32), close: true, fill: dog-fill, stroke: dl)
}

// ---- 姿态：仰躺（快乐） ----
#let pose-roll(Q) = {
  draw.catmull(Q(16, 46), Q(6, 42), Q(2, 30), Q(8, 32), Q(16, 40), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(16, 44), Q(38, 34), Q(70, 34), Q(88, 42), Q(88, 54), Q(68, 58), Q(38, 58), Q(16, 52), close: true, fill: dog-fill, stroke: dl)
  // 四条腿朝天
  draw.catmull(Q(28, 38), Q(22, 20), Q(22, 8), Q(28, 8), Q(32, 20), Q(38, 36), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(42, 36), Q(40, 18), Q(42, 4), Q(48, 4), Q(50, 18), Q(52, 36), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(60, 36), Q(62, 20), Q(66, 8), Q(72, 10), Q(70, 22), Q(70, 38), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(72, 38), Q(78, 24), Q(84, 12), Q(90, 14), Q(86, 26), Q(82, 40), close: true, fill: dog-fill, stroke: dl)
  // 头（右侧）
  draw.catmull(Q(82, 34), Q(92, 30), Q(98, 36), Q(96, 46), Q(88, 48), Q(82, 44), close: true, fill: dog-fill, stroke: dl)
  draw.line(Q(88, 32), Q(86, 26), Q(92, 32), close: true, fill: dog-fill, stroke: dl)
}

// ---- 姿态：潜行/低伏（身体低平，尾平伸，头前伸） ----
#let pose-stalk(Q) = {
  draw.catmull(Q(16, 38), Q(2, 42), Q(0, 48), Q(8, 48), Q(18, 44), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(14, 36), Q(38, 28), Q(64, 32), Q(82, 38), Q(80, 50), Q(48, 52), Q(18, 48), close: true, fill: dog-fill, stroke: dl)
  // 短腿
  draw.catmull(Q(20, 46), Q(18, 58), Q(22, 66), Q(30, 64), Q(30, 58), Q(28, 46), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(34, 48), Q(34, 60), Q(40, 68), Q(48, 66), Q(46, 60), Q(46, 48), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(60, 48), Q(58, 60), Q(62, 68), Q(70, 66), Q(70, 60), Q(70, 48), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(72, 46), Q(72, 58), Q(78, 66), Q(86, 64), Q(84, 58), Q(80, 44), close: true, fill: dog-fill, stroke: dl)
  // 头前伸
  draw.catmull(Q(76, 36), Q(86, 32), Q(96, 36), Q(98, 44), Q(92, 48), Q(84, 46), Q(76, 44), close: true, fill: dog-fill, stroke: dl)
  draw.line(Q(82, 34), Q(78, 28), Q(88, 33), close: true, fill: dog-fill, stroke: dl)
}

// ---- 姿态：低头伏地（退缩） ----
#let pose-withdrawn(Q) = {
  draw.catmull(Q(14, 54), Q(6, 58), Q(8, 64), Q(16, 60), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(12, 52), Q(40, 44), Q(72, 46), Q(88, 52), Q(86, 62), Q(50, 64), Q(18, 62), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(82, 52), Q(92, 52), Q(98, 56), Q(96, 64), Q(86, 64), Q(80, 60), close: true, fill: dog-fill, stroke: dl)
  draw.line(Q(86, 52), Q(82, 46), Q(90, 50), close: true, fill: dog-fill, stroke: dl)
}

// ---- 姿态：顺服（臀部略高、头低、尾夹） ----
#let pose-submissive(Q) = {
  draw.catmull(Q(20, 24), Q(10, 34), Q(10, 48), Q(16, 50), Q(22, 38), Q(26, 28), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(18, 22), Q(32, 14), Q(46, 18), Q(58, 32), Q(62, 44), Q(52, 50), Q(38, 42), Q(22, 38), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(22, 36), Q(18, 54), Q(20, 68), Q(26, 72), Q(34, 68), Q(30, 58), Q(32, 42), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(34, 40), Q(34, 56), Q(38, 70), Q(46, 72), Q(52, 68), Q(46, 58), Q(46, 42), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(58, 38), Q(60, 52), Q(64, 64), Q(70, 66), Q(74, 60), Q(68, 52), Q(64, 38), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(60, 34), Q(68, 40), Q(78, 48), Q(88, 50), Q(94, 54), Q(90, 60), Q(80, 58), Q(72, 52), Q(62, 44), close: true, fill: dog-fill, stroke: dl)
  draw.line(Q(70, 42), Q(66, 36), Q(76, 42), close: true, fill: dog-fill, stroke: dl)
}

// ---- 姿态：恐惧（身体低伏、尾夹、头低） ----
#let pose-scared(Q) = {
  draw.catmull(Q(18, 46), Q(8, 54), Q(10, 62), Q(18, 60), Q(22, 52), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(16, 44), Q(40, 38), Q(70, 42), Q(84, 48), Q(82, 58), Q(48, 60), Q(20, 56), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(20, 54), Q(18, 64), Q(22, 72), Q(30, 70), Q(28, 62), Q(28, 54), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(34, 56), Q(34, 66), Q(40, 72), Q(46, 70), Q(44, 64), Q(44, 56), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(64, 56), Q(64, 66), Q(68, 72), Q(74, 70), Q(72, 64), Q(72, 54), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(76, 46), Q(84, 44), Q(94, 48), Q(94, 56), Q(86, 58), Q(78, 54), close: true, fill: dog-fill, stroke: dl)
  draw.line(Q(84, 46), Q(80, 40), Q(90, 45), close: true, fill: dog-fill, stroke: dl)
}

// ---- 姿态：前爪抬起/不确定（站立，尾下垂，头平） ----
#let pose-uncertain(Q) = {
  draw.catmull(Q(24, 30), Q(14, 40), Q(10, 54), Q(14, 56), Q(22, 44), Q(28, 36), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(25, 40), Q(21, 56), Q(22, 70), Q(26, 76), Q(34, 74), Q(34, 68), Q(32, 56), Q(36, 42), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(37, 42), Q(36, 58), Q(38, 72), Q(44, 76), Q(50, 72), Q(46, 64), Q(48, 50), Q(48, 42), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(64, 44), Q(62, 56), Q(60, 66), Q(64, 70), Q(72, 68), Q(72, 62), Q(72, 54), Q(76, 42), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(74, 40), Q(74, 56), Q(76, 70), Q(82, 74), Q(90, 70), Q(86, 64), Q(84, 50), Q(84, 38), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(24, 28), Q(38, 20), Q(60, 18), Q(78, 22), Q(86, 32), Q(82, 44), Q(70, 48), Q(50, 48), Q(34, 44), Q(23, 38), close: true, fill: dog-fill, stroke: dl)
  draw.catmull(Q(74, 24), Q(80, 16), Q(86, 14), Q(94, 16), Q(96, 22), Q(92, 28), Q(86, 30), Q(80, 32), Q(74, 34), close: true, fill: dog-fill, stroke: dl)
  draw.line(Q(82, 15), Q(82, 9), Q(88, 14), close: true, fill: dog-fill, stroke: dl)
}

// ---- 拇指圆圈标记：cx,cy 圆心，col 颜色（绿/红/黄） ----
#let thumb(cx, cy, col) = {
  draw.circle(P(cx, cy), radius: 50 * u, fill: white, stroke: (paint: col, thickness: 2.4pt))
  // 手掌
  draw.rect(P(cx - 8, cy - 2), P(cx + 18, cy + 24), radius: 6 * u, fill: col, stroke: none)
  // 拇指（向上）
  draw.rect(P(cx - 20, cy - 26), P(cx - 4, cy + 2), radius: 6 * u, fill: col, stroke: none)
  // 袖口
  draw.rect(P(cx + 22, cy - 2), P(cx + 32, cy + 22), radius: 5 * u, fill: col, stroke: none)
  // 袖口白缝
  draw.line(P(cx + 22, cy + 10), P(cx + 32, cy + 10), stroke: (paint: white, thickness: 1.8pt))
}

// 标签文字（支持 "#linebreak()" 分行）
#let lab(x, y, s) = {
  let parts = s.split("#linebreak()")
  let c = [#parts.at(0)]
  for p in parts.slice(1) {
    c = [#c#linebreak()#p]
  }
  draw.content(P(x, y), anchor: "center", text(size: 10.6pt, weight: "bold", fill: maroon)[#c])
}

#context canvas({
  // 白色满幅底板
  draw.rect(P(0, 0), P(1000, 3000), fill: white, stroke: none)

  // 标题
  draw.content(P(505, 170), anchor: "center", text(size: 18.5pt, weight: "bold", fill: maroon)[评估犬类行为])

  // ============ 左列 8 种（良好/放松） ============
  // 1 放松（躺卧）
  boxdog(115, 320, 371, 434, pose-lie)
  lab(245, 482, "放松")
  thumb(405, 392, green)
  // 2 放松（站立）
  boxdog(124, 614, 371, 839, pose-stand(tail: 0, head: 0))
  lab(245, 894, "放松")
  thumb(405, 690, green)
  // 3 兴奋
  boxdog(126, 965, 376, 1174, pose-stand(tail: 1, head: 1))
  lab(245, 1230, "兴奋")
  thumb(405, 1040, green)
  // 4 玩耍
  boxdog(115, 1337, 359, 1556, pose-play)
  lab(245, 1610, "玩耍")
  thumb(405, 1410, green)
  // 5 快乐
  boxdog(110, 1744, 358, 1868, pose-roll)
  lab(245, 1922, "快乐")
  thumb(405, 1800, green)
  // 6 警觉
  boxdog(116, 2010, 358, 2226, pose-stand(tail: 2, head: 1))
  lab(245, 2278, "警觉")
  thumb(405, 2080, green)
  // 7 潜行
  boxdog(86, 2362, 399, 2497, pose-stalk)
  lab(245, 2552, "潜行")
  thumb(440, 2430, green)
  // 8 顺从
  boxdog(113, 2669, 367, 2833, pose-submissive)
  lab(245, 2888, "顺从")
  thumb(405, 2730, green)

  // ============ 右列 7 种（警示/攻击） ============
  // 1 害怕
  boxdog(599, 341, 840, 502, pose-scared)
  lab(720, 558, "害怕")
  thumb(860, 492, red)
  // 2 领地意识与攻击性
  boxdog(626, 686, 836, 924, pose-stand(tail: 1, head: 1))
  lab(720, 978, "领地意识#linebreak()与攻击性")
  thumb(838, 858, red)
  // 3 恐惧与攻击性
  boxdog(602, 1127, 841, 1277, pose-scared)
  lab(720, 1345, "恐惧与#linebreak()攻击性")
  thumb(874, 1250, red)
  // 4 愤怒与攻击性
  boxdog(607, 1488, 842, 1701, pose-play)
  lab(720, 1770, "愤怒与#linebreak()攻击性")
  thumb(858, 1660, red)
  // 5 退缩
  boxdog(559, 1948, 812, 2076, pose-withdrawn)
  lab(720, 2130, "退缩")
  thumb(860, 2100, amber)
  // 6 不确定
  boxdog(623, 2272, 825, 2492, pose-uncertain)
  lab(720, 2550, "不确定")
  thumb(858, 2420, amber)
  // 7 焦虑
  boxdog(591, 2650, 846, 2828, pose-stand(tail: 0, head: 2))
  lab(720, 2890, "焦虑")
  thumb(880, 2820, amber)
})
