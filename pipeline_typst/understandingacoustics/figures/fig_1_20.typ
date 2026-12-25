// 图 1.20：内阻 R_int 的声源驱动负载 V_load 的等效电路（端子 b、c 与输出电压 V_out）
#set page(width: 14cm, height: 7.97cm, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), size: 16pt, lang: "zh")
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 1080
#let H = 615
#let u = 14 / W
#let P(x, y) = (x * u, -y * u)
#let ink = luma(20)

#context canvas({
  draw.rect(P(0, 0), P(W, H), fill: white, stroke: none)
  // 左侧端子与连线
  draw.circle(P(35, 130), radius: 8 * u, fill: white, stroke: 2pt + ink)
  draw.circle(P(35, 480), radius: 8 * u, fill: white, stroke: 2pt + ink)
  draw.content(P(12, 130), anchor: "east", text(size: 18pt, style: "italic", fill: ink)[b])
  draw.content(P(12, 480), anchor: "east", text(size: 18pt, style: "italic", fill: ink)[c])
  draw.line(P(35, 130), P(210, 130), stroke: 2pt + ink)
  draw.line(P(35, 480), P(210, 480), stroke: 2pt + ink)
  // 内阻 R_int（矩形框）
  draw.rect(P(210, 88), P(350, 172), stroke: 2pt + ink)
  draw.content(P(280, 60), anchor: "center", text(size: 18pt, style: "italic", fill: ink)[R_int])
  draw.line(P(350, 130), P(660, 130), stroke: 2pt + ink)
  draw.line(P(660, 130), P(660, 480), stroke: 2pt + ink)
  // 声源（圆内正弦符号）
  draw.circle(P(480, 305), radius: 70 * u, stroke: 2pt + ink)
  draw.line(P(480, 305), P(480, 480), stroke: 2pt + ink)
  draw.line(P(480, 130), P(480, 235), stroke: 2pt + ink)
  let sinpts = range(0, 41).map(i => {
    let a = i * 2 * calc.pi / 40
    P(480 + 45 * calc.cos(a) - 22, 305 + 30 * calc.sin(a) * calc.cos(a) * 1.6)
  })
  draw.line(..sinpts, stroke: 2pt + ink)
  // 端子 d、e 与负载 R_load
  draw.circle(P(660, 130), radius: 8 * u, fill: white, stroke: 2pt + ink)
  draw.circle(P(660, 480), radius: 8 * u, fill: white, stroke: 2pt + ink)
  draw.content(P(680, 130), anchor: "west", text(size: 18pt, style: "italic", fill: ink)[d])
  draw.content(P(680, 480), anchor: "west", text(size: 18pt, style: "italic", fill: ink)[e])
  draw.line(P(660, 130), P(880, 130), stroke: 2pt + ink)
  draw.line(P(660, 480), P(880, 480), stroke: 2pt + ink)
  draw.rect(P(880, 90), P(1000, 170), stroke: 2pt + ink)
  draw.line(P(880, 170), P(880, 480), stroke: 2pt + ink)
  // 输出电压 V_out 标注
  draw.line(P(790, 180), P(790, 430), stroke: 1.8pt + ink)
  draw.line(P(790, 180), P(783, 196), stroke: 1.8pt + ink)
  draw.line(P(790, 180), P(797, 196), stroke: 1.8pt + ink)
  draw.line(P(790, 430), P(783, 414), stroke: 1.8pt + ink)
  draw.line(P(790, 430), P(797, 414), stroke: 1.8pt + ink)
  draw.content(P(760, 305), anchor: "east", text(size: 18pt, style: "italic", fill: ink)[V_out])
  draw.content(P(1015, 130), anchor: "west", text(size: 18pt, style: "italic", fill: ink)[V_load])
  // V_osc 标注
  draw.content(P(480, 595), anchor: "center", text(size: 18pt, style: "italic", fill: ink)[V_osc])
})
