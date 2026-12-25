// =====================================================================
// 图 13.3 —— 中心静脉置管核对清单示例（Care Team Checklist）
// 原图：fig13.3.png（1246×1271 px）
// 表单式版式：标题框、Purpose/When/By whom 说明框、1–4 项及勾选列。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let W = 14
#let PW = 1246
#let PH = 1271
#let u = W / PW
#set page(width: W * 1cm, height: PH * u * 1cm, margin: 0pt)
#set text(font: "Arial", size: 8.2pt, lang: "en")
#let P(x, y) = (x * u, -y * u)

#let s-thin = (paint: black, thickness: 0.8pt)

// 单个复选框（空心方框）
#let chk(x, y) = {
  draw.rect(P(x, y - 12), P(x + 22, y + 10), stroke: s-thin, fill: none)
}
// 一行文字辅助
#let txt(x, y, body, size: 8.2pt, weight: "regular", anchor: "west") = {
  draw.content(P(x, y), text(size: size, weight: weight)[#body], anchor: anchor)
}

#context canvas({
  draw.rect(P(0, 0), P(PW, PH), fill: white, stroke: none)

  // ---------- 标题框 ----------
  draw.rect(P(285, 12), P(963, 98), stroke: s-thin, fill: none)
  draw.content(P(624, 40), text(size: 10.5pt)[Catheter-related Blood Stream Infection], anchor: "center")
  draw.content(P(624, 78), text(size: 10.5pt)[Care Team Checklist], anchor: "center")

  // ---------- 说明框 ----------
  draw.rect(P(10, 163), P(1238, 259), stroke: s-thin, fill: none)
  txt(27, 188, [Purpose:], weight: "bold")
  txt(27, 213, [When:], weight: "bold")
  txt(27, 239, [By whom:], weight: "bold")
  txt(192, 188, [To work as a team to decrease patient harm from catheter-related blood stream infection])
  draw.content(P(192, 213), [#strong[During all] central venous or central arterial line insertions or re-wires], anchor: "west")
  txt(192, 239, [Bedside nurse])

  // ---------- 1. 日期 ----------
  txt(70, 330, [1.], size: 9.5pt)
  txt(115, 330, [Today's date], size: 9.5pt)
  draw.line(P(855, 345), P(913, 345), stroke: s-thin)
  draw.line(P(925, 350), P(933, 336), stroke: s-thin)
  draw.line(P(968, 345), P(1006, 345), stroke: s-thin)
  draw.line(P(1018, 350), P(1026, 336), stroke: s-thin)
  draw.line(P(1064, 345), P(1112, 345), stroke: s-thin)
  draw.content(P(888, 368), text(size: 9.5pt)[month], anchor: "center")
  draw.content(P(963, 368), text(size: 9.5pt)[day], anchor: "center")
  draw.content(P(1060, 368), text(size: 9.5pt)[year], anchor: "center")

  // ---------- 2. 操作 ----------
  txt(70, 459, [2.], size: 9.5pt)
  txt(115, 459, [Procedure], size: 9.5pt)
  chk(845, 459)
  txt(877, 459, [New line], size: 9.5pt)
  chk(1010, 459)
  txt(1042, 459, [Rewire], size: 9.5pt)

  // ---------- 3. 手术方案 ----------
  txt(70, 588, [3.], size: 9.5pt)
  txt(115, 588, [Procedure regimen], size: 9.5pt)
  chk(845, 588)
  txt(877, 588, [Elective], size: 9.5pt)
  chk(1010, 588)
  txt(1042, 588, [Emergent], size: 9.5pt)

  // ---------- 4. 核对表 ----------
  txt(70, 702, [4.], size: 9.5pt)
  draw.content(P(817, 680), text(size: 9pt)[Yes], anchor: "center")
  draw.content(P(940, 680), text(size: 9pt)[No], anchor: "center")
  draw.content(P(1058, 680), text(size: 9pt)[Don't know], anchor: "center")

  // 勾选三列的统一辅助
  let tick-row(y) = {
    chk(832, y)
    chk(936, y)
    chk(1046, y)
  }

  draw.content(P(115, 745), [#strong[Before the procedure,] did the housestaff:], anchor: "west")
  let row(y, body, bold: false) = {
    if bold {
      draw.content(P(115, y), strong(body), anchor: "west")
    } else {
      draw.content(P(115, y), body, anchor: "west")
    }
    tick-row(y)
  }
  row(784, [Wash hands (Chlorhexidine) immediately prior])
  row(823, [Sterilize procedure site])
  row(862, [Drap the entire PATIENT in a sterile fashion])

  draw.content(P(115, 905), [#strong[During the procedure,] did the housestaff:], anchor: "west")
  row(944, [Use sterile GLOVES])
  row(982, [Use hat, mask and sterile gown])
  row(1021, [Maintain a sterile field])
  row(1070, [Did all personnel assisting with procedure follow])
  row(1108, [the above precautions])

  draw.content(P(115, 1158), [#strong[After the procedure:]], anchor: "west")
  row(1196, [Was a sterile dressing applied to the site])
})
