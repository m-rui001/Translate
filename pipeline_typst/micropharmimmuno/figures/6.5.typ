// =====================================================================
// 图 6.5 —— 鼠疫(plague)的传播循环：
//   森林型(野生啮齿动物-跳蚤)循环、城市型(鼠-跳蚤)循环、人间肺鼠疫传播；
//   传播途径：蚤(棕)、空气(青)、食肉(品红)、远距离运输(蓝)
// 原图：6.5.jpg（937×695）；动物/交通工具为矢量示意插图
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 937
#let H = 695
#let k = kit(W, H, wcm: 14.0)
#let (P, circle, curve, pl, txt) = (k.P, k.circle, k.curve, k.pl, k.txt)
#set page(width: 14.0cm, height: H * k.u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.4pt, lang: "zh")

#let flea = rgb("#c05838")
#let flead = rgb("#7a2e16")
#let air = rgb("#4ab0d0")
#let meat = rgb("#d840a0")
#let far = rgb("#5878c0")
#let ratc = rgb("#8a8a8a")
#let ratd = rgb("#4a4a4a")
#let ratl = rgb("#b8b8b8")
#let hairt = rgb("#e8c890")
#let haird = rgb("#b89050")
#let skin = rgb("#f0c8a0")
#let skind = rgb("#c09060")
#let shiph = rgb("#3a4868")

// 箭线（带三角箭头）
#let arrow(pts, col, t: 4.6pt, scale: 1.6) = {
  for i in range(pts.len() - 2) {
    draw.line(P(pts.at(i).at(0), pts.at(i).at(1)), P(pts.at(i + 1).at(0), pts.at(i + 1).at(1)), stroke: st(col, t))
  }
  let a = pts.at(pts.len() - 2)
  let b = pts.at(pts.len() - 1)
  draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(col, t), mark: (end: "triangle", fill: col, scale: scale))
}
// 双向蓝箭头（远距离运输）
#let biarrow(x0, x1, y, col: far, t: 4.6pt) = {
  draw.line(P(x0, y), P(x1, y), stroke: st(col, t), mark: (start: "triangle", end: "triangle", fill: col, scale: 1.5))
}

// 跳蚤（侧视，橙褐色小椭圆 + 腿）
#let fleaic(cx, cy, s: 1) = {
  // 身体（侧扁椭圆）
  curve(((cx - 16 * s, cy), (cx - 10 * s, cy - 10 * s), (cx + 6 * s, cy - 12 * s), (cx + 16 * s, cy - 4 * s),
         (cx + 12 * s, cy + 8 * s), (cx - 4 * s, cy + 10 * s), (cx - 14 * s, cy + 6 * s)),
        fill: flea, stroke: st(flead, 1.4pt * s), close: true)
  // 腿
  for (dx0, dy0, dx1, dy1) in ((-10, 2, -22, 12), (-4, 6, -12, 16), (6, 6, 2, 18), (12, 2, 22, 12)) {
    draw.line(P(cx + dx0 * s, cy + dy0 * s), P(cx + dx1 * s, cy + dy1 * s), stroke: st(flead, 2pt * s))
  }
  // 头/眼
  circle(cx - 15 * s, cy - 4 * s, 4.5 * s, fill: flead, stroke: none)
  // 背部亮线
  curve(((cx - 8 * s, cy - 7 * s), (cx + 4 * s, cy - 8 * s)), stroke: st(rgb("#e89270"), 2 * s))
}

