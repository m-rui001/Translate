// ============================================================
// 图 14-14：虚拟光源路径追踪伪代码与光线示意（复合图）
// 上半：与图 14-13 相同的伪代码框 + 英文图注 "Figure 14-13..."；
// 下半：Camera、Light Source、1.Hit / 2.Hit / 3.Miss 的光线路径。
// 坐标沿用原图 849×1139 像素。
// ============================================================
#set page(width: 849pt, height: 1139pt, margin: 0pt)
#set text(font: ("Arial", "Noto Sans SC"), lang: "en")
#import "@preview/cetz:0.5.3": canvas, draw
#let P(x, y) = (x, -y)
#let green = rgb(150, 190, 35)
#let blue = rgb(35, 95, 175)
#let yellow = rgb(245, 215, 25)
#let lines = (
  (0, "Initialization...", true),
  (0, "for bounce ∈ {1...MAX_BOUNCES} do", false),
  (28, "Trace(ray);", false),
  (28, "if hit then", false),
  (56, "lightIntensity, lightPdf = SampleLight();", false),
  (56, "radiance += ray.throughput * EvalBrdf() * lightIntensity *", false),
  (84, "CastShadowRay() / lightPdf;", false),
  (56, "if bounce == MAX_BOUNCES then", false),
  (84, "break;", false),
  (56, "brdf, brdfPdf, ray = SampleBrdf();", false),
  (56, "throughput *= brdf / brdfPdf;", false),
  (28, "else", false),
  (56, "radiance += throughput * skyColor;", false),
  (56, "break;", false),
  (28, "Russian roulette ray termination...", true),
  (0, "return radiance;", false),
)

#context canvas(length: 1pt, {
  draw.rect(P(0, 0), P(849, 1139), fill: white, stroke: none)

  // ---------- 上半：伪代码框 ----------
  draw.rect(P(22, 16), P(832, 540), fill: white, stroke: 1.2pt + black)
  let y = 48
  for (ind, txt, grn) in lines {
    let iskw = txt.starts-with("for ") or txt.starts-with("if ") or txt.starts-with("else") or txt.starts-with("return")
    draw.content(P(40 + ind, y), anchor: "west",
      text(font: "Consolas", size: 18.5pt, fill: if grn { rgb(20, 120, 60) } else { black },
        weight: if iskw { "bold" } else { "regular" })[#raw(txt)])
    y += 31
  }
  draw.line(P(14, 558), P(836, 558), stroke: 3pt + rgb(0, 71, 49))

  // ---------- 图注（英文，原图自带）----------
  draw.content(P(22, 578), anchor: "west",
    text(size: 16pt)[#text(weight: "bold")[Figure 14-13.] #text(style: "italic")[The path tracing loop modified to support virtual lights.]])

  // ---------- 下半：光线路径示意 ----------
  // 地面与墙面轮廓（黑色粗线 + 斜线阴影）
  let prof = ()
  for i in range(15) {
    let t = i / 14
    prof += (P(195 + 175 * t, 1000 - 4 * t),)
  }
  for i in range(15) {
    let t = i / 14
    prof += (P(370 + 35 * t, 996 - 68 * calc.sin(t * calc.pi / 2)),)
  }
  for i in range(9) {
    let t = i / 8
    prof += (P(405 + 108 * t, 928 - 4 * t),)
  }
  draw.line(..prof, stroke: 4.5pt + black)
  // 地面阴影斜线
  for k in range(8) {
    let x = 250 + k * 22
    draw.line(P(x, 1002), P(x - 14, 1024), stroke: 2pt + rgb(130, 130, 130))
  }
  // 墙面阴影斜线
  for k in range(5) {
    let x = 425 + k * 24
    draw.line(P(x, 930), P(x + 4, 1010), stroke: 2pt + rgb(130, 130, 130))
  }

  // 相机图标 + 标签
  draw.line(..(P(196, 818), P(222, 792), P(238, 828)), close: true, fill: rgb(235, 235, 235), stroke: 1.4pt + black)
  draw.content(P(182, 794), anchor: "center", text(size: 16pt)[Camera])
  // 灯泡（Light Source）
  draw.circle(P(420, 752), radius: 24, fill: yellow, stroke: 1.5pt + rgb(110, 90, 20))
  draw.rect(P(407, 772), P(433, 792), fill: yellow, stroke: 1.2pt + rgb(110, 90, 20))
  draw.content(P(420, 730), anchor: "center", text(size: 16pt)[Light Source])

  // 1.Hit: 黄色相机光线 -> 地面交点
  let hit1 = (409, 1000)
  draw.line(P(226, 838), P(hit1.at(0), hit1.at(1)), stroke: 2.6pt + yellow, mark: (end: "stealth", scale: 0.85, fill: yellow))
  draw.content(P(430, 972), anchor: "west", text(size: 16pt)[1.Hit])
  // 绿箭头：地面交点 -> 光源
  draw.line(P(hit1.at(0), hit1.at(1)), P(417, 780), stroke: 2.6pt + green, mark: (end: "stealth", scale: 0.85, fill: green))
  // 绿箭头：光源 -> 墙面 2.Hit
  let hit2 = (586, 920)
  draw.line(P(438, 766), P(hit2.at(0), hit2.at(1)), stroke: 2.6pt + green, mark: (end: "stealth", scale: 0.85, fill: green))
  // 蓝色光线：地面交点 -> 墙面 2.Hit -> 3.Miss
  draw.line(P(hit1.at(0), hit1.at(1)), P(hit2.at(0), hit2.at(1)), stroke: 2.6pt + blue, mark: (end: "stealth", scale: 0.85, fill: blue))
  draw.line(P(hit2.at(0), hit2.at(1)), P(626, 738), stroke: 2.6pt + blue, mark: (end: "stealth", scale: 0.85, fill: blue))
  draw.content(P(512, 946), anchor: "west", text(size: 16pt)[2.Hit])
  draw.content(P(640, 746), anchor: "west", text(size: 16pt)[3.Miss])

  draw.line(P(14, 1118), P(836, 1118), stroke: 4pt + rgb(0, 71, 49))
})
