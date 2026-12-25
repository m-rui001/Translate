// ============================================================
//  图 5.3（原 ch05_fig3.png） 童年中期的整合进化—发展模型：
//  产前/早期应激与营养、性激素组织、肾上腺功能初现，
//  经遗传与环境变异整合，进入常态变化、生活史策略与性别差异，
//  最终影响社会学习/整合与社会竞争。
//  原图 1308×395；坐标系沿用原图像素坐标（y 向下）。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_figkit.typ": *

#let W = 1308
#let H = 395
#let wcm = 16
#let u = wcm / W
#let K = make-kit(u)
#let (rect, circle, ellipse, ln, arr, pl, curve, bez, txt, mtext, tick, tagbox) = K

#figpage(W, H, wcm, context canvas({
  draw.rect((0, 0), (W * u, -H * u), fill: white, stroke: none)

  // ---------- 大脑示意图（简化的矢量化脑轮廓 + 脑回） ----------
  let brain(cx, cy, s) = {
    // 大脑半球
    ellipse(cx, cy, 46 * s, 36 * s, fill: rgb("#e2e2e2"), stroke: st(luma(130), 1.0pt))
    // 小脑
    ellipse(cx + 20 * s, cy + 30 * s, 22 * s, 13 * s, fill: rgb("#cfcfcf"), stroke: st(luma(120), 0.9pt))
    // 脑干
    ln((cx + 2 * s, cy + 34 * s), (cx + 4 * s, cy + 48 * s), stroke: st(luma(120), 3.5pt * s))
    // 脑回（多段弯曲灰线）
    curve(((cx - 32 * s, cy - 6 * s), (cx - 20 * s, cy - 20 * s), (cx - 4 * s, cy - 12 * s), (cx + 8 * s, cy - 24 * s), (cx + 24 * s, cy - 12 * s)), stroke: st(luma(150), 1.2pt))
    curve(((cx - 34 * s, cy + 6 * s), (cx - 16 * s, cy + 2 * s), (cx - 2 * s, cy + 14 * s), (cx + 16 * s, cy + 4 * s), (cx + 30 * s, cy + 12 * s)), stroke: st(luma(150), 1.2pt))
    curve(((cx - 22 * s, cy + 18 * s), (cx - 8 * s, cy + 10 * s), (cx + 6 * s, cy + 22 * s), (cx + 20 * s, cy + 16 * s)), stroke: st(luma(150), 1.2pt))
  }
  brain(55, 185, 0.72)
  brain(245, 185, 0.90)
  // 第三个大脑带浅灰光晕
  circle(477, 185, 67, fill: rgb("#efefef"), stroke: none)
  brain(477, 185, 1.12)

  // 大脑之间的粗灰箭头
  arr((106, 185), (186, 185), ink: rgb("#bfbfbf"), t: 9pt, scale: 0.8)
  arr((322, 185), (408, 185), ink: rgb("#bfbfbf"), t: 9pt, scale: 0.8)

  // ---------- 顶部输入 ----------
  mtext(45, 16, ([产前应激], [产前营养]), dy: 26, size: 8.8pt, weight: "bold")
  arr((35, 68), (35, 142), ink: luma(110), t: 1.2pt, scale: 0.45)
  arr((100, 68), (112, 142), ink: luma(110), t: 1.2pt, scale: 0.45)
  mtext(272, 16, ([早期应激], [早期营养]), dy: 26, size: 8.8pt, weight: "bold")
  arr((262, 68), (252, 140), ink: luma(110), t: 1.2pt, scale: 0.45)
  arr((312, 68), (318, 140), ink: luma(110), t: 1.2pt, scale: 0.45)
  mtext(495, 24, ([遗传与环境], [变异的整合]), dy: 26, size: 8.6pt)
  arr((500, 84), (500, 112), ink: luma(110), t: 1.2pt, scale: 0.45)

  // ---------- 左下：性激素组织作用 ----------
  arr((52, 320), (52, 228), ink: luma(110), t: 1.2pt, scale: 0.45)
  mtext(62, 342, ([产前/早期产后], [性激素]), dy: 26, size: 8.6pt, weight: "bold")
  mtext(135, 258, ([性分化的], [组织作用]), dy: 25, size: 8.4pt, style: "italic")
  arr((86, 244), (72, 224), ink: luma(110), t: 1.1pt, scale: 0.4)

  // ---------- 肾上腺功能初现 ----------
  mtext(292, 312, ([肾上腺功能初现], [时机的调节]), dy: 25, size: 8.4pt)
  arr((282, 298), (286, 230), ink: luma(110), t: 1.2pt, scale: 0.45)
  arr((388, 355), (450, 232), ink: luma(110), t: 1.2pt, scale: 0.45)
  arr((338, 235), (398, 352), ink: luma(110), t: 1.2pt, scale: 0.45)
  txt(445, 376, [肾上腺功能初现], size: 9.8pt, weight: "bold")
  mtext(515, 312, ([激活 +], [组织]), dy: 25, size: 8.4pt)
  arr((566, 286), (566, 246), ink: luma(110), t: 1.2pt, scale: 0.45)

  // ---------- 右侧：三条后果路径 ----------
  arr((535, 155), (602, 112), ink: luma(100), t: 1.2pt, scale: 0.45)
  mtext(675, 96, ([常态变化],), dy: 25, size: 9.6pt, weight: "bold")
  arr((738, 112), (805, 122), ink: luma(100), t: 1.2pt, scale: 0.45)

  arr((548, 185), (612, 185), ink: luma(100), t: 1.2pt, scale: 0.45)
  mtext(675, 178, ([生活史], [策略]), dy: 25, size: 9.6pt, weight: "bold")
  arr((745, 190), (815, 195), ink: luma(100), t: 1.2pt, scale: 0.45)

  arr((535, 218), (602, 250), ink: luma(100), t: 1.2pt, scale: 0.45)
  mtext(675, 258, ([性别差异],), dy: 25, size: 9.6pt, weight: "bold")
  arr((745, 250), (805, 255), ink: luma(100), t: 1.2pt, scale: 0.45)

  // ---------- 灰色清单框 ----------
  rect(830, 8, 986, 365, fill: rgb("#e6e6e6"), stroke: none)
  let items = (
    (55, [学习、记忆]),
    (92, [自我调节]),
    (128, [依恋]),
    (165, [攻击性、冒险]),
    (202, [亲社会性、合作]),
    (239, [性欲]),
    (280, […]),
  )
  for (yy, s) in items {
    txt(845, yy, s, size: 9.2pt, anchor: "west")
  }

  // ---------- 最右侧：社会学习与竞争 ----------
  arr((986, 156), (1068, 102), ink: luma(100), t: 1.2pt, scale: 0.45)
  mtext(1158, 72, ([社会学习/], [整合]), dy: 26, size: 10.0pt, weight: "bold")
  mtext(1090, 22, ([技能/], [知识]), dy: 24, size: 8.4pt)
  txt(1245, 22, [助人], size: 8.4pt)
  // 顶部双向箭头
  arr((1135, 22), (1212, 22), ink: luma(110), t: 1.0pt, scale: 0.4)
  arr((1212, 22), (1135, 22), ink: luma(110), t: 1.0pt, scale: 0.4)
  arr((1145, 58), (1120, 40), ink: luma(110), t: 1.0pt, scale: 0.4)
  arr((1185, 58), (1222, 40), ink: luma(110), t: 1.0pt, scale: 0.4)
  // 社会学习 ↔ 社会竞争
  arr((1160, 122), (1160, 230), ink: luma(110), t: 1.1pt, scale: 0.42)
  arr((1160, 230), (1160, 122), ink: luma(110), t: 1.1pt, scale: 0.42)
  arr((986, 212), (1078, 268), ink: luma(100), t: 1.2pt, scale: 0.45)
  mtext(1160, 260, ([社会竞争],), dy: 25, size: 10.0pt, weight: "bold")
  txt(1160, 374, [社会反馈], size: 8.6pt)
  arr((1160, 355), (1160, 300), ink: luma(110), t: 1.1pt, scale: 0.42)
}, length: 1cm))
