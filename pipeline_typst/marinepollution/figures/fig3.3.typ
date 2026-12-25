// =====================================================================
// 图 3.3 —— 海洋毒性测试物种中使用的标准分类群示例
// 原图：figures/fig3.3.jpg（948×717 px，书内英文原图，Biorender 绘制）
// 三栏：左栏为生物示意图，中栏为分类群名称，右栏为常用测试物种
// （俗名 + 拉丁学名斜体）。示意图用矢量近似重绘。
// 全部用 CeTZ 手绘，坐标取原图像素（左上原点、y 向下）。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let px-w = 948
#let px-h = 717
#let u = W / px-w
#let P(x, y) = (x * u, -y * u)
#let L(v) = v * u * 1cm

#set page(width: W * 1cm, height: px-h * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")

#let c-ink = rgb("#111111")
#let c-grey = rgb("#8a8f94")

// 用像素坐标绘制 SVG 路径
#let sv(cmds, fill: none, stroke: none, thickness: 0.8pt, ..s) = {
  let st = if stroke == none { none } else { (paint: stroke, thickness: thickness) }
  draw.svg-path(..cmds, fill: fill, stroke: st, ..s)
}

// 物种文字行：俗名（正体）+ 学名（斜体）
#let sp(x, y, body, sz: 9.2pt) = {
  draw.content(P(x, y), anchor: "west", text(size: sz, fill: c-ink, body))
}

