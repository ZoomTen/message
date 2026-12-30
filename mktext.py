# i know i coulda used awk but i cant be arsed to
# learn it for a dumb fuckin rom im sorry
import sys

s = ""
msgn = 0
s += ("msg%d:" % msgn) + "\n"
with open(sys.argv[1],"r") as txt:
  for i in txt.read().split("\n"):
    if len(i) > 0 and i[0]=="#":
      continue
    k = tuple(i.split(" ",1))
    if len(k) == 2:
      s += ("  db $%s, \"%s@\"" % k) + "\n"
    else:
      s += ("  db $00, -1 ; terminator") + "\n"
      msgn += 1
      s += ("msg%d:" % msgn) + "\n"

print("\n".join(s.split("\n")[:-2]))

print("msgptr:")
for x in range(msgn):
  print("  dw msg%d" % x)

print("  def NMSG equ %d" % (msgn))
