target_colors = [ # standard rgb
  (0, 0, 0),
  (0xE7, 0xC5, 0x93),
  (0xB5, 0x84, 0x4A),
  (0x94, 0x63, 0x29),
]

clamp = lambda x, mn, mx: max(mn, min(x, mx))

sub = lambda a, b: (
  clamp(a[0]-b[0], 0, 255),
  clamp(a[1]-b[1], 0, 255),
  clamp(a[2]-b[2], 0, 255)
)

to_gbc = lambda x: hex(
  (x[0] // 8) |
  ((x[1] // 8) << 5) |
  ((x[2] // 8) << 10)
)[2:].zfill(4)

fac = 10
n = 24
print("  def NPAL_RANGE equ %d" % (n-1))
for i in range(n):
  print(
    "  dw $%s, $%s, $%s, $%s" % (
      to_gbc(sub(target_colors[0],(fac*i,fac*i,fac*i))),
      to_gbc(sub(target_colors[1],(fac*i,fac*i,fac*i))),
      to_gbc(sub(target_colors[2],(fac*i,fac*i,fac*i))),
      to_gbc(sub(target_colors[3],(fac*i,fac*i,fac*i)))
    )
  )