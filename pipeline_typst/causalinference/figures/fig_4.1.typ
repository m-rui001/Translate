// ============================================================
// 图 4.1 —— 处理组与未处理组的效应定义（原图 960×720；CeTZ 手工重绘）
// ============================================================
#import "vg_kit.typ": *
#raw-page(960, 720, 15.26, (draw, P, base, u) => {
  draw.line(P(490, 137), P(562, 216), P(490, 295), P(418, 216), fill: white, stroke: _stroke, close: true)
  draw.line(P(490, 137), P(562, 216), P(490, 295), fill: luma(190), stroke: _stroke, close: true)
  draw.content(P(490, 65), text(size: base * 0.95pt, [目标人群]), anchor: "center")
  draw.content(P(346, 202), text(size: base * 0.9pt, [Treated]), anchor: "center")
  draw.content(P(624, 202), text(size: base * 0.9pt, [Untreated]), anchor: "center")
  draw.line(P(442, 302), P(346, 382), stroke: _stroke, mark: (end: "stealth", scale: 0.7))
  draw.line(P(538, 302), P(643, 382), stroke: _stroke, mark: (end: "stealth", scale: 0.7))
  draw.content(P(269, 410), text(size: base * 0.9pt, [接受治疗者的效应]), anchor: "center")
  draw.content(P(720, 410), text(size: base * 0.9pt, [未接受治疗者的效应]), anchor: "center")
  draw.line(P(106.0, 562), P(202.0, 483.0), P(202.0, 641.0), fill: white, stroke: _stroke, close: true)
  draw.line(P(413.0, 562), P(317.0, 483.0), P(317.0, 641.0), fill: luma(190), stroke: _stroke, close: true)
  draw.content(P(250, 562), text(size: base * 0.85pt, [vs.]), anchor: "center")
  draw.content(P(106, 684), text(size: base * 0.88pt, $E[Y|A=1]$), anchor: "center")
  draw.content(P(374, 684), text(size: base * 0.88pt, $E[Y^(a=0)|A=1]$), anchor: "center")
  draw.line(P(643.0, 562), P(547.0, 483.0), P(547.0, 641.0), fill: white, stroke: _stroke, close: true)
  draw.line(P(758.0, 562), P(854.0, 483.0), P(854.0, 641.0), fill: luma(190), stroke: _stroke, close: true)
  draw.content(P(691, 562), text(size: base * 0.85pt, [vs.]), anchor: "center")
  draw.content(P(595, 684), text(size: base * 0.88pt, $E[Y^(a=1)|A=0]$), anchor: "center")
  draw.content(P(816, 684), text(size: base * 0.88pt, $E[Y|A=0]$), anchor: "center")
})
