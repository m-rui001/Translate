// ============================================================
// 图 3.1 “Gifted Mom”网页宣传截图（矢量重绘）
// 原图：mhealthanthropology/figures/fig3-1.jpg（275×432）
// 说明：重绘标题、护士与患者握手照片（矢量示意近似）、预约说明与底部按钮。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 8.2
#let H = W * 432 / 275
#let u = W / 275
#set page(width: W * 1cm, height: H * 1cm + 0.28cm, margin: 0pt)
#set text(font: ("Noto Sans SC", "Arial"), lang: "zh")

#let P(x, y) = (x * u, -y * u)
#let arc-pts(cx, cy, r, a0, a1, n: 24) = {
  let pts = ()
  for i in range(n + 1) {
    let t = (a0 + (a1 - a0) * i / n) * 1deg
    pts.push(P(cx + r * calc.cos(t), cy + r * calc.sin(t)))
  }
  pts
}

#context canvas({
  import draw: *
  // 满幅白色底板
  draw.rect(P(0, 0), P(275, 432), fill: white, stroke: none)

  // 顶部大标题（全大写、居中、宽字距）
  let headline = ("通过常用", "即时通讯应用", "获取任何", "医疗服务")
  for (i, s) in headline.enumerate() {
    draw.content(P(134, 18 + i * 27), anchor: "center", text(size: 15.0pt, weight: "bold", fill: luma(30), tracking: 0.12em)[#s])
  }
  // 分隔细线
  draw.line(P(93, 136.5), P(174, 136.5), stroke: 0.7pt + luma(120))

  // 照片区域（x 2..209, y 162..306）：护士与患者握手，矢量示意近似
  draw.rect(P(0, 163), P(275, 306), fill: rgb("#e9ece2"), stroke: none)
  // 虚化的诊室背景：浅绿色窗景与米色墙面
  draw.rect(P(0, 163), P(275, 215), fill: rgb("#dfe5d6"), stroke: none)
  draw.rect(P(120, 170), P(250, 230), fill: rgb("#cfd9c2"), stroke: none)
  draw.rect(P(0, 240), P(275, 306), fill: rgb("#e6dfd2"), stroke: none)
  // 患者（右侧，深肤色、光头、眼镜、浅蓝衬衫）
  draw.line(P(185, 235), P(262, 250), stroke: 22pt + rgb("#c9d7e6"))
  draw.line(P(195, 250), P(262, 270), stroke: 18pt + rgb("#c9d7e6"))
  draw.circle(P(222, 214), radius: 19 * u, fill: rgb("#7a4a32"), stroke: none)
  draw.line(..arc-pts(222, 214, 22, 200, 340, n: 14), stroke: 2.2pt + rgb("#5a3524"))
  // 眼镜
  draw.line(P(208, 211), P(232, 211), stroke: 1.0pt + rgb("#3a2a22"))
  draw.circle(P(214, 214), radius: 4.2 * u, stroke: 0.8pt + rgb("#3a2a22"), fill: none)
  // 护士（左侧，深肤色、蓝绿色手术服、听诊器、手持记录板）
  draw.line(P(58, 222), P(110, 242), stroke: 24pt + rgb("#3f86c2"))
  draw.line(P(64, 240), P(84, 300), stroke: 20pt + rgb("#3f86c2"))
  draw.line(P(110, 242), P(126, 298), stroke: 14pt + rgb("#3f86c2"))
  draw.circle(P(76, 203), radius: 15 * u, fill: rgb("#8a5638"), stroke: none)
  // 盘起的发髻
  draw.circle(P(57, 196), radius: 9 * u, fill: rgb("#2b211c"), stroke: none)
  draw.line(..arc-pts(76, 199, 18.5, 180, 355, n: 16), stroke: 5.5pt + rgb("#2b211c"))
  // 面部微笑
  draw.line(..arc-pts(80, 208, 6.0, 20, 150, n: 10), stroke: 1.0pt + rgb("#5a3320"))
  // 听诊器
  draw.line(..((64, 220), (72, 258), (94, 276), (114, 254), (112, 228)).map(p => P(p.at(0), p.at(1))), stroke: 1.4pt + rgb("#2a3a45"))
  draw.circle(P(112, 236), radius: 3.4 * u, fill: rgb("#d8dde2"), stroke: 1.0pt + rgb("#2a3a45"))
  draw.circle(P(112, 247), radius: 2.6 * u, fill: rgb("#2a3a45"), stroke: none)
  // 记录板
  draw.line(P(116, 248), P(146, 238), stroke: 6.5pt + rgb("#e8eef2"))
  draw.line(P(120, 246), P(150, 236), stroke: 4.5pt + rgb("#f7f9fa"))
  // 握手（中央）
  draw.circle(P(142, 286), radius: 8.5 * u, fill: rgb("#8a5638"), stroke: none)
  draw.line(P(134, 282), P(154, 290), stroke: 2.0pt + rgb("#6e432b"))
  // 患者的手臂
  draw.line(P(195, 274), P(150, 287), stroke: 9pt + rgb("#c9d7e6"))

  // 小标题 BOOK APPOINTMENT（宽字距）
  draw.content(P(134, 332), anchor: "center", text(size: 9.4pt, weight: "bold", fill: luma(30), tracking: 0.15em)[预约挂号])
  // 说明文字（三行居中）
  draw.content(P(134, 360), anchor: "center", text(size: 7.6pt, fill: rgb("#7a7a7a"))[预约挂号轻松完成。搜索])
  draw.content(P(133, 375), anchor: "center", text(size: 7.6pt, fill: rgb("#7a7a7a"))[“giftedmom”，并在 Facebook 上])
  draw.content(P(134, 390), anchor: "center", text(size: 7.6pt, fill: rgb("#7a7a7a"))[Messenger 应用联系])

  // 底部预约按钮边框
  draw.rect(P(13, 409), P(259, 432), fill: white, stroke: 0.6pt + rgb("#cfcfcf"), radius: 2.5 * u)
  draw.content(P(136, 421), anchor: "center", text(size: 9.2pt, weight: "bold", fill: luma(30))[→医院列表])
})
