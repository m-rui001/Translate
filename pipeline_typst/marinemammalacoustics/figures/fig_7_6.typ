// 图 7.6：海牛类叫声随个体发育变化（频率调制与基频）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 1136
#let H = 1088
#let u = 0.01074
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 顶部：体型增长剪影箭头；中部：佛罗里达海牛 4 列；下部：安的列斯海牛 4 列
  let sizes = ("128 cm", "132 cm", "192 cm", "205 cm")
  tx(P, 560, 30, "体长 (cm)", size: 10pt)
  arr(P, 180, 150, 1000, 150, paint: ink, thick: 1.2pt)
  for (k, sz) in sizes.enumerate() {
    let cx = 260 + k * 205
    // 海牛剪影（简化椭圆+尾鳍）
    ell(P, cx, 100, 48 + k * 14, 16 + k * 3, fill: ink, stroke: none)
    poly(P, ((cx - 45 - k * 12, 100), (cx - 90 - k * 20, 78), (cx - 80 - k * 17, 100), (cx - 90 - k * 20, 122)), fill: ink, stroke: none)
  }
  tx(P, 100, 205, "佛罗里达海牛", size: 11pt, weight: "bold")
  tx(P, 100, 605, "安的列斯海牛", size: 11pt, weight: "bold")
  let sizes2 = ("106 cm", "128 cm", "190 cm", "199 cm")
  for row in range(0, 2) {
    for k in range(0, 4) {
      let x0 = 95 + k * 260
      let y0 = 240 + row * 420
      sp-panel(P, x0, y0, x0 + 230, y0 + 200, xmin: 0, xmax: 400, ymin: 0, ymax: 12, xt: (0, 200, 400), xl: ("0", "200", "400"), yt: (0, 4, 8, 12), yl: ("0", "4", "8", "12"), xlab: if row == 1 { "时间 (ms)" } else { none }, ylab: if k == 0 { "频率 (kHz)" } else { none }, gray: true, streak: 14, fs: 6pt)
      tx(P, x0 + 115, y0 - 10, if row == 0 { sizes.at(k) } else { sizes2.at(k) }, size: 9pt)
      // 谐波带数量随个体大小变化
      let nh = if row == 0 { 6 - k } else { 5 - k }
      for h in range(0, nh) {
        let f = 1.2 + h * 1.6 + k * 0.3
        curve(P, ((x0 + 12, y0 + 190 - f / 12 * 190), (x0 + 70, y0 + 170 - (f + 0.5) / 12 * 190), (x0 + 140, y0 + 165 - (f + 0.7) / 12 * 190), (x0 + 218, y0 + 190 - (f + 0.3) / 12 * 190)), n: 8, paint: luma(55), thick: 3.2pt)
      }
    }
  }
})
