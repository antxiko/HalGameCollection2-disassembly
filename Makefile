# Hal Game Collection Vol. 2 (HAL Laboratory, 1990, MSX2) - desensamblado
#
# Un disco de 720 KB con ficheros. tools/disco.py dice que es cada byte: lo propio del disco (arranque, BASIC, titulo, billar, cargadores
# y parches) y lo que quedo en los sectores libres llevan su listado en src/; los programas ajenos (Hole in One Professional, Roller Ball
# y Eddy II) no, y al rehacer el disco se toman de tu imagen.
#
# El disco no se distribuye: hace falta en la raiz como halcollection2.dsk.

ROM    = halcollection2.dsk
SHA    = 9ee7f93da40341a51dc3f0ada3dae9c1abacf434639b4b6d0f79e23d64790c8b
SRC    = src
WORK   = work
TITULO = Hal Game Collection Vol. 2 - HAL Laboratory (1990) - MSX2 - disco de 720 KB
PARTES = arranque sistema autoexec bill_bas autoexec_bak bill_bak title bill hp1_cabecera hp1_carga hp2_cabecera hp2_carga ball_cabecera ball_parche eddy2_cabecera eddy2_carga eddy22_cabecera eddy22_carga sobras libres
CODIGO = arranque title bill hp1_carga hp2_carga ball_parche eddy2_carga eddy22_carga
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe

all: listado verify sanity

$(ROM):
	@echo " Falta $(ROM), y este repositorio NO lo distribuye."
	@echo " Es Hal Game Collection Vol. 2 (HAL Laboratory, 1990) para MSX2, 737280 bytes exactos."
	@echo " Ponlo aqui con ese nombre. Para comprobar que es el mismo: sha256sum $(ROM)"
	@echo "     $(SHA)"
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -

$(WORK)/title.bin: $(ROM) tools/disco.py
	@mkdir -p $(WORK)/sale
	python3 tools/disco.py parte

# El codigo se traza; las partes que son solo datos las describe tools/notas_datos.py.
trace: $(WORK)/title.bin
	@for p in $(CODIGO); do \
	  python3 tools/z80trace.py $(WORK)/$$p.bin `python3 tools/disco.py org $$p` $(SRC)/$$p.entries $(WORK)/$$p > $(WORK)/$$p.txt || exit 1; \
	done
	python3 tools/notas_datos.py

listado: trace
	@for p in $(PARTES); do \
	  python3 tools/mkasm.py $(WORK)/$$p.bin `python3 tools/disco.py org $$p` $(WORK)/$$p.trace.json $(SRC)/$$p.notes \
	        $(WORK)/msx.sym $(SRC)/hal2_$$p.asm "$(TITULO) - $$p" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada listado da sus bytes, y todos juntos, con los programas ajenos, el disco entero.
verify: $(WORK)/title.bin
	@mkdir -p $(WORK)/sale
	@for p in $(PARTES); do \
	  sh tools/verify_build.sh $(SRC)/hal2_$$p.asm $(WORK)/$$p.bin `python3 tools/disco.py org $$p` sin $(WORK)/sale || exit 1; \
	done
	@python3 tools/disco.py junta $(WORK)/reensamblado.dsk
	@echo "$(SHA)  $(WORK)/reensamblado.dsk" | sha256sum -c -

# Lo que el reensamblado NO puede cazar: datos leidos como codigo, y bytes sin explicar.
sanity: trace
	@for p in $(CODIGO); do \
	  python3 tools/check_notas.py $(SRC)/$$p.notes $(SRC)/hal2_$$p.asm || exit 1; \
	done
	@for p in $(PARTES); do \
	  JUEGO=$$p ORG=`python3 tools/disco.py org $$p` TAM=`wc -c < $(WORK)/$$p.bin` python3 tools/presupuesto.py $(WORK) $(SRC) > $(WORK)/$$p.pre || { cat $(WORK)/$$p.pre; exit 1; }; \
	done
	@echo "== ni un byte sin explicar: los 720 KB =="
	@python3 tools/disco.py cuenta

densidad:
	@for p in $(CODIGO); do echo "-- $$p"; python3 tools/densidad.py $(SRC)/hal2_$$p.asm | tail -2; done

test:
	@echo "=================================================================="
	@echo " Tests"
	@echo "=================================================================="
	@$(PYIMG) -m unittest discover -s tests -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar el disco, y la web. Necesitan PIL, numpy, lameenc, gcc (tools/maquina.c) y las ROM de un MSX2.
# ---------------------------------------------------------------------------
imagenes:
	$(PYIMG) tools/imagenes.py docs/imagenes

gif:
	$(PYIMG) tools/escenas.py docs/imagenes

musica:
	$(PYIMG) tools/sonidos.py docs/audio

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

clean:
	rm -rf $(WORK)/*.trace.json $(WORK)/*.blocks $(WORK)/sale $(WORK)/reensamblado.dsk

.PHONY: all comprueba trace listado verify sanity densidad test imagenes gif musica web clean