// 鼠（侧视，面朝右）
#let ratic(cx, cy, s: 1) = {
  // 尾
  curve(((cx - 26 * s, cy + 2 * s), (cx - 50 * s, cy - 8 * s), (cx - 66 * s, cy + 8 * s)), stroke: st(ratd, 3 * s))
  // 身体
  curve(((cx - 28 * s, cy + 6 * s), (cx - 24 * s, cy - 12 * s), (cx - 4 * s, cy - 20 * s), (cx + 16 * s, cy - 14 * s),
         (cx + 28 * s, cy), (cx + 22 * s, cy + 14 * s), (cx - 4 * s, cy + 18 * s), (cx - 24 * s, cy + 14 * s)),
        fill: ratc, stroke: st(ratd, 1.4pt * s), close: true)
  // 腹浅色
  curve(((cx - 18 * s, cy + 10 * s), (cx, cy + 14 * s), (cx + 16 * s, cy + 8 * s)), stroke: st(ratl, 5 * s))
  // 头（右侧）
  curve(((cx + 18 * s, cy - 12 * s), (cx + 34 * s, cy - 10 * s), (cx + 42 * s, cy - 2 * s), (cx + 36 * s, cy + 6 * s),
         (cx + 20 * s, cy + 6 * s)),
        fill: ratc, stroke: st(ratd, 1.4pt * s), close: true)
  // 耳
  circle(cx + 22 * s, cy - 14 * s, 7 * s, fill: ratc, stroke: st(ratd, 1.3pt * s))
  circle(cx + 22 * s, cy - 14 * s, 4 * s, fill: ratl, stroke: none)
  // 眼、鼻、须
  circle(cx + 32 * s, cy - 5 * s, 2 * s, fill: ink, stroke: none)
  circle(cx + 41 * s, cy, 1.8 * s, fill: ink, stroke: none)
  draw.line(P(cx + 40 * s, cy + 2 * s), P(cx + 50 * s, cy + 4 * s), stroke: st(ratd, 0.9pt * s))
  // 足
  for fx in (-14, 10) {
    draw.line(P(cx + fx * s, cy + 14 * s), P(cx + (fx + 2) * s, cy + 22 * s), stroke: st(ratd, 2.6pt * s))
  }
}

// 松鼠（坐姿，面朝左；大尾巴在右）
#let squirrel(cx, cy, s: 1) = {
  // 大尾巴（弯向右上）
  curve(((cx + 18 * s, cy + 6 * s), (cx + 42 * s, cy + 2 * s), (cx + 50 * s, cy - 22 * s), (cx + 40 * s, cy - 40 * s),
         (cx + 26 * s, cy - 34 * s), (cx + 28 * s, cy - 16 * s), (cx + 16 * s, cy - 6 * s)),
        fill: rgb("#6a5a4a"), stroke: st(rgb("#3a2e22"), 1.4pt * s), close: true)
  // 身体
  curve(((cx - 14 * s, cy + 18 * s), (cx - 16 * s, cy - 2 * s), (cx - 4 * s, cy - 18 * s), (cx + 14 * s, cy - 18 * s),
         (cx + 22 * s, cy - 2 * s), (cx + 18 * s, cy + 18 * s)),
        fill: rgb("#8a7a66"), stroke: st(rgb("#3a2e22"), 1.4pt * s), close: true)
  // 头（左上）
  curve(((cx - 6 * s, cy - 20 * s), (cx - 16 * s, cy - 32 * s), (cx - 30 * s, cy - 32 * s), (cx - 36 * s, cy - 22 * s),
         (cx - 30 * s, cy - 10 * s), (cx - 14 * s, cy - 8 * s)),
        fill: rgb("#9a8a76"), stroke: st(rgb("#3a2e22"), 1.4pt * s), close: true)
  // 耳
  circle(cx - 22 * s, cy - 34 * s, 6 * s, fill: rgb("#8a7a66"), stroke: st(rgb("#3a2e22"), 1.3pt * s))
  // 眼
  circle(cx - 26 * s, cy - 23 * s, 2.2 * s, fill: ink, stroke: none)
  // 前爪
  draw.line(P(cx - 14 * s, cy + 2 * s), P(cx - 22 * s, cy + 10 * s), stroke: st(rgb("#3a2e22"), 3 * s))
  // 腹浅色
  curve(((cx - 6 * s, cy - 4 * s), (cx + 2 * s, cy + 8 * s), (cx + 4 * s, cy + 16 * s)), stroke: st(rgb("#c8b8a0"), 6 * s))
}

