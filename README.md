# [Searching for marker regions for S.enterica](https://evolbio.files.academiccloud.de/s/EkwbKNeo87Zaarn)
## Description

This repository hosts the documentation and data required to search
for marker regions in /Salmonella enterica/ subs. enterica serovars
typhimurium and typhi.

## Setup System

If you are on a Ubuntu system like Ubuntu on [WSL](https://learn.microsoft.com/en-us/windows/wsl/) under MS-Windows
you can clone the repository.

```
git clone https://github.com/beatrizvm/Senterica.git
```

Change into it and set up the system.

```
cd Senterica
bash setup.sh
```

The setup has been developed on the minimal Ubuntu Docker system [mix](https://hub.docker.com/r/haubold/mix).

## Scripts and Documentation
Having setup the system, compile the documentation and scripts with
the make command.

```
make
```

The documentation can be found in doc/doc.pdf. The scripts are found
in the Scripts directory.

## Data
The data can be obtained by running the scripts as described in the
documentation. 

Alternatively, you can download some of the data used with

```
make data
```

This will download and unzip a copy of the November 2026 neighbors
dataset, a copy of the ready made phylogenetic tree, the list of
accessions and the metadata available at the time (json format).
