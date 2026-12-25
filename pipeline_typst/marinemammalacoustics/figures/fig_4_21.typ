// 图 4.21：哨叫基频轮廓常用测量特征示意
// AI 手写 CeTZ 矢量重绘（坐标按原图像素量取，u = 画布宽 / 原图宽；无位图嵌入、无自动描摹）。
#import "@preview/cetz:0.5.3": canvas, draw
#import "../vlib.typ": *
#let W = 561
#let H = 424
#let u = 0.01111
#let P = make-p(u)
#set page(width: W * u * 1cm, height: H * u * 1cm, margin: 0pt)
#set text(font: CN, size: 7pt, lang: "zh", region: "cn")
#context canvas({
  bg(P, W, H)
  // 哨叫频谱轮廓与参数标注
  sp-panel(P, 65, 40, 530, 300, xmin: 0, xmax: 2, ymin: 0, ymax: 20, xt: (0, 0.5, 1, 1.5, 2), xl: ("0", "0.5", "1.0", "1.5", "2.0"), yt: (0, 5, 10, 15, 20), yl: ("0", "5", "10", "15", "20"), xlab: "时间 (s)", ylab: "频率 (kHz)", gray: false)
  // 哨叫轮廓（先升后平再降）
  let pts = ()
  for i in range(0, 120) {
    let t = i / 119 * 1.7 + 0.15
    let f = 4 + 9 * calc.sin(calc.pi * (t - 0.15) / 1.7) + 2.5 * calc.exp(-calc.pow((t - 1.25) / 0.22, 2))
    pts = pts + ((65 + t / 2 * 465, 300 - f / 20 * 260),)
  }
  ln(P, pts, paint: ink, thick: 3.2pt)
  // 关键点
  for (k, item) in ((125, 260, "A"), (180, 210, "B"), (260, 110, "C"), (370, 100, "D"), (440, 130, "E"), (485, 190, "F"), (230, 160, "G")).enumerate() {
    let (xx, yy, lab) = item
    circ(P, xx, yy, 5, fill: red, stroke: none)
    tx(P, xx + 10, yy - 10, lab, size: 8pt, fill: red)
  }
  // 说明
  tx(P, 300, 350, "A–F：基频轮廓上的测量点", size: 8pt)
  tx(P, 300, 380, "参数：起始/终止频率、峰值频率、时长、拐点", size: 7pt)
})
