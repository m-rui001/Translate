// =====================================================================
// 图 28.3 —— 非洲能源技术最优组合（Optimal Split Technology）示意地图
// 原图：fig_28_28_3.png（735×556 px）
// 说明：以简化非洲轮廓与色块表示各技术最优分区：
//       Grid（蓝）、MG PV（黄）、MG Wind（紫）、MG Hydro（深蓝）、
//       MG Diesel（红）、SAPV（浅黄，撒哈拉与南部）、SA Diesel（鲑红）。
//       叠加河流、国界细线与电力网格示意；轮廓与分区为矢量近似。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 13
#let W0 = 735
#let H0 = 556
#let u = W / W0
#let P(x, y) = (x * u, -y * u)
#set page(width: W * 1cm, height: H0 * u * 1cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 8.5pt, lang: "en")

#let txt(x, y, s, size: 8.5pt, fill: luma(30), anchor: "center", weight: "regular") = {
  draw.content(P(x, y), text(size: size, fill: fill, weight: weight)[#s], anchor: anchor)
}

#let c-sapv = rgb("#F5D98A")
#let c-grid = rgb("#6FA8DC")
#let c-pv = rgb("#F2C94C")
#let c-wind = rgb("#7E5A9E")
#let c-hydro = rgb("#1F4E8C")
#let c-diesel = rgb("#C0392B")
#let c-sadiesel = rgb("#E8A08A")
#let c-river = rgb("#2F6FB0")
#let c-border = rgb("#8C8C8C")

#let poly(pts, fill, stroke: c-border, sw: 0.8pt) = {
  draw.line(..pts.map(p => P(p.at(0), p.at(1))), close: true, fill: fill, stroke: if stroke == none { none } else { (paint: stroke, thickness: sw) })
}

// 非洲大陆简化轮廓
#let af = (
  (100,55),(140,45),(200,48),(260,52),(330,48),(400,55),(440,60),(470,80),
  (480,110),(500,140),(490,165),(470,180),(480,200),(500,215),(520,230),
  (530,260),(510,275),(490,265),(470,250),(455,240),(450,270),(440,300),
  (430,330),(420,360),(400,390),(390,420),(380,450),(360,480),(340,505),
  (320,520),(300,510),(290,480),(280,450),(270,430),(250,420),(230,400),
  (215,380),(210,350),(200,330),(185,310),(175,290),(160,275),(140,270),
  (125,260),(115,240),(100,225),(85,215),(70,200),(65,175),(75,155),
  (80,135),(75,110),(85,85),
)
#let mg = ((530,360),(550,345),(565,360),(565,395),(550,430),(535,440),(525,410),(525,380))

// 菱形标记
#let diamond(x, y, r, col) = {
  draw.line(P(x, y - r), P(x + r, y), P(x, y + r), P(x - r, y), close: true, fill: col, stroke: none)
}