// 鹰（展翅飞翔，褐色）
#let hawk(cx, cy, s: 1) = {
  // 左翼（向左下展开，羽尖分叉）
  curve(((cx - 6 * s, cy - 6 * s), (cx - 26 * s, cy - 22 * s), (cx - 52 * s, cy - 24 * s), (cx - 74 * s, cy - 16 * s),
         (cx - 56 * s, cy - 6 * s), (cx - 66 * s, cy + 2 * s), (cx - 44 * s, cy + 2 * s), (cx - 48 * s, cy + 12 * s),
         (cx - 26 * s, cy + 8 * s), (cx - 8 * s, cy + 6 * s)),
        fill: rgb("#6a5644"), stroke: st(rgb("#3a2e22"), 1.4pt * s), close: true)
  // 右翼（向右上展开）
  curve(((cx + 4 * s, cy - 6 * s), (cx + 22 * s, cy - 24 * s), (cx + 44 * s, cy - 32 * s), (cx + 64 * s, cy - 26 * s),
         (cx + 48 * s, cy - 14 * s), (cx + 56 * s, cy - 6 * s), (cx + 38 * s, cy - 4 * s), (cx + 46 * s, cy + 6 * s),
         (cx + 24 * s, cy + 4 * s), (cx + 8 * s, cy + 4 * s)),
        fill: rgb("#7a6650"), stroke: st(rgb("#3a2e22"), 1.4pt * s), close: true)
  // 身体
  curve(((cx - 12 * s, cy), (cx - 4 * s, cy - 10 * s), (cx + 10 * s, cy - 8 * s), (cx + 16 * s, cy + 2 * s),
         (cx + 8 * s, cy + 10 * s), (cx - 6 * s, cy + 8 * s)),
        fill: rgb("#8a7458"), stroke: st(rgb("#3a2e22"), 1.4pt * s), close: true)
  // 头（左上）与钩喙
  circle(cx - 12 * s, cy - 10 * s, 7 * s, fill: rgb("#e8dcc8"), stroke: st(rgb("#3a2e22"), 1.3pt * s))
  curve(((cx - 18 * s, cy - 10 * s), (cx - 26 * s, cy - 8 * s), (cx - 20 * s, cy - 4 * s)), stroke: st(rgb("#d8a030"), 3 * s))
  // 尾（向下）
  pl(((cx - 6 * s, cy + 8 * s), (cx - 2 * s, cy + 22 * s), (cx + 4 * s, cy + 20 * s), (cx + 6 * s, cy + 8 * s)),
     fill: rgb("#6a5644"), stroke: st(rgb("#3a2e22"), 1.2pt * s), close: true)
}

// 乌鸦（黑色，立姿，面朝右）
#let crow(cx, cy, s: 1) = {
  // 腿
  for lx in (-2, 6) {
    draw.line(P(cx + lx * s, cy + 12 * s), P(cx + lx * s, cy + 26 * s), stroke: st(rgb("#2a2a2a"), 2.2 * s))
    draw.line(P(cx + (lx - 4) * s, cy + 26 * s), P(cx + (lx + 6) * s, cy + 27 * s), stroke: st(rgb("#2a2a2a"), 2 * s))
  }
  // 尾（向左下）
  pl(((cx - 14 * s, cy + 4 * s), (cx - 44 * s, cy + 16 * s), (cx - 38 * s, cy + 22 * s), (cx - 10 * s, cy + 12 * s)),
     fill: rgb("#1e1e1e"), stroke: st(rgb("#0a0a0a"), 1.4pt * s), close: true)
  // 身体
  curve(((cx - 20 * s, cy + 6 * s), (cx - 12 * s, cy - 12 * s), (cx + 6 * s, cy - 18 * s), (cx + 20 * s, cy - 6 * s),
         (cx + 18 * s, cy + 10 * s), (cx, cy + 16 * s), (cx - 16 * s, cy + 14 * s)),
        fill: rgb("#222222"), stroke: st(rgb("#0a0a0a"), 1.4pt * s), close: true)
  // 头（右上）
  circle(cx + 16 * s, cy - 18 * s, 10 * s, fill: rgb("#222222"), stroke: st(rgb("#0a0a0a"), 1.3pt * s))
  // 喙（黄色）
  pl(((cx + 24 * s, cy - 22 * s), (cx + 42 * s, cy - 16 * s), (cx + 24 * s, cy - 12 * s)),
     fill: rgb("#e8c030"), stroke: st(rgb("#9a7a10"), 1.2pt * s), close: true)
  // 翅高光
  curve(((cx - 10 * s, cy - 6 * s), (cx + 2 * s, cy - 2 * s), (cx + 10 * s, cy + 6 * s)), stroke: st(rgb("#4a4a4a"), 3 * s))
  // 眼
  circle(cx + 19 * s, cy - 20 * s, 1.8 * s, fill: rgb("#e8e8e8"), stroke: none)
}

