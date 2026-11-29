.RECIPEPREFIX = >
all: rebuild

rebuild:
> sh tools/rebuild.sh

survey:
> sh tools/survey.sh

clean:
> rm -f ../work/banks-z2*/prg*_auto.s ../work/banks-z2*/prg*_auto.o ../work/banks-z2*/prg*_auto.bin ../work/banks-z2*/prg*.entries ../work/banks-z2*/fixed_entries.txt ../work/banks-z2*/bank7_entries.txt ../work/rebuilt-$SUF.nes ../work/rebuild-$SUF.log
