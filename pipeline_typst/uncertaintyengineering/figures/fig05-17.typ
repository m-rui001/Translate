// =====================================================================
// 图 5.17 —— 多工序制造过程（切削/成形/热处理/机加工）及其控制回路
// 原图：figures/fig05-17.png（997×495）
// 说明：上部气泡为各工序设备示意（简化图标），下部为工序流、
//       过程变量反馈与离线多变量控制。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 997
#let H = 495
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7pt, anchor: "center", fill: black) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn")[#s], anchor: anchor, padding: 0pt,
)
#let arr(a, b, t: 1.1pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.45),
)
#let line(a, b, t: 1pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let rbox(x0, y0, x1, y1, fill: white) = draw.rect(P(x0, y0), P(x1, y1), fill: fill, stroke: st(1.1pt, black), radius: 8pt)
// 齿轮示意
#let gear(cx, cy, r, fill) = {
  for i in range(16) {
    let a = i * 22.5deg
    draw.line(
      P(cx + r * calc.cos(a), cy + r * calc.sin(a)),
      P(cx + (r + 5) * calc.cos(a), cy + (r + 5) * calc.sin(a)),
      stroke: st(3.2pt, fill),
    )
  }
  draw.circle(P(cx, cy), radius: r * u, fill: fill, stroke: none)
  draw.circle(P(cx, cy), radius: r * 0.35 * u, fill: white, stroke: none)
}
#let disk(cx, cy, rx, ry, fill) = draw.circle(
  P(cx, cy), radius: (rx * u, ry * u), fill: fill, stroke: none,
)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ---------- 顶部工序气泡（圆角框 + 漏斗引线）----------
  // 切削
  rbox(72, 12, 242, 152)
  txt(157, 26, [切削], size: 8.5pt)
  gear(118, 86, 17, rgb("#4a4a4a"))
  // 棒料圆柱
  draw.rect(P(168, 62), P(232, 80), fill: rgb("#4a4a4a"), stroke: none)
  draw.circle(P(232, 71), radius: 9 * u, fill: rgb("#333333"), stroke: none)
  draw.circle(P(236, 66), radius: 2.5 * u, fill: rgb("#777777"), stroke: none)
  disk(158, 120, 38, 16, rgb("#555555"))
  draw.rect(P(120, 104), P(196, 120), fill: rgb("#555555"), stroke: none)
  draw.circle(P(158, 104), radius: (38 * u, 16 * u), fill: rgb("#666666"), stroke: none)
  // 成形
  rbox(382, 12, 540, 152)
  txt(461, 26, [成形], size: 8.5pt)
  // 3D 打印小件
  draw.rect(P(388, 40), P(414, 58), fill: rgb("#8a8a8a"), stroke: none, radius: 2pt)
  draw.rect(P(388, 58), P(440, 62), fill: rgb("#555555"), stroke: none)
  txt(418, 82, [3D], size: 7pt)
  txt(418, 102, [伺服], size: 7pt)
  txt(418, 122, [压力机], size: 7pt)
  // 压力机主体
  draw.rect(P(440, 44), P(482, 70), fill: rgb("#333333"), stroke: none)
  draw.rect(P(446, 70), P(476, 92), fill: rgb("#888888"), stroke: none)
  for i in range(4) {
    draw.line(P(448 + i * 9, 44), P(448 + i * 9, 90), stroke: st(1.5pt, rgb("#999999")))
  }
  draw.rect(P(448, 92), P(474, 104), fill: rgb("#555555"), stroke: none)
  disk(476, 122, 28, 14, rgb("#666666"))
  // 热处理
  rbox(536, 12, 660, 152)
  txt(599, 26, [热处理], size: 8.5pt)
  // 真空炉：钟罩 + 底座
  draw.circle(P(560, 66), radius: (26 * u, 20 * u), fill: rgb("#777777"), stroke: st(0.8pt, rgb("#444444")))
  draw.rect(P(534, 66), P(586, 104), fill: rgb("#8a8a8a"), stroke: none)
  draw.circle(P(560, 104), radius: (26 * u, 10 * u), fill: rgb("#666666"), stroke: none)
  draw.rect(P(536, 78), P(584, 84), fill: rgb("#444444"), stroke: none)
  txt(560, 122, [真空炉], size: 6.5pt)
  // 电源箱
  draw.rect(P(610, 52), P(646, 96), fill: rgb("#8f8f8f"), stroke: st(0.8pt, rgb("#444444")))
  draw.rect(P(616, 62), P(640, 78), fill: rgb("#555555"), stroke: none)
  draw.circle(P(628, 88), radius: 5 * u, fill: rgb("#e0e0e0"), stroke: none)
  disk(618, 130, 28, 14, rgb("#5a5a5a"))
  // 机加工
  rbox(812, 12, 972, 152)
  txt(892, 26, [机加工], size: 8.5pt)
  gear(834, 62, 15, rgb("#4a4a4a"))
  draw.rect(P(872, 42), P(888, 82), fill: rgb("#666666"), stroke: none)
  draw.rect(P(878, 82), P(892, 96), fill: rgb("#555555"), stroke: none)
  txt(890, 104, [数控铣], size: 7pt)
  disk(892, 128, 30, 16, rgb("#4a4a4a"))
  gear(880, 125, 12, rgb("#3a3a3a"))

  // 漏斗引线（气泡 → 工序节点）
  for (bx, nx) in ((118, 158), (157, 172), (420, 400), (480, 420), (560, 585), (600, 602), (870, 865), (900, 880)) {
    let by = 152
    let ny = 262
    line((bx, by), (nx, ny), t: 0.7pt)
  }

  // ---------- 主流程线 ----------
  line((8, 306), (110, 306))
  arr((102, 306), (144, 306))
  // 节点 1：测量点
  draw.circle(P(90, 306), radius: 8 * u, fill: white, stroke: st(1.1pt, black))
  rbox(144, 262, 198, 350)
  arr((198, 306), (206, 306))
  rbox(206, 262, 312, 350)
  txt(259, 296, [成形], size: 8pt)
  txt(259, 326, [控制], size: 8pt)
  arr((312, 306), (380, 306))
  rbox(380, 262, 436, 350)
  arr((436, 306), (500, 306))
  // 节点 2：温度、时间
  draw.circle(P(513, 306), radius: 8 * u, fill: white, stroke: st(1.1pt, black))
  arr((521, 306), (566, 306))
  rbox(566, 262, 620, 350)
  arr((620, 306), (626, 306))
  rbox(626, 262, 720, 350)
  txt(673, 296, [加工], size: 8pt)
  txt(673, 326, [控制], size: 8pt)
  arr((720, 306), (840, 306))
  rbox(840, 262, 900, 350)
  arr((900, 306), (952, 306))
  draw.circle(P(846, 306), radius: 5 * u, fill: black, stroke: none)

  // 流程标签
  txt(60, 280, [切削], size: 8pt)
  txt(60, 304, [参数], size: 8pt)
  txt(346, 284, [滑块], size: 8pt)
  txt(346, 310, [轨迹], size: 8pt)
  txt(486, 280, [温度、], size: 8pt)
  txt(486, 304, [时间], size: 8pt)
  txt(790, 284, [加工], size: 8pt)
  txt(790, 310, [策略], size: 8pt)

  // ---------- 反馈回路 ----------
  // 性能、过程变量（成形 → 测量）
  line((245, 412), (460, 412), t: 0.9pt)
  arr((460, 412), (460, 350))
  arr((245, 412), (245, 350))
  line((248, 412), (248, 350), t: 0.9pt)
  txt(360, 374, [性能、], size: 8pt)
  txt(360, 398, [过程变量], size: 8pt)

  // 测量过程变量（加工 → 测量）
  line((680, 404), (900, 404), t: 0.9pt)
  arr((680, 404), (680, 350))
  arr((686, 404), (686, 350))
  arr((900, 404), (900, 350))
  txt(790, 376, [测量], size: 8pt)
  txt(790, 400, [过程变量], size: 8pt)

  // 温度节点 → 离线控制
  arr((513, 314), (513, 430))
  // 切削参数节点 → 离线控制
  line((90, 314), (90, 468), t: 0.9pt)
  arr((90, 468), (710, 468))
  // 滑块轨迹 → 离线控制
  arr((298, 350), (298, 430))
  // 离线多变量控制框
  rbox(700, 428, 904, 488, fill: rgb("#f4f4f4"))
  txt(802, 456, [多变量], size: 8pt)
  txt(802, 480, [控制（离线）], size: 8pt)
  // 离线框输出向上到成形控制/加工控制
  line((238, 430), (238, 350), t: 0.9pt)
  line((230, 430), (230, 350), t: 0.9pt)
  line((238, 430), (700, 430), t: 0.9pt)
  arr((230, 430), (230, 350))
  arr((238, 430), (238, 350))
})