// 猫（坐姿，面朝左；浅色身体 + 深色脸/耳）
#let cat(cx, cy, s: 1) = {
  // 尾（向左下弯曲）
  curve(((cx + 22 * s, cy + 14 * s), (cx + 40 * s, cy + 8 * s), (cx + 46 * s, cy - 10 * s), (cx + 36 * s, cy - 18 * s)),
        stroke: st(rgb("#e8d8c0"), 7 * s))
  curve(((cx + 22 * s, cy + 14 * s), (cx + 40 * s, cy + 8 * s), (cx + 46 * s, cy - 10 * s), (cx + 36 * s, cy - 18 * s)),
        stroke: st(rgb("#8a7a68"), 3 * s))
  // 身体
  curve(((cx - 16 * s, cy + 36 * s), (cx - 18 * s, cy + 8 * s), (cx - 8 * s, cy - 10 * s), (cx + 14 * s, cy - 8 * s),
         (cx + 22 * s, cy + 10 * s), (cx + 20 * s, cy + 36 * s)),
        fill: rgb("#f0e4cc"), stroke: st(rgb("#a89878"), 1.4pt * s), close: true)
  // 头（左上，深色面罩）
  circle(cx - 12 * s, cy - 22 * s, 14 * s, fill: rgb("#f4ead8"), stroke: st(rgb("#a89878"), 1.3pt * s))
  // 面罩（深色）
  curve(((cx - 24 * s, cy - 26 * s), (cx - 14 * s, cy - 32 * s), (cx - 2 * s, cy - 24 * s), (cx - 8 * s, cy - 10 * s),
         (cx - 20 * s, cy - 12 * s)),
        fill: rgb("#4a3e36"), stroke: none, close: true)
  // 耳（两只）
  pl(((cx - 24 * s, cy - 32 * s), (cx - 22 * s, cy - 46 * s), (cx - 12 * s, cy - 36 * s)),
     fill: rgb("#4a3e36"), stroke: st(rgb("#2a221e"), 1.2pt * s), close: true)
  pl(((cx - 4 * s, cy - 34 * s), (cx + 2 * s, cy - 46 * s), (cx + 2 * s, cy - 30 * s)),
     fill: rgb("#4a3e36"), stroke: st(rgb("#2a221e"), 1.2pt * s), close: true)
  // 眼、鼻
  circle(cx - 17 * s, cy - 23 * s, 2.4 * s, fill: rgb("#e8d060"), stroke: none)
  circle(cx - 8 * s, cy - 21 * s, 2.4 * s, fill: rgb("#e8d060"), stroke: none)
  circle(cx - 13 * s, cy - 15 * s, 2 * s, fill: rgb("#e89090"), stroke: none)
  // 前腿
  curve(((cx - 12 * s, cy + 12 * s), (cx - 16 * s, cy + 34 * s)), stroke: st(rgb("#e8dcc0"), 5 * s))
  curve(((cx - 12 * s, cy + 12 * s), (cx - 16 * s, cy + 34 * s)), stroke: st(rgb("#b8a888"), 1.6 * s))
}

