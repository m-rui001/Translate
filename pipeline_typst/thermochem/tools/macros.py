# -*- coding: utf-8 -*-
import os, sys
from tmparse import Node, load_tm, parse, get_body

MATH_TAGS = set('''rsub rsup rprime rsubsup frac dfrac tfrac sqrt around around* big pd Pd bpd bPd
dvar dbar dif dq dw chem chemspec st A B C Delsub Del E fug g G K P m sups subs tx
wide with space rsupout lsup timesten text math above below locus dbar dvar sur sys eq f dp
pha phb gas liquid solid sln sol mix dil rxn mol V onehalf jn ljn lljn mue kT kHB kHi
Rsix Eeq Ej P upOmega per rf denom rprime'''.split())

def build_macros(style_path):
    s=load_tm(style_path)
    nodes=parse(get_body(s))
    out={}
    def walk(ns):
        for n in ns:
            if n.kind in ('tag','block') and n.name=='assign' and len(n.args)>=2:
                nm_nodes=n.args[0]
                nm=''.join(x.text for x in nm_nodes if x.kind=='text').strip()
                defn=n.args[1]
                if defn and defn[0].kind in ('tag','block') and defn[0].name=='macro':
                    m=defn[0]
                    if m.kind=='block':
                        params=[]; body=m.body or []
                        for a in (m.args or []):
                            params.append(''.join(x.text for x in a if x.kind=='text').strip())
                    else:
                        args=m.args or []
                        if not args: continue
                        body=args[-1]
                        params=[]
                        for a in args[:-1]:
                            params.append(''.join(x.text for x in a if x.kind=='text').strip())
                    out[nm]=(params, body)
                elif defn and defn[0].kind=='text':
                    pass
            if n.kind=='block' and n.body:
                walk(n.body)
    walk(nodes)
    return out

def _subst(nodes, mapping, depth=0):
    """replace <arg|name> nodes using mapping name->list[Node]."""
    if depth>30: return nodes
    out=[]
    for n in nodes:
        if n.kind in ('tag','block') and n.name=='arg' and n.args:
            nm=''.join(x.text for x in n.args[0] if x.kind=='text').strip()
            if nm in mapping:
                out.extend(_subst(mapping[nm], mapping, depth+1)); continue
            # also if it's a blockarg with body?
        if n.kind=='sym' or n.kind=='text':
            out.append(n); continue
        # clone with substituted args/body
        args=[_subst(a, mapping, depth+1) for a in (n.args or [])]
        body=_subst(n.body, mapping, depth+1) if n.body is not None else None
        out.append(Node(n.kind, name=n.name, args=args, body=body, text=n.text))
    return out

SKIP_EXPAND={'equation-cov2','macro','arg','assign','math'}

def expand(nodes, macros, depth=0):
    if depth>25: return nodes
    out=[]
    for n in nodes:
        if n.kind in ('tag','block') and n.name in macros and n.name not in SKIP_EXPAND:
            params, body = macros[n.name]
            # supplied args
            supplied=list(n.args or [])
            mapping={}
            for k,p in enumerate(params):
                if k < len(supplied): mapping[p]=supplied[k]
                else: mapping[p]=[]
            # zero-param macro invoked with argument: TeXmacs discards extra arg
            newbody=_subst(body, mapping, 0)
            # if block node, also append its body? rare
            if n.kind=='block' and n.body:
                newbody = newbody + n.body
            out.extend(expand(newbody, macros, depth+1))
            continue
        if n.kind in ('text','sym'):
            out.append(n); continue
        args=[expand(a, macros, depth+1) for a in (n.args or [])]
        body=expand(n.body, macros, depth+1) if n.body is not None else None
        out.append(Node(n.kind, name=n.name, args=args, body=body, text=n.text))
    return out
