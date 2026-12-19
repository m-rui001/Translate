# -*- coding: utf-8 -*-
import os, re, json
from bs4 import BeautifulSoup, NavigableString, Tag
import sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from extract import inline, squash, Ctx, HTML, OUT

def paras(el, ctx):
    out = []
    for p in el.find_all("p", recursive=True):
        t = inline(p, ctx)
        t = re.sub(r"\s+", " ", t).strip()
        if t:
            out.append(t)
    return out

def main():
    ctx = Ctx()
    front = {}
    # Foreword
    s = BeautifulSoup(open(os.path.join(HTML, "Frontmatter_003.xhtml"), encoding="utf-8").read(), "html.parser")
    body = s.find("div", class_="ForewordBody")
    front["foreword"] = {"title": "Editors’ Foreword", "paras": paras(body, ctx), "signers": [squash(x.get_text()) for x in s.find_all("div", class_="AuthorName")]}
    # Overview
    s = BeautifulSoup(open(os.path.join(HTML, "Frontmatter_004.xhtml"), encoding="utf-8").read(), "html.parser")
    body = s.find("div", class_="PrefaceBody")
    front["overview"] = {"title": "Overview of the Book", "paras": paras(body, ctx)}
    # Acknowledgments
    s = BeautifulSoup(open(os.path.join(HTML, "Frontmatter_005.xhtml"), encoding="utf-8").read(), "html.parser")
    ps = [inline(p, ctx) for p in s.find_all("p")]
    front["acknowledgments"] = {"title": "Acknowledgments", "paras": [re.sub(r"\s+", " ", p).strip() for p in ps if p.strip()]}
    # Contributors
    s = BeautifulSoup(open(os.path.join(HTML, "Frontmatter_007.xhtml"), encoding="utf-8").read(), "html.parser")
    contribs = []
    for ag in s.find_all("div", class_="AuthorGroup"):
        nm = ag.find("span", class_="AuthorName")
        name = squash(nm.get_text(" ", strip=True)) if nm else ""
        affs = [squash(a.get_text(" ", strip=True)) for a in ag.find_all("div", class_="AffiliationText")]
        if name:
            contribs.append({"name": name, "affiliations": affs})
    front["contributors"] = contribs
    # Parts
    parts = []
    roman = ["I", "II", "III", "IV", "V", "VI"]
    for idx in range(1, 7):
        p = os.path.join(HTML, f"978-3-031-48359-2_Part_{idx}_BookFrontMatter.xhtml")
        s = BeautifulSoup(open(p, encoding="utf-8").read(), "html.parser")
        h1 = s.find("h1")
        label = squash(h1.get_text(" ", strip=True)) if h1 else f"Part {roman[idx-1]}"
        pt = s.find("h1", class_="PrefaceTitle")
        title = squash(pt.get_text(" ", strip=True)) if pt else ""
        pb = s.find("div", class_="PrefaceBody")
        # collect paragraphs directly
        parlist = []
        if pb:
            for x in pb.find_all("p", class_="Para"):
                t = re.sub(r"\s+", " ", inline(x, ctx)).strip()
                if t:
                    parlist.append(t)
        parts.append({"idx": idx, "label": label, "title": title, "paras": parlist})
    front["parts"] = parts
    # Index
    s = BeautifulSoup(open(os.path.join(HTML, "Backmatter_001.xhtml"), encoding="utf-8").read(), "html.parser")
    letters = []
    for sec in s.find_all("section", class_="IndexDiv"):
        h = sec.find("h2")
        letter = squash(h.get_text(" ", strip=True)) if h else ""
        entries = []
        for li in sec.find_all("li", class_="PrimaryIE"):
            sp = li.find("span")
            pn = li.find("span", class_="IndexPageNumbers")
            pages = squash(pn.get_text(" ", strip=True)) if pn else ""
            if pn is not None:
                pn.extract()
            term = squash(li.get_text(" ", strip=True))
            entries.append({"term": term, "pages": pages})
        letters.append({"letter": letter, "entries": entries})
    front["index"] = letters
    front["tokens"] = ctx.tokens
    json.dump(front, open(os.path.join(OUT, "front.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("foreword paras", len(front["foreword"]["paras"]), "overview", len(front["overview"]["paras"]), "ack", len(front["acknowledgments"]["paras"]))
    print("contributors", len(contribs), "parts", [(x["label"], x["title"], len(x["paras"])) for x in parts])
    print("index letters", len(letters), "entries", sum(len(l["entries"]) for l in letters), "tokens", len(ctx.tokens))
    print("sample index:", letters[0]["entries"][:2])

if __name__ == "__main__":
    main()
