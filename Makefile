.PHONY: all clean

all: main.gbc

main.gbc: main.o
	rgblink -o $@ -n main.sym $<
	rgbfix -C -v $@

main.o: main.asm c64_font.2bpp
	rgbasm -o $@ $<

c64_font.2bpp: c64_font.png
	rgbgfx -o $@ -d 2 $<

clean:
	rm -f main.o main.gbc