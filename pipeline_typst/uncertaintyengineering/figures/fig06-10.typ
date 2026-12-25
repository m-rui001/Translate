// =====================================================================
// 图 6.10 —— 系统边界内的过程与工件/设备（传感链、存储、基准值）及环境/资源/用户
// 原图：figures/fig06-10.png（787×540）
// 说明：虚线框为系统边界；内嵌“工件设备”框含传感/控制/存储/基准功能块。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 787
#let H = 540
#let wcm = 14.0
#let u = wcm / W
#let P(x, y) = (x * u, -y * u)
#set page(width: wcm * 1cm + 0.50 * 1cm, height: H * u * 1cm + 0.50 * 1cm, margin: 0.25cm)
#set text(font: ("Times New Roman", "Noto Serif SC"), size: 6.5pt, lang: "zh", region: "cn")

#let st(t, paint) = (paint: paint, thickness: t)
#let txt(x, y, s, size: 7.5pt, anchor: "center", fill: black, rot: 0deg) = draw.content(
  P(x, y), text(size: size, fill: fill, lang: "zh", region: "cn", rotate(rot, reflow: true)[#s]), anchor: anchor, padding: 0pt,
)
#let ln(a, b, t: 0.8pt) = draw.line(P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black))
#let arr(a, b, t: 0.9pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (end: "stealth", fill: black, scale: 0.42),
)
#let biarr(a, b, t: 0.9pt) = draw.line(
  P(a.at(0), a.at(1)), P(b.at(0), b.at(1)), stroke: st(t, black),
  mark: (start: "stealth", end: "stealth", fill: black, scale: 0.42),
)
#let ell(cx, cy, rx, ry) = draw.circle(P(cx, cy), radius: (rx * u, ry * u), fill: white, stroke: st(0.8pt, black))
#let block(x0, y0, x1, y1, lines, size: 9.5pt) = {
  draw.rect(P(x0, y0), P(x1, y1), fill: white, stroke: st(0.7pt, black))
  let n = lines.len()
  for (i, s) in lines.enumerate() {
    let yy = (y0 + y1) / 2 + (i - (n - 1) / 2) * (size / 1pt * 1.25 + 3)
    txt((x0 + x1) / 2, yy, s, size: size)
  }
}

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)

  // 系统边界（虚线框）
  draw.rect(P(96, 18), P(838, 424), fill: none, stroke: (paint: black, thickness: 0.7pt, dash: (5pt, 4pt)))
  txt(624, 12, [系统边界], size: 12pt)

  // ---------- 上排：操作数 → 初始状态 → 过程 → 最终状态 → 输出 ----------
  let ss = 1.15   // 缩放系数，使布局适配 787 宽
  // 输入箭头
  arr((8, 70), (114, 70), t: 1.8pt)
  ell(148, 70, 42, 42)
  txt(148, 58, [初始], size: 11pt)
  txt(148, 82, [状态], size: 11pt)
  arr((190, 70), (238, 70))
  // 过程框（带灰三角端帽）
  draw.rect(P(252, 30), P(574, 110), fill: white, stroke: st(1pt, black))
  draw.line(P(252, 30), P(274, 30), P(250, 70), P(274, 110), P(252, 110), close: true, fill: rgb("#555555"), stroke: none)
  draw.line(P(574, 30), P(552, 30), P(576, 70), P(552, 110), P(574, 110), close: true, fill: rgb("#555555"), stroke: none)
  txt(406, 70, [过程], size: 14pt)
  arr((574, 70), (642, 70))
  ell(690, 70, 42, 42)
  txt(690, 58, [最终], size: 11pt)
  txt(690, 82, [状态], size: 11pt)
  arr((732, 70), (838, 70), t: 1.8pt)

  // ---------- 中左：环境椭圆 ----------
  ell(36, 250, 26, 100)
  txt(36, 250, [环境], size: 12pt, rot: 90deg)
  biarr((64, 256), (152, 258), t: 1.2pt)
  // 环境到发散箭头的说明
  ln((96, 284), (74, 284), t: 0.8pt)

  // ---------- 工件/设备 外框 ----------
  draw.rect(P(152, 188), P(444, 392), fill: white, stroke: st(1pt, black))
  txt(292, 414, [工件      设备], size: 12.5pt)

  // 内部功能块
  block(172, 198, 286, 240, ([发送器], [导体]))
  block(338, 198, 428, 240, ([传感器],))
  block(172, 246, 286, 274, ([变换器],))
  block(172, 300, 286, 352, ([换能器、], [转换器]))
  block(338, 312, 428, 352, ([控制器],))
  block(172, 358, 286, 386, ([存储],))
  block(338, 358, 428, 386, ([基准], [值]))
  // 块间连线
  ln((286, 220), (338, 220), t: 0.7pt)
  ln((382, 240), (382, 312), t: 0.7pt)
  ln((236, 240), (236, 246), t: 0.7pt)
  ln((236, 274), (236, 300), t: 0.7pt)
  ln((286, 326), (338, 326), t: 0.7pt)
  ln((236, 352), (236, 358), t: 0.7pt)
  ln((382, 352), (382, 358), t: 0.7pt)

  // ---------- 过程 ↔ 工件设备 的作用/反馈 ----------
  // 工作因素（左）
  biarr((246, 188), (246, 114))
  txt(206, 148, [工作], size: 12pt)
  txt(206, 172, [因素], size: 12pt)
  // 过程反馈（右）
  biarr((270, 190), (270, 116))
  txt(320, 140, [过程], size: 12pt)
  txt(320, 164, [反馈], size: 12pt)
  // Interactions 斜向双箭头
  biarr((410, 196), (492, 114), t: 1pt)
  txt(428, 164, [交互作用], size: 11pt, rot: -40deg)
  // 右侧长竖线
  biarr((482, 392), (420, 116), t: 0.9pt)
  biarr((490, 392), (500, 116), t: 0.9pt)
  biarr((530, 392), (530, 116), t: 0.9pt)

  // ---------- 底部：资源 / 用户 ----------
  ell(180, 492, 130, 34)
  txt(180, 492, [资源], size: 13pt)
  ell(552, 492, 160, 34)
  txt(552, 492, [用户], size: 13pt)
  // 资源 ↔ 工件设备：斜向双箭头 + 竖直双箭头
  biarr((160, 452), (238, 392), t: 1pt)
  biarr((196, 452), (236, 392), t: 0.9pt)
  biarr((274, 456), (274, 392), t: 1.2pt)
  // 用户 ↔ 工件设备 / 过程
  biarr((440, 454), (420, 390), t: 0.9pt)
  biarr((476, 456), (490, 390), t: 0.9pt)
  biarr((566, 448), (620, 392), t: 0.9pt)
  arr((474, 456), (408, 388), t: 0.9pt)
  // 资源/用户到环境的虚线反馈
  ln((96, 392), (52, 340), t: 0.6pt)
})