#context canvas({
  draw.rect(P(0, 0), P(px-w, px-h), fill: white, stroke: none)

  // ---------- 表头与分隔线 ----------
  draw.content(P(676, 13), anchor: "center",
    text(size: 11pt, fill: c-ink, weight: "bold")[标准受试物种示例])
  draw.line(P(0, 57), P(948, 57), stroke: (paint: c-ink, thickness: 2.2pt))
  draw.line(P(228, 57), P(228, 716), stroke: (paint: c-ink, thickness: 2.2pt))
  draw.line(P(415, 57), P(415, 716), stroke: (paint: c-ink, thickness: 2.2pt))

  // ---------- 中栏：六个分类群 ----------
  let groups = (
    (94, "脊椎动物"), (213, "棘皮动物"), (309, "甲壳动物"),
    (420, "软体动物"), (519, "刺胞动物"), (617, "植物"),
  )
  for (y, name) in groups {
    draw.content(P(248, y), anchor: "west", text(size: 9.6pt, fill: c-ink, name))
  }

  // ---------- 右栏：测试物种 ----------
  // 鱼类
  sp(436, 100)[大西洋银汉鱼 —#emph[Menidia menidia]]
  sp(436, 128)[羊头鳉 —#emph[Cyprinodon variegatus]]
  // 棘皮动物
  sp(436, 210)[红海胆 —#emph[Heliocidaris tuberculata]]
  sp(436, 238)[紫海胆 —#emph[Paracentrotus lividus]]
  // 甲壳类
  sp(436, 305)[斑节对虾 —#emph[Penaeus monodon]]
  sp(436, 333)[端足类 —#emph[Corophium] spp.]
  sp(514, 361)[—#emph[Gammarus] spp.]
  // 软体动物
  sp(436, 417)[紫贻贝 —#emph[Mytilus edulis]]
  // 刺胞动物
  sp(436, 514)[石珊瑚 —#emph[Acropora] spp.]
  sp(436, 542)[海葵 —#emph[Exaiptasia pallida]]
  // 植物/藻类
  sp(436, 610)[海神项链藻 —#emph[Hormosira banksii]]
  sp(436, 638)[辐射昆布 —#emph[Ecklonia radiata]]
  sp(436, 666)[硅藻 —#emph[Nitzschia closterium]]
  sp(514, 694)[—#emph[Isochrysis galbana]]

  // ================= 左栏：生物示意图（矢量近似） =================

  // ---------- 1. 银汉鱼（银色鱼体，头朝左） ----------
  let fish-fill = rgb("#9fa6ab")
  let fish-belly = rgb("#d8dcdf")
  // 鱼体：背部轮廓
  sv(
    (("M", P(42, 92)), ("C", P(75, 66), P(150, 68), P(184, 89)),
     ("C", P(150, 108), P(78, 112), P(42, 92)), ("Z",)),
    fill: fish-fill, stroke: rgb("#7a8085"), thickness: 0.6pt,
  )
  // 腹部浅色
  sv(
    (("M", P(48, 94)), ("C", P(85, 104), P(145, 104), P(178, 91)),
     ("C", P(145, 100), P(84, 101), P(48, 94)), ("Z",)),
    fill: fish-belly, stroke: none,
  )
  // 尾鳍
  sv((("M", P(184, 89)), ("L", P(212, 74)), ("L", P(203, 89)), ("L", P(212, 104)), ("Z",)),
    fill: fish-fill, stroke: rgb("#7a8085"), thickness: 0.6pt)
  // 背鳍与腹鳍
  sv((("M", P(110, 74)), ("L", P(126, 63)), ("L", P(140, 71)), ("Z",)), fill: fish-fill, stroke: none)
  sv((("M", P(105, 107)), ("L", P(120, 117)), ("L", P(132, 106)), ("Z",)), fill: fish-fill, stroke: none)
  // 眼、鳃、侧线
  draw.circle(P(55, 88), radius: L(3.2), fill: rgb("#f2f2f2"), stroke: rgb("#555555"), thickness: 0.5pt)
  draw.circle(P(55, 88), radius: L(1.7), fill: rgb("#222222"), stroke: none)
  draw.bezier(P(70, 80), (rel: (-5 * u, -6 * u)), (rel: (0, -12 * u)), P(70, 105), stroke: (paint: rgb("#6f767c"), thickness: 0.7pt))
  draw.line(P(90, 90), P(170, 90), stroke: (paint: rgb("#c4c9cc"), thickness: 0.5pt))

  // ---------- 2. 紫色海胆（放射状长刺 + 红色中心） ----------
  let urchin-cx = 96
  let urchin-cy = 191
  // 外围长刺（一圈，长短略有交替）
  for i in range(64) {
    let a = i * 360deg / 64
    let r0 = 26
    let r1 = if calc.rem(i, 2) == 0 { 52 } else { 44 }
    draw.line(
      P(urchin-cx + r0 * calc.cos(a), urchin-cy + r0 * calc.sin(a)),
      P(urchin-cx + r1 * calc.cos(a), urchin-cy + r1 * calc.sin(a)),
      stroke: (paint: rgb("#8e4a8c"), thickness: 0.9pt),
    )
  }
  draw.circle(P(urchin-cx, urchin-cy), radius: L(27), fill: rgb("#7c3f7a"), stroke: rgb("#5c2c5a"), thickness: 0.8pt)
  draw.circle(P(urchin-cx, urchin-cy), radius: L(20), fill: rgb("#a44a86"), stroke: none)
  // 内部短刺/颗粒
  for i in range(40) {
    let a = i * 137.5deg
    let rr = 4 + calc.rem(i * 7, 16)
    draw.circle(P(urchin-cx + rr * calc.cos(a), urchin-cy + rr * calc.sin(a)), radius: L(1.6),
      fill: rgb("#d05a9a").lighten(15%), stroke: none)
  }

  // ---------- 3. 虎虾（上）与小端足类（下） ----------
  let prawn = rgb("#cdb8a6")
  let prawn-dark = rgb("#a98f78")
  // 虾体：从头（左）到尾（右下弯曲）
  sv(
    (("M", P(34, 278)),
     ("C", P(60, 262), P(120, 268), P(158, 280)),
     ("C", P(182, 290), P(190, 322), P(178, 342)),
     ("C", P(170, 330), P(160, 310), P(140, 302)),
     ("C", P(110, 294), P(60, 300), P(34, 278)), ("Z",)),
    fill: prawn, stroke: prawn-dark, thickness: 0.7pt,
  )
  // 体节（竖向弧线）
  for x in (66, 88, 110, 132, 152) {
    let yy = 272 + (x - 60) * 0.08
    draw.line(P(x, yy), P(x + 2, yy + 30), stroke: (paint: prawn-dark, thickness: 0.6pt))
  }
  // 头胸甲与额剑、眼
  sv((("M", P(28, 276)), ("L", P(46, 268)), ("L", P(50, 290)), ("Z",)), fill: prawn, stroke: prawn-dark, thickness: 0.6pt)
  draw.circle(P(42, 275), radius: L(2.6), fill: rgb("#2c2c2c"), stroke: none)
  // 步足（几条细线向下弯）
  for i in range(7) {
    let x0 = 58 + i * 14
    let y0 = 294 + i * 0.8
    draw.bezier(P(x0, y0), (rel: (2 * u, -14 * u)), (rel: (-4 * u, -22 * u)), P(x0 - 8, y0 + 34),
      stroke: (paint: prawn-dark, thickness: 0.8pt))
  }
  // 长触须（两条细弧在左下方）
  draw.bezier(P(36, 280), (rel: (-38 * u, -30 * u)), (rel: (-20 * u, -70 * u)), P(18, 352),
    stroke: (paint: rgb("#b49a86"), thickness: 0.7pt))
  draw.bezier(P(40, 284), (rel: (-24 * u, -44 * u)), (rel: (0, -78 * u)), P(48, 364),
    stroke: (paint: rgb("#b49a86"), thickness: 0.7pt))
  // 尾扇
  for a in (-25deg, 0deg, 25deg) {
    draw.line(P(176, 342), P(176 + 18 * calc.cos(a), 342 + 18 * calc.sin(a)),
      stroke: (paint: prawn-dark, thickness: 2.4pt))
  }

  // 小端足类（浅褐色弯曲小甲壳动物，位于虾下方）
  let amp = rgb("#d8b090")
  sv(
    (("M", P(118, 350)), ("C", P(140, 334), P(168, 336), P(178, 350)),
     ("C", P(168, 362), P(140, 364), P(118, 350)), ("Z",)),
    fill: amp, stroke: rgb("#b48c6c"), thickness: 0.6pt,
  )
  for i in range(6) {
    let x = 132 + i * 7
    draw.line(P(x, 358), P(x - 2, 374), stroke: (paint: rgb("#b48c6c"), thickness: 0.7pt))
  }
  // 两根触角
  draw.bezier(P(122, 344), (rel: (10 * u, 10 * u)), (rel: (20 * u, 8 * u)), P(150, 332),
    stroke: (paint: rgb("#b48c6c"), thickness: 0.6pt))
  draw.bezier(P(124, 346), (rel: (14 * u, 4 * u)), (rel: (26 * u, 2 * u)), P(156, 340),
    stroke: (paint: rgb("#b48c6c"), thickness: 0.6pt))

  // ---------- 4. 蓝贻贝（棕灰色双壳 + 白色蛤类） ----------
  // 贻贝：斜放的椭圆形壳体
  sv(
    (("M", P(36, 426)), ("C", P(34, 396), P(66, 388), P(100, 398)),
     ("C", P(126, 406), P(128, 432), P(104, 446)),
     ("C", P(76, 456), P(40, 448), P(36, 426)), ("Z",)),
    fill: rgb("#8a8172"), stroke: rgb("#5c584e"), thickness: 0.8pt,
  )
  // 壳面生长纹
  for i in range(5) {
    draw.bezier(P(44 + i * 12, 416 - i * 2), (rel: (4 * u, -12 * u)), (rel: (10 * u, -16 * u)), P(70 + i * 10, 438 + i * 1),
      stroke: (paint: rgb("#6d675c"), thickness: 0.5pt))
  }
  // 壳顶深色
  sv((("M", P(36, 426)), ("C", P(40, 410), P(58, 400), P(72, 400)),
       ("C", P(56, 416), P(48, 426), P(36, 426)), ("Z",)),
    fill: rgb("#5e5a50"), stroke: none)
  // 白色蛤类（圆贝壳，放射肋）
  let clam = rgb("#e8d9b8")
  draw.circle(P(158, 417), radius: L(28), fill: clam, stroke: rgb("#b8a888"), thickness: 0.8pt)
  for i in range(9) {
    let a = 195deg + i * 18deg
    draw.line(P(158, 417), P(158 + 26 * calc.cos(a), 417 + 26 * calc.sin(a)),
      stroke: (paint: rgb("#c8b898"), thickness: 0.6pt))
  }

  // ---------- 5. 珊瑚（米色分枝）与海葵（粉色触手） ----------
  let coral = rgb("#dcc4a6")
  let coral-d = rgb("#b89c7c")
  // 珊瑚主干与分枝
  draw.line(P(118, 548), P(122, 500), stroke: (paint: coral, thickness: 13pt))
  for (x1, y1, x2, y2) in (
    (122, 505, 96, 474), (122, 512, 150, 482), (120, 524, 92, 502),
    (121, 518, 146, 518), (110, 490, 104, 470), (150, 484, 160, 468),
    (100, 480, 84, 472), (140, 512, 162, 502),
  ) {
    draw.line(P(x1, y1), P(x2, y2), stroke: (paint: coral, thickness: 8pt))
  }
  for (x, y) in ((84, 470), (104, 468), (96, 472), (150, 478), (162, 466), (166, 500), (92, 500)) {
    draw.circle(P(x, y), radius: L(5.5), fill: coral, stroke: none)
  }
  draw.line(P(118, 548), P(122, 530), stroke: (paint: coral-d, thickness: 3pt))
  // 海葵：基部与一圈粉色触手
  for i in range(13) {
    let a = 200deg + i * 12deg
    draw.line(P(78, 566), P(78 + 22 * calc.cos(a), 566 + 20 * calc.sin(a)),
      stroke: (paint: rgb("#e090b8"), thickness: 2.2pt))
  }
  draw.circle(P(78, 566), radius: L(7), fill: rgb("#d47aa8"), stroke: none)

  // ---------- 6. 海藻（褐绿色带状体 + 小球藻群） ----------
  let kelp = rgb("#a8a23c")
  let kelp-d = rgb("#7c7a22")
  // 多条波浪状海藻
  for (x0, amp, ph) in ((78, 6, 0), (88, 8, 1), (100, 6, 2)) {
    let pts = ()
    for i in range(18) {
      let y = 578 + i * 5.2
      let x = x0 + amp * calc.sin(i * 0.9 + ph)
      draw.circle(P(x, y), radius: L(3.6), fill: if i < 3 { kelp-d } else { kelp }, stroke: none)
    }
  }
  // 固着器（小根状）
  draw.line(P(82, 668), P(74, 680), stroke: (paint: kelp-d, thickness: 1.4pt))
  draw.line(P(86, 668), P(92, 680), stroke: (paint: kelp-d, thickness: 1.4pt))
  // 绿色球形藻类（散点群）
  for (x, y) in ((146, 606), (158, 602), (170, 610), (152, 622), (164, 626), (178, 620),
                 (188, 632), (144, 640), (158, 646), (172, 642), (184, 646), (196, 640),
                 (150, 656), (166, 660), (180, 658), (192, 662)) {
    draw.circle(P(x, y), radius: L(4.2), fill: rgb("#3f9c3a"), stroke: rgb("#2e7a2a"), thickness: 0.5pt)
  }
})
