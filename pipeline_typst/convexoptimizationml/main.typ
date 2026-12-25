#show "…": it => text(font: "Noto Serif SC", it)
#import "template.typ": *
#import "figures/cetzfigs.typ": *

#show: book

#cover-page()
#title-page()
#toc-page()

#set page(numbering: "i", number-align: center)
#include "chapters/ch00_front.typ"

#set page(numbering: "1", number-align: center)
#counter(page).update(1)

#include "chapters/ch01a.typ"
#include "chapters/ch01b.typ"
#include "chapters/ch01c.typ"
#include "chapters/ch01d.typ"
#include "chapters/ch01e.typ"
#include "chapters/ch01f.typ"
#include "chapters/ch01g.typ"
#include "chapters/ch01h.typ"
#include "chapters/ch01i.typ"
#include "chapters/ch01j.typ"
#include "chapters/ch01k.typ"
#include "chapters/ch01l.typ"
#include "chapters/ch01m.typ"
#include "chapters/ch01n.typ"
#include "chapters/ch01o.typ"
#include "chapters/ch02a.typ"
#include "chapters/ch02b.typ"
#include "chapters/ch02c.typ"
#include "chapters/ch02d.typ"
#include "chapters/ch02e.typ"
#include "chapters/ch02f.typ"
#include "chapters/ch02g.typ"
#include "chapters/ch02h.typ"
#include "chapters/ch02i.typ"
#include "chapters/ch02j.typ"
#include "chapters/ch03a.typ"
#include "chapters/ch03b.typ"
#include "chapters/ch03c.typ"
#include "chapters/ch03d.typ"
#include "chapters/ch03e.typ"
#include "chapters/ch03f.typ"
#include "chapters/ch03g.typ"
#include "chapters/ch03h.typ"
#include "chapters/ch03i.typ"
#include "chapters/ch03j.typ"
#include "chapters/ch03k.typ"
#include "chapters/ch03l.typ"
#include "chapters/ch03m.typ"
#include "chapters/ch03q.typ"
#include "chapters/ch03n.typ"
#include "chapters/ch03o.typ"
#include "chapters/ch03p.typ"
#include "chapters/ch03r.typ"
#include "chapters/ch04a.typ"
#include "chapters/ch04b.typ"
#include "chapters/ch04c.typ"
#include "chapters/ch04d.typ"
