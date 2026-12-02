all: data scripts

data:
	wget -O data.tar https://evolbio.files.academiccloud.de/s/B7dazp56Pe6aHMy/download
	tar -xvf data.tar
scripts:
	find ../Scripts/ ! -name setup.sh -type f -exec cp -t . {} +
clean:
	rm -f *.txt *.nwk *.json *.sh data.tar ncbi_dataset.zip
	rm -rf all/ data/ typhi* ncbi_dataset/ 
