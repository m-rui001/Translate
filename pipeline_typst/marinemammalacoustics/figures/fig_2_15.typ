// 图 2.15：广义螺旋桨空化谱（功率谱密度与 1/3 倍频程带级）
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 511
#let H = 519
#let u = 0.01135
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 左：功率谱密度；右：1/3 倍频程带级
  sp-panel(P, 75, 40, 270, 390, xmin: 1, xmax: 1000, ymin: 0, ymax: 100, xlog: true, xt: (1, 10, 100, 1000), xl: ("1", "10", "100", "1000"), yt: (0, 20, 40, 60, 80, 100), yl: ("0", "20", "40", "60", "80", "100"), xlab: "频率 (Hz)", ylab: "级 (dB re L_S)", ylab-pad: 52, gray: false, title: "功率谱密度")
  sp-panel(P, 350, 40, 490, 390, xmin: 1, xmax: 1000, ymin: 0, ymax: 100, xlog: true, xt: (1, 10, 100, 1000), xl: ("1", "10", "100", "1000"), yt: (0, 20, 40, 60, 80, 100), yl: ("0", "20", "40", "60", "80", "100"), xlab: "频率 (Hz)", ylab: none, gray: false, title: "1/3 倍频程")
  // PSD：低频平缓、叶频峰、高频下降
  curve(P, ((80, 250), (110, 240), (140, 225), (165, 190), (185, 235), (210, 215), (245, 270), (270, 320)), n: 8, paint: ink, thick: 1.4pt)
  // 1/3 倍频程阶梯
  let sv = ((325, 270), (350, 255), (375, 245), (400, 235), (425, 225), (450, 230), (475, 250), (486, 275))
  ln(P, sv, paint: blu, thick: 1.4pt)
  for i in range(0, sv.len() - 1) {
    let a = sv.at(i)
    let b = sv.at(i + 1)
    ln(P, ((a.at(0), a.at(1)), (b.at(0), a.at(1))), paint: blu, thick: 0.8pt)
    ln(P, ((b.at(0), a.at(1)), (b.at(0), b.at(1))), paint: blu, thick: 0.8pt)
  }
  // 参考线 L_S
  ln(P, ((75, 300), (490, 300)), paint: luma(120), thick: 0.7pt, dash: "dashed")
  tx(P, 285, 322, "L_S", size: 9pt)
  // 说明文字
  tx(P, 255, 450, "宽带空化噪声与叶片通过频率单音", size: 7pt)
})
