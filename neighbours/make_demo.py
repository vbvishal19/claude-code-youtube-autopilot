import csv, io, zipfile
# Invented demo data: a beginner sourdough channel. Shape follows a Studio "Table data.csv" export.
rows = [
 ("Sourdough starter for beginners, day by day",118),("Why your sourdough is so dense",96),
 ("No-knead bread with 4 ingredients",71),("How to tell if your starter is ready",54),
 ("Same-day sourdough loaf",38),("Scoring bread: 3 easy patterns",22),("Baking bread without a Dutch oven",13),
 ("10 cheap dinners for busy weeknights",61),("Homemade pizza dough in one bowl",47),
 ("Air fryer snacks in 10 minutes",26),("Meal prep Sunday for one",18),("Fluffy pancakes from scratch",11),
 ("Phone camera settings you should change",34),("Small apartment storage ideas",19),("Morning routine that actually sticks",12),
]
head=["Traffic source","Source type","Source title","Views","Watch time (hours)","Average view duration","Impressions","Impressions click-through rate (%)"]
s=io.StringIO(); w=csv.writer(s,lineterminator="\n"); w.writerow(head)
tot=sum(v for _,v in rows)
w.writerow(["Total","","",tot,round(tot*2.4/60,4),"0:02:24",tot*19,5.26])
for i,(t,v) in enumerate(rows,1):
    w.writerow([f"YT_RELATED.demoVideo{i:02d}","Content",t,v,round(v*2.4/60,4),"0:02:24",v*19,5.26])
with zipfile.ZipFile("demo-export.zip","w") as z: z.writestr("Table data.csv",s.getvalue())
g=[sum(v for _,v in rows[a:b]) for a,b in ((0,7),(7,12),(12,15))]
print(tot,g,[round(100*x/tot) for x in g])