// 人（男子立姿，正面，肤色）
#let human(cx, cy, s: 1) = {
  // 头
  circle(cx, cy - 78 * s, 15 * s, fill: skin, stroke: st(skind, 1.4pt * s))
  // 头发
  curve(((cx - 15 * s, cy - 82 * s), (cx - 12 * s, cy - 96 * s), (cx, cy - 100 * s), (cx + 12 * s, cy - 96 * s),
         (cx + 15 * s, cy - 82 * s), (cx + 8 * s, cy - 88 * s), (cx - 8 * s, cy - 88 * s)),
        fill: rgb("#6a4a30"), stroke: none, close: true)
  // 颈
  draw.rect(P(cx - 6 * s, cy - 64 * s), P(cx + 6 * s, cy - 52 * s), fill: skin, stroke: st(skind, 1.2pt * s))
  // 躯干
  curve(((cx - 22 * s, cy - 52 * s), (cx - 16 * s, cy - 32 * s), (cx - 12 * s, cy + 6 * s), (cx + 12 * s, cy + 6 * s),
         (cx + 16 * s, cy - 32 * s), (cx + 22 * s, cy - 52 * s), (cx + 8 * s, cy - 56 * s), (cx - 8 * s, cy - 56 * s)),
        fill: skin, stroke: st(skind, 1.4pt * s), close: true)
  // 手臂（自然下垂，左手略外展）
  curve(((cx - 20 * s, cy - 46 * s), (cx - 32 * s, cy - 18 * s), (cx - 38 * s, cy + 12 * s)), stroke: st(skind, 8 * s))
  curve(((cx - 20 * s, cy - 46 * s), (cx - 32 * s, cy - 18 * s), (cx - 38 * s, cy + 12 * s)), stroke: st(skin, 5.4 * s))
  curve(((cx + 20 * s, cy - 46 * s), (cx + 30 * s, cy - 16 * s), (cx + 30 * s, cy + 12 * s)), stroke: st(skind, 8 * s))
  curve(((cx + 20 * s, cy - 46 * s), (cx + 30 * s, cy - 16 * s), (cx + 30 * s, cy + 12 * s)), stroke: st(skin, 5.4 * s))
  // 手
  circle(cx - 39 * s, cy + 14 * s, 5 * s, fill: skin, stroke: st(skind, 1.2pt * s))
  circle(cx + 30 * s, cy + 14 * s, 5 * s, fill: skin, stroke: st(skind, 1.2pt * s))
  // 腿
  curve(((cx - 8 * s, cy + 6 * s), (cx - 12 * s, cy + 40 * s), (cx - 10 * s, cy + 74 * s)), stroke: st(skind, 9 * s))
  curve(((cx - 8 * s, cy + 6 * s), (cx - 12 * s, cy + 40 * s), (cx - 10 * s, cy + 74 * s)), stroke: st(skin, 6.4 * s))
  curve(((cx + 8 * s, cy + 6 * s), (cx + 10 * s, cy + 40 * s), (cx + 12 * s, cy + 74 * s)), stroke: st(skind, 9 * s))
  curve(((cx + 8 * s, cy + 6 * s), (cx + 10 * s, cy + 40 * s), (cx + 12 * s, cy + 74 * s)), stroke: st(skin, 6.4 * s))
  // 脚
  draw.line(P(cx - 14 * s, cy + 78 * s), P(cx - 4 * s, cy + 78 * s), stroke: st(skind, 5 * s))
  draw.line(P(cx + 8 * s, cy + 78 * s), P(cx + 18 * s, cy + 78 * s), stroke: st(skind, 5 * s))
  // 面部五官（简）
  circle(cx - 5 * s, cy - 80 * s, 1.6 * s, fill: ink, stroke: none)
  circle(cx + 5 * s, cy - 80 * s, 1.6 * s, fill: ink, stroke: none)
  draw.line(P(cx - 4 * s, cy - 70 * s), P(cx + 4 * s, cy - 70 * s), stroke: st(skind, 1.4pt * s))
}

