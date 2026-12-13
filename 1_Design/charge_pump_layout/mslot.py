# Re-implementation of gf180mcu_fd_pv rule_decks/mslot.rb (MSLOT.1: max metal width without slots 30um)
import pya, sys
def R(ly,top,l,d=0):
    li=ly.find_layer(l,d); return pya.Region(top.begin_shapes_rec(li)).merged() if li is not None else pya.Region()
def opened(r, a):  # sized(0,-a).sized(-a,0).sized(0,a).sized(a,0)
    return r.sized(0,-a,2).sized(-a,0,2).sized(0,a,2).sized(a,0,2)
for f in sys.argv[1:]:
    ly=pya.Layout(); ly.read(f); top=ly.top_cell(); s=1/ly.dbu
    um=lambda x:int(round(x*s))
    fusetop=R(ly,top,75); m4=R(ly,top,46)
    dont=(m4 & fusetop).sized(um(5))
    metals={1:(34,"contact",33,"via1",35),2:(36,"via1",35,"via2",38),3:(42,"via2",38,"via3",40),4:(46,"via3",40,"via4",41),5:(81,"via4",41,"via5",82)}
    out=[]
    for i,(ml,_,vb,__,va) in metals.items():
        m=R(ly,top,ml); slot=R(ly,top,ml,3)
        big=opened(m,um(15))
        rem=big-slot-dont-R(ly,top,vb).sized(um(0.2))-(R(ly,top,va).sized(um(0.2)) if i<5 else pya.Region())
        viol=opened(rem,um(15))
        out.append(f"M{i}: {viol.count()}")
    print(f, "MSLOT.1 violations ->", ", ".join(out))
