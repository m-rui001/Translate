// =====================================================================
// 图 7.31 —— 同一程序源代码的三个版本（标识符/非标识符/匿名形式）
// 原图：figures/7.31.png（1404×996 px）
// 三个边框分别展示：去掉关键字与标识符后的骨架、部分还原、完整代码。
// =====================================================================
#import "@preview/cetz:0.5.3": canvas, draw
#let W = 14.0
#let u = W / 1404
#set page(width: W*1cm, height: 996 * u * 1cm, margin: 0pt)
#set text(font: ("Times New Roman", "Noto Sans SC"), size: 9pt, lang: "zh", region: "cn")
#let P(x, y) = (x * u, -y * u)
#let K = rgb("#000000")

#let box1 = (
  "#", "", "#    <   .>", "", "#", "#        13", "#         0", "#         1", "",
  "      (      [],", "        *       )", "", " {", "  ,", "   ;", "",
  " *     =      ;", "   =   (     );", " (     >     )", " {", " *      =      ;", " }", " {",
  " ( =0;  <     ; ++)", " {", "  ( (     [] < '0') ||", "    (     [] > '9'))", "  {",
  "   *      =      ;", "  }", " }", " }", "}",
)
#let box2 = (
  "include  string h", "", "define MAX_CNUM_LEN", "define VALID_CNUM", "define INVALID_CNUM", "",
  "int chk_cnum_valid char cust_num", "            int cnum_status", "", "int i", "   cnum_len", "",
  "cnum_status VALID_CNUM", "cnum_len strlen cust_num", "if cnum_len  MAX_CNUM_LEN",
  "      cnum_status 无效", "", "else", "", "  for i  i  cnum_len i", "",
  "    if  cust_num i", "        cust_num i", "          cnum_status 无效",
)
#let box3 = (
  "#include <string.h>", "", "#define v1 13", "#define v2 0", "#define v3 1", "",
  "int v4(char v5[],", "       int *v6)", "{", "int v7,", "    v8;", "",
  "*v6=v2;", "v8=strlen(v5);", "if (v8 > v1)", " {", "  *v6=v3;", " }", "else", " {",
  " for (v7=0; v7 < v8; v7++)", "  {", "   if ((v5[v7] < '0') ||", "       (v5[v7] > '9'))",
  "    {", "     *v6=v3;", "    }", "  }", " }", "}",
)

#let draw-box(lines, x0, dy, sz) = {
  for (i, ln) in lines.enumerate() {
    if ln != "" {
      draw.content(P(x0, 50 + i * dy), text(font: ("Courier New", "DejaVu Sans Mono"), size: sz, fill: K)[#ln], anchor: "north-west")
    }
  }
}

#context canvas({
  draw.rect(P(0, 0), P(1404, 996), fill: white, stroke: none)
  draw.rect(P(12, 12), P(468, 980), fill: none, stroke: 1.1pt + K)
  draw.rect(P(482, 12), P(929, 980), fill: none, stroke: 1.1pt + K)
  draw.rect(P(943, 12), P(1388, 980), fill: none, stroke: 1.1pt + K)
  draw-box(box1, 22, 28.5, 7.4pt)
  draw-box(box2, 495, 38.5, 7.6pt)
  draw-box(box3, 955, 32.5, 7.4pt)
})
