// xkcd 1132：频率学派 vs 贝叶斯学派（手写 CeTZ 重绘）
#import "@preview/cetz:0.5.3": canvas, draw
#import "../_vec_hug_b2.typ": *
#set page(width: 14cm, height: 21.2cm, margin: 0pt)
#set text(font: ("Comic Sans MS", "Segoe Print", "Noto Sans SC"), size: 8pt)
#let u = 14.0 / 936
// 火柴人：头、身体、双臂、双腿
#let figure(u, cx, cy, arm-l: false, arm-r: false, scale: 1.0) = {
  let r = 38 * scale
  draw.circle(P(u, cx, cy), radius: r * u, fill: white, stroke: 2.6pt + black)
  let ny = cy + r; let by = cy + r + 78 * scale
  ln(u, cx, ny, cx, by, stroke: 2.6pt + black)
  if arm-l { ln(u, cx, ny + 10 * scale, cx - 28 * scale, by - 28 * scale, stroke: 2.4pt + black) }
  if arm-r { ln(u, cx, ny + 10 * scale, cx + 30 * scale, by - 26 * scale, stroke: 2.4pt + black) }
  ln(u, cx, by, cx - 30 * scale, by + 65 * scale, stroke: 2.4pt + black)
  ln(u, cx, by, cx + 30 * scale, by + 65 * scale, stroke: 2.4pt + black)
}
// 探测器（黑色小机器 + 小桌）
#let detector(u, cx, cy) = {
  draw.rect(P(u, cx - 42, cy - 38), P(u, cx + 42, cy + 32), fill: black, stroke: 2pt + black, radius: 5pt)
  // 天线
  ln(u, cx - 16, cy - 38, cx - 16, cy - 56, stroke: 2.4pt + black)
  ln(u, cx + 10, cy - 38, cx + 10, cy - 56, stroke: 2.4pt + black)
  // 白色竖条散热孔
  for k in range(3) { ln(u, cx - 34 + k * 7, cy - 20, cx - 34 + k * 7, cy - 4, stroke: 1.8pt + white) }
  // 桌面与桌腿
  draw.rect(P(u, cx - 48, cy + 32), P(u, cx + 48, cy + 42), fill: white, stroke: 2.2pt + black)
  ln(u, cx - 38, cy + 42, cx - 38, cy + 112, stroke: 2.4pt + black)
  ln(u, cx + 38, cy + 42, cx + 38, cy + 112, stroke: 2.4pt + black)
}
#context canvas({
  bg(u, 936, 1418)
  // 主标题
  txt(u, 468, 38, "DID THE SUN JUST EXPLODE?", size: 22pt)
  txt(u, 468, 82, "(IT'S NIGHT, SO WE'RE NOT SURE.)", size: 19pt)
  // 顶部大框
  draw.rect(P(u, 143, 104), P(u, 793, 640), fill: none, stroke: 2.4pt + black)
  // 左上解释文字
  txt(u, 164, 140, "THIS NEUTRINO DETECTOR MEASURES", size: 15pt, anchor: "west")
  txt(u, 164, 172, "WHETHER THE SUN HAS GONE NOVA.", size: 15pt, anchor: "west")
  // 右侧说明文字
  txt(u, 316, 220, "THEN, IT ROLLS TWO DICE. IF THEY", size: 15pt, anchor: "west")
  txt(u, 316, 252, "BOTH COME UP SIX, IT LIES TO US.", size: 15pt, anchor: "west")
  txt(u, 316, 284, "OTHERWISE, IT TELLS THE TRUTH.", size: 15pt, anchor: "west")
  // 左侧对话
  txt(u, 176, 328, "LET'S TRY.", size: 15pt, anchor: "west")
  txt(u, 176, 360, "DETECTOR! HAS THE", size: 15pt, anchor: "west")
  txt(u, 176, 392, "SUN GONE NOVA?", size: 15pt, anchor: "west")
  // 气泡引线
  pl(u, ((288, 308), (276, 260), (282, 206)), stroke: 1.8pt + black)
  pl(u, ((590, 330), (604, 390), (598, 420)), stroke: 1.8pt + black)
  // 探测器显示 YES 与 ROLL 气泡
  txt(u, 472, 438, "ROLL", size: 15pt)
  draw.circle(P(u, 465, 446), radius: 46 * u, fill: none, stroke: 1.4pt + black)
  txt(u, 468, 492, "YES.", size: 24pt)
  // 向下箭头
  arw(u, 468, 508, 468, 538, stroke: 2pt + black, fill: black, scale: 0.6)
  // 两个人物与探测器
  figure(u, 266, 500, arm-r: true)
  detector(u, 468, 560)
  figure(u, 676, 500)
  // 下排两格
  draw.rect(P(u, 14, 772), P(u, 466, 1398), fill: none, stroke: 2.4pt + black)
  draw.rect(P(u, 496, 772), P(u, 932, 1398), fill: none, stroke: 2.4pt + black)
  txt(u, 80, 752, "FREQUENTIST STATISTICIAN:", size: 14pt, anchor: "west")
  txt(u, 570, 752, "BAYESIAN STATISTICIAN:", size: 14pt, anchor: "west")
  // 左格文字
  txt(u, 30, 806, "THE PROBABILITY OF THIS RESULT", size: 14pt, anchor: "west")
  txt(u, 30, 838, "HAPPENING BY CHANCE IS 1/36 = 0.027.", size: 14pt, anchor: "west")
  txt(u, 30, 880, "SINCE p<0.05, I CONCLUDE", size: 14pt, anchor: "west")
  txt(u, 30, 912, "THAT THE SUN HAS EXPLODED.", size: 14pt, anchor: "west")
  // 右格文字
  txt(u, 660, 830, "BET YOU $50", size: 14pt, anchor: "west")
  txt(u, 660, 862, "IT HASN'T.", size: 14pt, anchor: "west")
  pl(u, ((760, 886), (770, 912), (764, 936)), stroke: 1.8pt + black)
  pl(u, ((58, 950), (74, 982), (72, 1012)), stroke: 1.8pt + black)
  // 人物与探测器
  figure(u, 156, 1052)
  detector(u, 330, 1112)
  detector(u, 590, 1112)
  figure(u, 760, 1052)
})
