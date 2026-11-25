all: doc scripts

doc: intro.tex getData.tex getTree.tex queryTree.tex tutorial.tex
	latexmk -pdf doc

intro.tex: intro.org
	bash org2nw intro.org | noweave -n -x > intro.tex

getData.tex: getData.org
	bash org2nw getData.org | noweave -n -x > getData.tex
getTree.tex: getTree.org
	bash org2nw getTree.org | noweave -n -x > getTree.tex
queryTree.tex: queryTree.org
	bash org2nw queryTree.org | noweave -n -x > queryTree.tex

tutorial.tex: tutorial.org
	bash org2nw tutorial.org | noweave -n -x > tutorial.tex
clean:
	latexmk -C doc.tex
	rm -f getData.tex getTree.tex queryTree.tex

scripts: intro.org getData.org getTree.org 
	bash org2nw getData.org | notangle -RgetNeidb.sh > getNeidb.sh
	bash org2nw getData.org | notangle -RqueryNCBI.sh > queryNCBI.sh
	bash org2nw getTree.org | notangle -RconstructTree.sh > constructTree.sh
	bash org2nw queryTree.org | notangle -Rtyphimurium.sh > typhimurium.sh
	bash org2nw queryTree.org | notangle -Rtyphi.sh > typhi.sh
	bash org2nw tutorial.org | notangle -Rtutorial.sh > tutorial.sh
	if [[ ! -d ../Scripts/ ]]; then \
		mkdir ../Scripts; \
	fi
	mv ../setup.sh ../Scripts
	mv *.sh ../Scripts/