// 牛（侧视，面朝右，白底黑斑）
#let cow(cx, cy, s: 1) = {
  // 后腿
  for (lx, off) in ((-36, 0), (-24, 8)) {
    draw.line(P(cx + lx * s, cy + 14 * s), P(cx + (lx - 2) * s, cy + 58 * s), stroke: st(rgb("#f4f4f0"), 8 * s))
    draw.line(P(cx + (lx - 2) * s, cy + 58 * s), P(cx + (lx - 2) * s, cy + 66 * s), stroke: st(rgb("#2a2a2a"), 7 * s))
  }
  // 前腿
  for (lx, off) in ((28, 0), (40, 8)) {
    draw.line(P(cx + lx * s, cy + 14 * s), P(cx + (lx + 2) * s, cy + 58 * s), stroke: st(rgb("#f4f4f0"), 8 * s))
    draw.line(P(cx + (lx + 2) * s, cy + 58 * s), P(cx + (lx + 2) * s, cy + 66 * s), stroke: st(rgb("#2a2a2a"), 7 * s))
  }
  // 躯干
  curve(((cx - 46 * s, cy + 6 * s), (cx - 48 * s, cy - 14 * s), (cx - 28 * s, cy - 26 * s), (cx + 6 * s, cy - 28 * s),
         (cx + 34 * s, cy - 22 * s), (cx + 48 * s, cy - 4 * s), (cx + 46 * s, cy + 16 * s), (cx + 20 * s, cy + 24 * s),
         (cx - 16 * s, cy + 24 * s), (cx - 40 * s, cy + 20 * s)),
        fill: rgb("#f4f4f0"), stroke: st(rgb("#2a2a2a"), 1.6pt * s), close: true)
  // 黑斑（若干不规则块）
  pl(((cx - 38 * s, cy - 10 * s), (cx - 24 * s, cy - 22 * s), (cx - 10 * s, cy - 16 * s), (cx - 14 * s, cy + 2 * s), (cx - 32 * s, cy + 6 * s)),
     fill: rgb("#2a2a2a"), stroke: none, close: true)
  pl(((cx - 4 * s, cy - 6 * s), (cx + 8 * s, cy - 14 * s), (cx + 14 * s, cy - 4 * s), (cx + 8 * s, cy + 8 * s), (cx - 2 * s, cy + 10 * s)),
     fill: rgb("#2a2a2a"), stroke: none, close: true)
  pl(((cx + 18 * s, cy - 20 * s), (cx + 30 * s, cy - 16 * s), (cx + 30 * s, cy - 6 * s), (cx + 20 * s, cy - 8 * s)),
     fill: rgb("#2a2a2a"), stroke: none, close: true)
  pl(((cx - 44 * s, cy + 8 * s), (cx - 34 * s, cy + 12 * s), (cx - 36 * s, cy + 22 * s), (cx - 44 * s, cy + 20 * s)),
     fill: rgb("#2a2a2a"), stroke: none, close: true)
  // 颈部与头（右侧，面向右）
  curve(((cx + 36 * s, cy - 24 * s), (cx + 54 * s, cy - 34 * s), (cx + 68 * s, cy - 28 * s), (cx + 74 * s, cy - 14 * s),
         (cx + 68 * s, cy + 6 * s), (cx + 58 * s, cy + 20 * s), (cx + 46 * s, cy + 10 * s), (cx + 42 * s, cy - 6 * s)),
        fill: rgb("#f4f4f0"), stroke: st(rgb("#2a2a2a"), 1.6pt * s), close: true)
  // 头部黑斑
  pl(((cx + 50 * s, cy - 26 * s), (cx + 64 * s, cy - 26 * s), (cx + 62 * s, cy - 14 * s), (cx + 52 * s, cy - 12 * s)),
     fill: rgb("#2a2a2a"), stroke: none, close: true)
  // 角、耳
  curve(((cx + 58 * s, cy - 36 * s), (cx + 54 * s, cy - 46 * s), (cx + 64 * s, cy - 44 * s)), stroke: st(rgb("#d8d0c0"), 4 * s))
  pl(((cx + 44 * s, cy - 30 * s), (cx + 32 * s, cy - 40 * s), (cx + 46 * s, cy - 38 * s)),
     fill: rgb("#2a2a2a"), stroke: none, close: true)
  // 眼、鼻
  circle(cx + 64 * s, cy - 18 * s, 2.2 * s, fill: ink, stroke: none)
  circle(cx + 73 * s, cy - 8 * s, 2.6 * s, fill: rgb("#2a2a2a"), stroke: none)
  // 乳房
  curve(((cx - 12 * s, cy + 22 * s), (cx - 4 * s, cy + 34 * s), (cx + 6 * s, cy + 22 * s)), stroke: st(rgb("#e8c8c0"), 6 * s))
}

