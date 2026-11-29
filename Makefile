.RECIPEPREFIX = >
all: rebuild

rebuild:
> sh tools/rebuild.sh

survey:
> sh tools/survey.sh

clean:
> rm -f ../work/banks-zelda2*/prg*_auto.s ../work/banks-zelda2*/prg*_auto.o ../work/banks-zelda2*/prg*_auto.bin ../work/banks-zelda2*/prg*.entries ../work/banks-zelda2*/fixed_entries.txt ../work/banks-zelda2*/bank7_entries.txt ../work/rebuilt-$SUF.nes ../work/rebuild-$SUF.log
