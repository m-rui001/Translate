# -*- coding: utf-8 -*-
"""Minimal TeXmacs (2.x) markup parser -> AST."""
import re

class Node:
    __slots__=('kind','name','args','body','text')
    def __init__(self, kind, name=None, args=None, body=None, text=None):
        self.kind=kind; self.name=name; self.args=args or []; self.body=body; self.text=text
    def __repr__(self):
        if self.kind=='text': return f'T({self.text!r})'
        if self.kind=='sym': return f'S({self.name})'
        return f'N({self.name},args={len(self.args)},body={self.body is not None})'

def _match_gt(s, i):
    """i points at '<'. Return index of matching '>' (angle-depth aware)."""
    depth=0; n=len(s)
    while i<n:
        c=s[i]
        if c=='<': depth+=1
        elif c=='>':
            depth-=1
            if depth==0: return i
        i+=1
    return -1

def _split_args(inner):
    """split top-level | of tag inner content, respecting <...>."""
    args=[]; cur=[]; depth=0; i=0; n=len(inner)
    while i<n:
        c=inner[i]
        if c=='<':
            depth+=1; cur.append(c)
        elif c=='>':
            depth-=1; cur.append(c)
        elif c=='|' and depth==0:
            args.append(''.join(cur)); cur=[]; 
        else:
            cur.append(c)
        i+=1
    args.append(''.join(cur))
    return args

def parse(s):
    nodes, i = _parse_seq(s, 0, None)
    return nodes

def _parse_seq(s, i, stop):
    nodes=[]; buf=[]; n=len(s)
    def flush():
        if buf:
            nodes.append(Node('text', text=''.join(buf))); buf.clear()
    while i<n:
        if stop and s.startswith('</'+stop+'>', i):
            flush(); return nodes, i+len('</'+stop+'>')
        c=s[i]
        if c=='\\':
            # text-level escapes
            if i+1<n:
                # symbol \<name\>
                if s.startswith('\\<', i):
                    j=s.find('\\>', i+2)
                    if j>=0:
                        flush(); nodes.append(Node('sym', name=s[i+2:j])); i=j+2; continue
                nxt=s[i+1]
                # TeXmacs escaped characters / control symbols
                if nxt in 'VUPQ ' or nxt in '\\|' or nxt=='<':
                    flush(); nodes.append(Node('text', text='\\'+nxt)); i+=2; continue
                if nxt==';':
                    i+=2; continue
                # unknown backslash: keep literal
                buf.append(s[i]); i+=1; continue
            buf.append(c); i+=1; continue
        if c=='<':
            # block open <\name|args> or <\name>
            if i+1<n and s[i+1]=='\\':
                j=_match_gt(s, i)
                if j<0: buf.append(c); i+=1; continue
                inner=s[i+2:j]  # after <\
                parts=_split_args(inner)
                name=parts[0].strip()
                if not name:
                    buf.append(s[i:j+1]); i=j+1; continue
                args=[parse(a) for a in parts[1:]]
                flush()
                body, i2 = _parse_seq(s, j+1, name)
                nodes.append(Node('block', name=name, args=args, body=body))
                i=i2; continue
            j=_match_gt(s, i)
            if j<0: buf.append(c); i+=1; continue
            inner=s[i+1:j]
            if inner.startswith('/'):
                flush(); return nodes, i  # shouldn't happen
            if inner.startswith('|'):
                flush(); nodes.append(Node('sep', name=inner[1:].strip())); i=j+1; continue
            parts=_split_args(inner)
            name=parts[0].strip()
            if not name:
                buf.append(s[i:j+1]); i=j+1; continue
            args=[parse(a) for a in parts[1:]]
            flush(); nodes.append(Node('tag', name=name, args=args)); i=j+1; continue
        buf.append(c); i+=1
    flush()
    return nodes, i

def load_tm(path):
    raw=open(path,'rb').read()
    try: s=raw.decode('utf-8')
    except UnicodeDecodeError: s=raw.decode('latin-1')
    s=s.replace('\r\n','\n').replace('\r','\n')
    return s

def get_body(s):
    """return body substring if present else s."""
    # find <\body> ... </body>
    m=re.search(r'<\\body(?:\|[^>]*)?>', s)
    if not m: return s
    start=m.end()
    end=s.find('</body>', start)
    return s[start:end] if end>=0 else s[start:]
