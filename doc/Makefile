all: doc scripts

doc: intro.tex getData.tex getTree.tex queryTree.tex
	latexmk -pdf doc

intro.tex: intro.org
	bash org2nw intro.org | noweave -n -x > intro.tex

getData.tex: getData.org
	bash org2nw getData.org | noweave -n -x > getData.tex
getTree.tex: getTree.org
	bash org2nw getTree.org | noweave -n -x > getTree.tex
queryTree.tex: queryTree.org
	bash org2nw queryTree.org | noweave -n -x > queryTree.tex

clean:
	latexmk -C doc.tex
	rm -f getData.tex getTree.tex queryTree.tex

scripts: intro.org getData.org getTree.org 
	bash org2nw intro.org | notangle -RGetDb.sh > GetDb.sh
	bash org2nw getData.org | notangle -RQueryNCBI.sh > QueryNCBI.sh
	bash org2nw getTree.org | notangle -RConstructTree.sh > ConstructTree.sh
	bash org2nw queryTree.org | notangle -Rtyphimurium.sh > typhimurium.sh
	 bash org2nw queryTree.org | notangle -Rtyphi.sh > typhi.sh
	mv *.sh ../Scripts/

