all:
	make -C doc doc
	make -C doc scripts
	make -C Tutorial scripts

scripts:
	make -C doc scripts
	make -C doc Tutorial scripts
data:
	make -C Tutorial data

setup:
	bash Scripts/setup.sh

clean:
	make -C doc clean
	make -C Tutorial clean
	find Scripts/ ! -name 'setup.sh' -type f -exec rm -f {} +

