// =====================================================================
// 图 6.64 —— 应用医学三维诊断流程（CT 或 MRI）获取 DICOM 数据
// 原图：figures/fig6.64.jpg（510×407）
// 结构：轴测视角的 CT/MRI 扫描仪：灰色机架、浅绿内圈与检查孔，
//       下方检查床（蓝灰台面 + 灰色波纹升降底座）；患者平躺于孔中。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#import "_kit.typ": kit, st, ink

#let W = 510
#let H = 407
#let kit = kit(W, H, wcm: 11.0)
#let (P, rect, circle, ln, pl, txt, u, ell) = (kit.P, kit.rect, kit.circle, kit.ln, kit.pl, kit.txt, kit.u, kit.ell)

#set page(width: 11.0cm, height: H * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 8pt, lang: "zh", region: "cn")

#let mgrey = rgb("#c8c8c8")
#let mgrey2 = rgb("#9a9a9a")
#let dgrey = rgb("#6a6a6a")
#let lgreen = rgb("#a8d8b0")
#let mgreen = rgb("#8ac898")
#let bedc = rgb("#b8c8c8")

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // ================= 机架 =================
  // 外圈（浅灰圆环，轴测椭圆）
  ell(150, 150, 116, 132, fill: mgrey, stroke: 0.8pt + rgb("#777777"))
  // 内圈（浅绿）
  ell(150, 156, 84, 100, fill: lgreen, stroke: 0.7pt + mgreen)
  // 深绿外环带（下方）
  ell(150, 156, 100, 114, fill: rgb("#b8e0c0"), stroke: 0.5pt + mgreen)
  ell(150, 156, 84, 100, fill: lgreen, stroke: 0.7pt + mgreen)
  // 检查孔（黑色）
  ell(150, 168, 52, 64, fill: rgb("#1a1a1a"), stroke: 0.8pt + rgb("#333333"))
  // 孔内壁亮边
  ell(150, 168, 46, 58, fill: rgb("#2a2a2a"), stroke: 0.6pt + rgb("#555555"))

  // 机架左侧阴影与接缝
  draw.arc(P(150, 150), start: 120deg, stop: 240deg, radius: 110 * u, stroke: st(rgb("#8a8a8a"), 2.2pt))
  ln((34, 150), (56, 150), stroke: st(rgb("#8a8a8a"), 2.0pt))
  // 机架下底座（灰）
  pl(((30, 230), (150, 288), (282, 244), (282, 288), (150, 344), (30, 282)), close: true, fill: rgb("#b0b0b0"), stroke: 0.8pt + rgb("#777777"))
  // 侧面深灰弧形
  pl(((30, 230), (56, 250), (60, 300), (30, 282)), close: true, fill: rgb("#8a8a8a"), stroke: 0.6pt + rgb("#666666"))

  // 机架小面板（左上黑框）
  draw.rect(P(60, 106), P(94, 138), fill: rgb("#b0b0b0"), stroke: 0.8pt + rgb("#777777"))
  draw.rect(P(68, 114), P(86, 130), fill: rgb("#2a2a2a"), stroke: none)

  // 患者：平躺（头在右、脚在左），头朝孔内
  // 身体（白袍）
  pl(((132, 186), (190, 176), (268, 196), (290, 210), (284, 226), (250, 224), (180, 210), (132, 204)), close: true, fill: rgb("#f0f0f0"), stroke: 0.7pt + rgb("#888888"))
  // 橙色头部
  ell(286, 202, 14, 12, fill: rgb("#e8a070"), stroke: 0.6pt + rgb("#a06a40"))
  // 腿/脚（左，肤色）
  pl(((132, 192), (116, 196), (108, 214), (120, 222), (136, 212)), close: true, fill: rgb("#e8a070"), stroke: 0.6pt + rgb("#a06a40"))
  ell(112, 202, 7, 9, fill: rgb("#e8a070"), stroke: 0.6pt + rgb("#a06a40"))

  // ================= 检查床 =================
  // 床面（蓝灰平板，向右延伸）
  pl(((140, 228), (428, 232), (462, 216), (188, 212)), close: true, fill: bedc, stroke: 0.8pt + rgb("#7a8a8a"))
  // 床侧面
  pl(((140, 228), (428, 232), (428, 244), (140, 240)), close: true, fill: rgb("#8a9a9a"), stroke: 0.8pt + rgb("#6a7a7a"))
  pl(((428, 232), (462, 216), (462, 228), (428, 244)), close: true, fill: rgb("#7a8a8a"), stroke: 0.8pt + rgb("#6a7a7a"))
  // 床面上的黄色床垫小条
  draw.rect(P(190, 214), P(288, 222), fill: rgb("#e0c040"), stroke: none)

  // 底座：波纹风箱（灰色横向折叠）
  for k in range(6) {
    let y = 270 + k * 20
    let w0 = 280 - k * 6
    let x0 = 236 + k * 3
    pl(((x0, y), (x0 + w0, y - 20), (x0 + w0 + 8, y - 8), (x0 + 8, y + 12)), close: true, fill: if calc.rem(k, 2) == 0 { rgb("#c8c8c8") } else { rgb("#b0b0b0") }, stroke: 0.6pt + rgb("#888888"))
  }
  // 底座底板
  pl(((262, 380), (400, 402), (508, 350), (470, 336), (360, 372)), close: true, fill: rgb("#9a9a9a"), stroke: 0.7pt + rgb("#777777"))

  // 右侧小显示屏（机架旁）
  draw.rect(P(104, 100), P(144, 124), fill: rgb("#e8e8e8"), stroke: 0.7pt + rgb("#999999"))
  draw.rect(P(310, 70), P(358, 96), fill: rgb("#e8e8e8"), stroke: 0.7pt + rgb("#999999"))
  draw.rect(P(316, 75), P(352, 91), fill: rgb("#3a6a8a"), stroke: none)
})
