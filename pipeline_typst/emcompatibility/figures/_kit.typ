// ============================================================
//  emcompatibility 插图 CeTZ 重绘公用工具
//  - 坐标沿用原图像素（左上原点、y 向下），u = 画布宽cm / 原图宽px；
//  - 每图先画满幅白色底板固定包围盒；
//  - 所有文字先 text(...) 再交给 draw.content（CeTZ 0.5.x 规则）；
//  - 所有工具函数的第一个参数均为 u。
// ============================================================
#import "@preview/cetz:0.5.3": canvas, draw

#let ink = rgb("#222222")
#let gray = rgb("#777777")
#let lgray = rgb("#c4c4c4")
#let gridc = rgb("#9a9a9a")
#let blue = rgb("#1f4e9c")
#let red = rgb("#c0392b")
#let green = rgb("#2e7d32")
#let orange = rgb("#d97706")
#let cyan = rgb("#1f8a9c")
#let dgray = rgb("#3a3a3a")

#let st(col, t, dash: none) = {
  if dash == none { (paint: col, thickness: t) } else { (paint: col, thickness: t, dash: dash) }
}

#let P(u, x, y) = (x * u, -y * u)
#let rect(u, x0, y0, x1, y1, fill: none, stroke: none, radius: 0pt) = {
  draw.rect(P(u, x0, y0), P(u, x1, y1), fill: fill, stroke: stroke, radius: radius)
}
#let circ(u, x, y, r, fill: none, stroke: none) = {
  draw.circle(P(u, x, y), radius: r * u, fill: fill, stroke: stroke)
}
#let ln(u, a, b, stroke: auto, mark: none, dash: none) = {
  if stroke == auto { stroke = st(ink, 0.6pt, dash: dash) }
  draw.line(P(u, a.at(0), a.at(1)), P(u, b.at(0), b.at(1)), stroke: stroke, mark: mark)
}
#let arr(u, a, b, col: ink, t: 0.7pt, scale: 0.5, both: false, dash: none) = {
  let m = if both { (start: "stealth", end: "stealth", scale: scale, fill: col) } else { (end: "stealth", scale: scale, fill: col) }
  draw.line(P(u, a.at(0), a.at(1)), P(u, b.at(0), b.at(1)), stroke: st(col, t, dash: dash), mark: m)
}
#let pl(u, pts, stroke: auto, fill: none, close: false, dash: none) = {
  if stroke == auto { stroke = st(ink, 0.7pt, dash: dash) }
  draw.line(..pts.map(p => P(u, p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
}
#let curve(u, pts, stroke: auto, fill: none, close: false, dash: none) = {
  if stroke == auto { stroke = st(ink, 0.9pt, dash: dash) }
  draw.catmull(..pts.map(p => P(u, p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
}
#let bez(u, pts, stroke: auto, fill: none, close: false) = {
  if stroke == auto { stroke = st(ink, 0.9pt) }
  draw.bezier(..pts.map(p => P(u, p.at(0), p.at(1))), stroke: stroke, fill: fill, close: close)
}
// 数学公式中可直接使用、无需加引号的多字母记号
#let _math_known = (
  "mu","Omega","delta","lambda","pi","angle","degree","sqrt","frac","dot","times","div",
  "approx","le","ge","ne","lt","gt","sum","product","integral","infinity","inf","alpha",
  "beta","gamma","theta","phi","omega","sigma","rho","tau","epsilon","varepsilon","partial",
  "nabla","to","arrow","rarrow","larrow","quad","wide","thin","med","thick","space",
  "upright","bold","italic","serif","sans","mono","cal","frak","bb","display","inline","script",
  "op","limits","prime","hat","tilde","bar","abs","floor","ceil","round","min","max","log","ln",
  "exp","sin","cos","tan","cot","sec","csc","arcsin","arccos","arctan","sinh","cosh","tanh","Re",
  "Im","mod","rem","gcd","lcm","binom","mat","cases","vec","norm","lr","mid","above","below",
  "cancel","overbrace","underbrace","highlight","rect","circle","box","place","hide","scale",
  "rotate","move","repeat","stack","grid","attach","accent","underline","overline","strike",
  "primes","scripts","stretch","paren","bracket","brace","eval","str","type","sym","math",
)
#let _is_alpha(c) = (c >= "a" and c <= "z") or (c >= "A" and c <= "Z")
#let _is_digit(c) = c >= "0" and c <= "9"

// 把来源里的 LaTeX 习惯写法整理成 Typst 数学语法：
// 去掉 \text/\mathrm 等包装、花括号改圆括号、未知多字母标识符加引号。
#let _fix_math(s) = {
  let cs = s.clusters()
  let n = cs.len()
  let out = ""
  let i = 0
  while i < n {
    let c = cs.at(i)
    if c == "\"" {
      out += c
      i += 1
      while i < n {
        out += cs.at(i)
        if cs.at(i) == "\"" { i += 1; break }
        i += 1
      }
    } else if c == "\\" {
      i += 1
      if i < n {
        if cs.at(i) == "/" {
          out += "/"
          i += 1
        } else if _is_alpha(cs.at(i)) {
          let cmd = ""
          while i < n and _is_alpha(cs.at(i)) {
            cmd += cs.at(i)
            i += 1
          }
          if not (cmd in ("text", "mathrm", "operatorname", "mathbf", "mathit", "mathsf", "mathtt", "boldsymbol")) {
            out += cmd
          }
        } else {
          out += cs.at(i)
          i += 1
        }
      }
    } else if c == "{" {
      out += "("
      i += 1
    } else if c == "}" {
      out += ")"
      i += 1
    } else if _is_alpha(c) {
      let run = ""
      while i < n and (_is_alpha(cs.at(i)) or _is_digit(cs.at(i))) {
        run += cs.at(i)
        i += 1
      }
      if run.len() == 1 or run in _math_known {
        out += run
      } else {
        out += "\"" + run + "\""
      }
    } else {
      out += c
      i += 1
    }
  }
  out
}

// 将含 $...$ 的字符串拆成普通文本片段与数学公式片段，避免把普通文本当标记解析。
#let _render_math_text(s) = {
  let parts = ()
  let buf = ""
  let in_math = false
  for ch in s.clusters() {
    if ch == "$" {
      if buf != "" {
        parts.push(if in_math { eval(_fix_math(buf), mode: "math") } else { [#buf] })
      }
      buf = ""
      in_math = not in_math
    } else {
      buf += ch
    }
  }
  if buf != "" {
    parts.push(if in_math { eval(_fix_math(buf), mode: "math") } else { [#buf] })
  }
  parts.fold([], (a, b) => a + b)
}

#let txt(u, x, y, body, size: 7pt, fill: ink, anchor: "center", weight: "regular", style: "normal", angle: 0deg) = {
  let body = if type(body) == str and body.contains("$") { _render_math_text(body) } else { body }
  let c = text(size: size, fill: fill, weight: weight, style: style, body)
  if angle != 0deg { c = rotate(angle, reflow: true, c) }
  let a = if anchor == "left" { "west" } else if anchor == "right" { "east" } else if anchor == "top" { "north" } else if anchor == "bottom" { "south" } else { anchor }
  draw.content(P(u, x, y), anchor: a, c)
}
#let axes(u, ax, ay, lenx, leny, t: 0.7pt, col: ink) = {
  draw.line(P(u, ax, ay), P(u, ax + lenx, ay), stroke: st(col, t), mark: (end: "stealth", scale: 0.5, fill: col))
  draw.line(P(u, ax, ay), P(u, ax, ay - leny), stroke: st(col, t), mark: (end: "stealth", scale: 0.5, fill: col))
}
#let dbox(u, x0, y0, x1, y1, col: dgray, t: 0.6pt, dash: (4pt, 3pt)) = {
  draw.rect(P(u, x0, y0), P(u, x1, y1), stroke: st(col, t, dash: dash), fill: none)
}
#let dot(u, x, y, r: 1.8, fill: ink) = circ(u, x, y, r, fill: fill)

// 统一图形入口：body 是一个接收 u 的函数
#let fig(W, H, wcm, body) = {
  let u = wcm / W
  set page(width: wcm * 1cm, height: H * u * 1cm, margin: 0pt)
  set text(font: ("Times New Roman", "Noto Sans SC"), size: 7pt, lang: "zh", region: "cn")
  context canvas(length: 1cm, {
    draw.rect((0pt, 0pt), (W * u * 1cm, -H * u * 1cm), fill: white, stroke: none)
    body(u)
  })
}
