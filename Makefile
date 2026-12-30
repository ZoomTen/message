.PHONY: all clean

all: main.gbc

main.gbc: main.o sound.o
	rgblink -o $@ -n main.sym $^
	rgbfix -C -v $@

main.o: main.asm npal.inc text.inc c64_font.2bpp
	rgbasm -o $@ $<

sound.o: sound_engine.asm
	rgbasm -o $@ $<

c64_font.2bpp: c64_font.png
	rgbgfx -o $@ -d 2 $<

text.inc: mktext.py text.txt
	python3 $^ > $@

npal.inc: mkpal.py
	python3 $< > $@

clean:
	rm -f main.o main.gbc npal.inc text.inc c64_font.2bpp