// 集装箱船（侧视）
#let ship(cx, cy, s: 1) = {
  // 海面
  draw.line(P(cx - 72 * s, cy + 24 * s), P(cx + 72 * s, cy + 24 * s), stroke: st(rgb("#b8d0e8"), 3 * s))
  // 船体（深蓝黑，两端翘）
  pl(((cx - 68 * s, cy + 8 * s), (cx + 68 * s, cy + 8 * s), (cx + 60 * s, cy + 22 * s), (cx - 60 * s, cy + 22 * s)),
     fill: shiph, stroke: st(rgb("#1a2438"), 1.4pt * s), close: true)
  // 船体红色水线
  pl(((cx - 63 * s, cy + 18 * s), (cx + 63 * s, cy + 18 * s), (cx + 60 * s, cy + 22 * s), (cx - 60 * s, cy + 22 * s)),
     fill: rgb("#b84040"), stroke: none, close: true)
  // 集装箱堆（多排彩色小方块）
  let cc = (rgb("#e8a040"), rgb("#3a6ab0"), rgb("#d85040"), rgb("#3a8a5a"), rgb("#e8d060"), rgb("#8a4a9a"))
  for r in range(3) {
    for c in range(8) {
      let bx = cx - 52 * s + c * 12 * s
      let by = cy - 4 * s - r * 9 * s
      draw.rect(P(bx, by), P(bx + 10 * s, by + 8 * s), fill: cc.at(calc.rem(r * 8 + c, cc.len())), stroke: st(rgb("#3a3a3a"), 0.6pt * s))
    }
  }
  // 上层建筑（白色，后部）
  draw.rect(P(cx + 42 * s, cy - 26 * s), P(cx + 56 * s, cy + 8 * s), fill: rgb("#f0f0f0"), stroke: st(rgb("#5a5a5a"), 1.2pt * s))
  draw.rect(P(cx + 46 * s, cy - 34 * s), P(cx + 52 * s, cy - 26 * s), fill: rgb("#e8e8e8"), stroke: st(rgb("#5a5a5a"), 1 * s))
  // 窗
  for i in range(3) {
    draw.rect(P(cx + 44 * s, cy - 18 * s + i * 7 * s), P(cx + 54 * s, cy - 14 * s + i * 7 * s), fill: rgb("#3a5a80"), stroke: none)
  }
  // 船侧高光
  draw.line(P(cx - 60 * s, cy + 12 * s), P(cx + 60 * s, cy + 12 * s), stroke: st(rgb("#6a7a98"), 1.6 * s))
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 图标 =================
  hawk(172, 68, s: 0.95)
  crow(618, 84, s: 0.95)
  squirrel(266, 198, s: 1.0)
  ratic(358, 170, s: 0.82)
  fleaic(506, 210, s: 1.0)
  cat(160, 320, s: 0.95)
  human(334, 392, s: 0.92)
  cow(600, 330, s: 0.95)
  fleaic(562, 504, s: 1.0)
  ratic(760, 498, s: 0.9)
  ship(842, 516, s: 1.0)
  fleaic(346, 682, s: 1.0)
  // 人间肺鼠疫循环内的人形小点示意（用中央 human 即可）

  // ================= 远距离运输（蓝双向箭头）=================
  biarrow(118, 28, 62)
  biarrow(748, 876, 62)
  biarrow(160, 26, 418)
  biarrow(796, 902, 556)

  // ================= 品红：食肉传播 =================
  // 鹰 ↔ 猫 ↔ 人（折线分支）
  arrow(((162, 122), (150, 180), (150, 216)), meat, t: 5pt, scale: 1.6)
  arrow(((150, 216), (148, 250), (148, 276)), meat, t: 5pt, scale: 1.6)
  arrow(((258, 216), (206, 216), (196, 218)), meat, t: 5pt, scale: 1.6)
  // 松鼠 → 人
  arrow(((276, 250), (310, 300), (318, 342)), meat, t: 5pt, scale: 1.6)
  // 牛 → 人
  arrow(((548, 372), (496, 372), (452, 360)), meat, t: 5pt, scale: 1.6)

  // ================= 青色：空气传播 =================
  // 猫 → 人
  arrow(((162, 380), (176, 408), (288, 408)), air, t: 5pt, scale: 1.6)
  // 肺鼠疫循环：人 → 蚤（右侧向下）、蚤 → 人（左侧向上）
  arrow(((392, 470), (462, 510), (470, 580), (430, 646), (402, 672)), air, t: 5pt, scale: 1.6)
  arrow(((330, 472), (276, 516), (264, 586), (300, 644), (328, 668)), air, t: 5pt, scale: 1.6)

  // ================= 棕色：蚤媒传播 =================
  // 森林型循环（鼠-蚤循环，上、下两条弧箭头）
  for i in range(0, 10) {
    let a0 = 205deg + i * 14deg
    let a1 = a0 + 8deg
    draw.line(P(438 + 112 * calc.cos(a0), 212 + 92 * calc.sin(a0)),
              P(438 + 112 * calc.cos(a1), 212 + 92 * calc.sin(a1)), stroke: st(flea, 6pt))
  }
  // 弧箭头（顺时针：上弧向右下，下弧向左上）
  draw.line(P(438 + 112 * calc.cos(340deg), 212 + 92 * calc.sin(340deg)),
            P(438 + 112 * calc.cos(352deg), 212 + 92 * calc.sin(352deg)), stroke: st(flea, 6pt),
            mark: (end: "triangle", fill: flea, scale: 1.6))
  draw.line(P(438 + 112 * calc.cos(160deg), 212 + 92 * calc.sin(160deg)),
            P(438 + 112 * calc.cos(172deg), 212 + 92 * calc.sin(172deg)), stroke: st(flea, 6pt),
            mark: (end: "triangle", fill: flea, scale: 1.6))

  // 蚤 → 乌鸦（折线向上）
  arrow(((540, 188), (606, 188), (606, 122)), flea, t: 5pt, scale: 1.6)
  // 蚤 → 牛（折线向下）
  arrow(((544, 236), (638, 236), (638, 262)), flea, t: 5pt, scale: 1.6)
  // 蚤 → 城市鼠（长折线向右再向下）
  arrow(((546, 210), (740, 210), (740, 452)), flea, t: 5pt, scale: 1.6)
  // 牛 → 人（棕色，折线向左下）
  arrow(((642, 350), (548, 350), (500, 368), (456, 380)), flea, t: 5pt, scale: 1.6)

  // 城市型循环（鼠-蚤循环，两条弧箭头）
  for i in range(0, 10) {
    let a0 = 200deg + i * 14deg
    let a1 = a0 + 8deg
    draw.line(P(665 + 88 * calc.cos(a0), 500 + 68 * calc.sin(a0)),
              P(665 + 88 * calc.cos(a1), 500 + 68 * calc.sin(a1)), stroke: st(flea, 6pt))
  }
  draw.line(P(665 + 88 * calc.cos(336deg), 500 + 68 * calc.sin(336deg)),
            P(665 + 88 * calc.cos(348deg), 500 + 68 * calc.sin(348deg)), stroke: st(flea, 6pt),
            mark: (end: "triangle", fill: flea, scale: 1.6))
  draw.line(P(665 + 88 * calc.cos(156deg), 500 + 68 * calc.sin(156deg)),
            P(665 + 88 * calc.cos(168deg), 500 + 68 * calc.sin(168deg)), stroke: st(flea, 6pt),
            mark: (end: "triangle", fill: flea, scale: 1.6))
  // 城市鼠 → 船（棕色折线向下）
  arrow(((800, 450), (856, 450), (856, 474)), flea, t: 5pt, scale: 1.6)
  // 城市蚤 → 人（棕色折线向左上）
  arrow(((544, 486), (486, 442), (412, 420)), flea, t: 5pt, scale: 1.6)
  // 人 → 肺鼠疫循环（棕色，向下）
  arrow(((310, 444), (286, 486), (286, 520)), flea, t: 5pt, scale: 1.6)
  // 肺鼠疫循环外圈棕色弧（右侧向下 → 底部蚤）
  for i in range(0, 9) {
    let a0 = 300deg + i * 10deg
    let a1 = a0 + 6deg
    draw.line(P(352 + 96 * calc.cos(a0), 588 + 82 * calc.sin(a0)),
              P(352 + 96 * calc.cos(a1), 588 + 82 * calc.sin(a1)), stroke: st(flea, 6pt))
  }
  draw.line(P(352 + 96 * calc.cos(384deg), 588 + 82 * calc.sin(384deg)),
            P(352 + 96 * calc.cos(396deg), 588 + 82 * calc.sin(396deg)), stroke: st(flea, 6pt),
            mark: (end: "triangle", fill: flea, scale: 1.6))
  // 左侧棕色弧（蚤 → 人）
  for i in range(0, 9) {
    let a0 = 120deg + i * 10deg
    let a1 = a0 + 6deg
    draw.line(P(352 + 96 * calc.cos(a0), 588 + 82 * calc.sin(a0)),
              P(352 + 96 * calc.cos(a1), 588 + 82 * calc.sin(a1)), stroke: st(flea, 6pt))
  }
  draw.line(P(352 + 96 * calc.cos(204deg), 588 + 82 * calc.sin(204deg)),
            P(352 + 96 * calc.cos(216deg), 588 + 82 * calc.sin(216deg)), stroke: st(flea, 6pt),
            mark: (end: "triangle", fill: flea, scale: 1.6))

  // ================= 文字标注 =================
  txt(438, 194, [野栖型], size: 9.6pt, weight: "bold")
  txt(438, 218, [啮齿动物-蚤], size: 9.6pt, weight: "bold")
  txt(438, 242, [周期], size: 9.6pt, weight: "bold")
  txt(665, 492, [城市型], size: 9.6pt, weight: "bold")
  txt(665, 516, [啮齿动物-蚤], size: 9.6pt, weight: "bold")
  txt(665, 540, [周期], size: 9.6pt, weight: "bold")
  txt(365, 584, [肺鼠疫], size: 9.6pt, weight: "bold")
  txt(365, 608, [传播], size: 9.6pt, weight: "bold")
  txt(385, 632, [在人体内], size: 9.6pt, weight: "bold")

  // ================= 图例 =================
  txt(6, 550, [传播], size: 9.6pt, weight: "bold", anchor: "west")
  let items = ((flea, "蚤"), (air, "空气传播"), (meat, "食用肉类"), (far, "远距离运输"))
  for (i, (col, lab)) in items.enumerate() {
    let yy = 574 + i * 26
    draw.line(P(8, yy), P(42, yy), stroke: st(col, 4.6pt), mark: (end: "triangle", fill: col, scale: 1.4))
    txt(52, yy, text(size: 9.4pt, lab), anchor: "west")
  }
})
