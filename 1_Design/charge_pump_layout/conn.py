import pya, json, sys
ML={"M1":(34,0),"M2":(36,0),"M3":(42,0),"M4":(46,0),"M5":(81,0)}
for name in sys.argv[1:]:
    ly=pya.Layout(); ly.read(name+".gds"); top=ly.top_cell()
    l2n=pya.LayoutToNetlist(pya.RecursiveShapeIterator(ly,top,[]))
    g=lambda l,d=0: l2n.make_layer(ly.layer(l,d))
    m1,v1,m2,v2,m3,v3,m4,v4,m5,ft=g(34),g(35),g(36),g(38),g(42),g(40),g(46),g(41),g(81),g(75)
    v4mim = v4 & ft; v4reg = v4 - ft
    l2n.register(v4mim,"v4mim"); l2n.register(v4reg,"v4reg")
    for a,b in ((m1,v1),(v1,m2),(m2,v2),(v2,m3),(m3,v3),(v3,m4),(m4,v4reg),(v4reg,m5),(m5,v4mim),(v4mim,ft)):
        l2n.connect(a,b)
    for x in (m1,m2,m3,m4,m5,ft): l2n.connect(x)
    l2n.extract_netlist()
    lay={"M1":m1,"M2":m2,"M3":m3,"M4":m4,"M5":m5}
    probes=json.load(open(name+"_probes.json"))
    netof={}; bad=0
    for _,net,L,x,y in probes:
        n=l2n.probe_net(lay[L], pya.DPoint(x,y))
        if n is None: print("  NO SHAPE at",net,L,x,y); bad+=1; continue
        netof.setdefault(net,set()).add(n.cluster_id)
    for net,ids in netof.items():
        if len(ids)!=1: print(f"  OPEN: {net} split into {len(ids)} pieces"); bad+=1
    ids=[(net,next(iter(s))) for net,s in netof.items() if len(s)==1]
    for i in range(len(ids)):
        for j in range(i+1,len(ids)):
            if ids[i][1]==ids[j][1]: print(f"  SHORT: {ids[i][0]} <-> {ids[j][0]}"); bad+=1
    print(name, "nets checked:", sorted(netof), "->", "OK" if bad==0 else f"{bad} problems")
