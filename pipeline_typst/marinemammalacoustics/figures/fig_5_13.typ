// 图 5.13：南极海狗与杂交海狗叫声频谱图比较
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 853
#let H = 959
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 4 个大面板：Antarctic fur seal（上两幅）与 hybrid（下两幅）
  let tags = (("南极毛皮海豹", 2), ("南极毛皮海豹", 2), ("混合", 4), ("混合", 4))
  for (k, (lab, dur)) in tags.enumerate() {
    let x0 = 150
    let y0 = 45 + k * 225
    sp-panel(P, x0, y0, x0 + 620, y0 + 180, xmin: 0, xmax: dur, ymin: 0, ymax: 12, xt: (0, dur * 0.5, dur), xl: ("0", str(dur * 0.5), str(dur)), yt: (0, 4, 8, 12), yl: ("0", "4", "8", "12"), xlab: "时间 (s)", ylab: "频率 (kHz)", title: lab + " " + if calc.rem(k, 2) == 0 { "A" } else { "B" }, streak: 28)
    for j in range(0, 6) {
      let fy = 1.5 + j * 1.4
      curve(P, ((x0 + 15, y0 + 160 - fy / 12 * 160), (x0 + 150, y0 + 150 - fy / 12 * 160), (x0 + 350, y0 + 160 - fy / 12 * 160), (x0 + 600, y0 + 150 - fy / 12 * 160)), n: 8, paint: luma(55), thick: 3pt)
    }
    // 音符/脉冲段
    for j in range(0, 12) {
      let xx = x0 + 340 + j * 20
      ln(P, ((xx, y0 + 50), (xx, y0 + 160)), paint: luma(60), thick: 2pt)
    }
  }
})
