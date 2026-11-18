## Description

This repository hosts the documentation and data required to search
for marker regions in Salmonella enterica subs. enterica serovars
typhimurium and typhi.


## Documentation

For compiling the documentation and associated scripts run:

```
make
```


## Scripts and Data

If you are on a Ubuntu system like Ubuntu on [WSL]() under MS-Windows
you can clone clone the repository

```
git clone https://github.com/beatrizvm/Senterica.git
```

Change into it and compile the documentation and scripts with the make
command.

```
cd Senterica
make 
```

The documentation can be found in doc/doc.pdf. The scripts are found
in the Script directory.

The data can be obtained by running the scripts as described in the
documentation. 

Alternatively, you can download some of the data used with

```
make data
```

This will download and unzip (requires the tar command) a copy of the
November 2026 neighbors dataset, a copy of the ready made phylogenetic
tree, the list of accessions and the metadata available at the time
(json format).