#canvas(length: 1cm, {
  draw.rect(P(0, 0), P(W0, H0), fill: white, stroke: none)

  // 大陆底色：SAPV（浅黄）
  poly(af, c-sapv, stroke: rgb("#9E9E9E"), sw: 1pt)
  poly(mg, c-sapv, stroke: rgb("#9E9E9E"), sw: 1pt)

  // ---------- 蓝色 Grid 覆盖区（撒哈拉以南） ----------
  poly(((75,190),(250,195),(255,260),(75,255)), c-grid, stroke: none)
  poly(((140,255),(310,258),(310,320),(140,312)), c-grid, stroke: none)
  poly(((250,195),(440,200),(445,295),(255,300)), c-grid, stroke: none)
  poly(((370,150),(475,175),(460,265),(380,255)), c-grid, stroke: none)
  poly(((355,195),(495,210),(485,265),(430,270),(360,260)), c-grid, stroke: none)
  poly(((300,315),(440,325),(425,415),(310,400)), c-grid, stroke: none)
  poly(((300,400),(385,425),(365,485),(310,470)), c-grid, stroke: none)
  poly(((500,300),(518,295),(518,320),(502,322)), c-grid, stroke: none)
  // 马达加斯加蓝区
  poly(((535,360),(560,355),(562,430),(540,438)), c-grid, stroke: none)

  // ---------- 网格线（电力网络示意） ----------
  let gridbox(x0, y0, x1, y1) = {
    let i = x0
    while i <= x1 {
      draw.line(P(i, y0), P(i, y1), stroke: (paint: rgb("#4A86C0"), thickness: 0.5pt))
      i += 14
    }
    let j = y0
    while j <= y1 {
      draw.line(P(x0, j), P(x1, j), stroke: (paint: rgb("#4A86C0"), thickness: 0.5pt))
      j += 18
    }
  }
  gridbox(78, 192, 246, 250)
  gridbox(270, 202, 432, 292)
  gridbox(382, 200, 480, 260)
  gridbox(160, 262, 304, 314)
  gridbox(305, 322, 432, 410)
  gridbox(306, 405, 380, 470)
  gridbox(532, 362, 558, 430)

  // ---------- 黄色 MG PV / SAPV 覆盖斑块 ----------
  poly(((120,150),(420,148),(455,165),(430,190),(120,190)), c-sapv, stroke: none)
  poly(((88,155),(180,155),(190,185),(85,185)), c-pv, stroke: none)
  poly(((230,230),(360,228),(365,315),(245,310)), c-pv, stroke: none)
  poly(((340,160),(430,165),(440,205),(350,200)), c-pv, stroke: none)
  poly(((185,330),(300,335),(305,425),(200,405)), c-pv, stroke: none)
  poly(((360,330),(420,338),(400,395),(350,385)), c-pv, stroke: none)
  poly(((420,280),(465,290),(455,330),(410,320)), c-pv, stroke: none)

  // ---------- 少量其他技术散点 ----------
  diamond(440, 190, 5, c-wind)
  diamond(452, 210, 5, c-wind)
  diamond(462, 170, 5, c-wind)
  diamond(315, 270, 5, c-hydro)
  diamond(330, 245, 5, c-hydro)
  diamond(290, 350, 5, c-hydro)
  diamond(345, 208, 6, c-diesel)
  diamond(338, 206, 5, c-sadiesel)
  diamond(520, 310, 5, c-wind)

  // ---------- 河流（深蓝粗线） ----------
  draw.line(P(438, 95), P(430, 150), P(420, 205), P(408, 260), P(405, 310), P(410, 345), stroke: (paint: c-river, thickness: 1.6pt))
  draw.line(P(305, 352), P(340, 330), P(375, 325), P(400, 310), stroke: (paint: c-river, thickness: 1.4pt))
  draw.line(P(120, 205), P(160, 230), P(205, 250), P(230, 300), stroke: (paint: c-river, thickness: 1.2pt))

  // ---------- 国界细线（示意） ----------
  let bd(a, b) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: (paint: c-border, thickness: 0.5pt))
  bd((110, 120), (430, 120))
  bd((200, 55), (200, 120))
  bd((300, 50), (300, 120))
  bd((380, 55), (380, 120))
  bd((160, 190), (160, 260))
  bd((250, 190), (250, 300))
  bd((320, 190), (320, 330))
  bd((390, 190), (390, 330))
  bd((440, 180), (420, 330))
  bd((250, 320), (250, 420))
  bd((320, 320), (320, 460))
  bd((380, 330), (360, 470))
  bd((250, 380), (380, 380))
  bd((120, 230), (260, 230))
  bd((120, 280), (190, 280))

  // 重描大陆轮廓
  draw.line(..af.map(p => P(p.at(0), p.at(1))), close: true, fill: none, stroke: (paint: rgb("#8C8C8C"), thickness: 1pt))
  draw.line(..mg.map(p => P(p.at(0), p.at(1))), close: true, fill: none, stroke: (paint: rgb("#8C8C8C"), thickness: 1pt))

  // 北回归线附近的撒哈拉北缘白区示意
  poly(((85,85),(100,55),(440,60),(470,80),(480,110),(470,150),(80,150),(75,110)), c-sapv, stroke: rgb("#B0B0B0"))
  // 撒哈拉内陆少量边界
  bd((150, 70), (150, 140))
  bd((240, 60), (240, 140))
  bd((330, 55), (330, 140))
  bd((410, 70), (400, 140))

  // ---------- 指北针 ----------
  txt(676, 16, "N", size: 10pt)
  draw.line(P(676, 30), P(663, 66), P(676, 57), close: true, fill: black, stroke: none)
  draw.line(P(676, 30), P(689, 66), P(676, 57), close: true, fill: white, stroke: (paint: black, thickness: 0.8pt))

  // ---------- 图例 ----------
  txt(636, 122, "最优配置", size: 12pt, weight: "bold")
  txt(596, 158, "技术", size: 10pt, weight: "bold")
  let leg = (
    ("电网", c-grid), ("微网光伏", c-pv), ("微网风电", c-wind), ("微网水电", c-hydro),
    ("微网柴油", c-diesel), ("独立光伏", c-sapv), ("独立柴油", c-sadiesel),
  )
  for (i, (name, col)) in leg.enumerate() {
    let y = 190 + i * 36
    diamond(582, y, 8, col)
    txt(608, y, name, size: 9pt, anchor: "west")
  }

  // ---------- 比例尺 ----------
  draw.rect(P(48, 512), P(140, 521), fill: black, stroke: (paint: black, thickness: 0.6pt))
  draw.rect(P(140, 512), P(230, 521), fill: white, stroke: (paint: black, thickness: 0.6pt))
  txt(48, 501, "0", size: 8.5pt)
  txt(148, 501, "1,250", size: 8.5pt)
  txt(230, 501, "2,500", size: 8.5pt)
  txt(238, 528, "千米", size: 8.5pt, anchor: "west")
})
