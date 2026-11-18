all:
	make -C doc doc
	make -C doc scripts
	make -C Tutorial scripts

data:
	make -C Tutorial data

clean:
	make -C doc clean
	rm -f Scripts/Get* Scripts/Construct* Scripts/Query*
