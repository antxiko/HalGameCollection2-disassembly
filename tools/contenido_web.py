#!/usr/bin/env python3
"""EL CONTENIDO de la web de este disco: lo unico que es suyo.

jekyll.py y make_web.py son la maquinaria: lo leen todo de aqui. REPARTO lo imprime `make sanity` (tools/disco.py cuenta); CODIGO,
INSTRUCCIONES, COMENTARIOS y RUTINAS salen de los listados (work/cifras.py), y los tests las comprueban.
"""

NOMBRE = "Hal Game Collection Vol. 2"
EDITOR = "HAL Laboratory"
ANIO = 1990
REPOSITORIO = "https://github.com/antxiko/HalGameCollection2-disassembly"
SHA1 = "ed880b0b199694a7039f58611315d962904c5556"

REPARTO = dict(propio=30966, restos=31514, hole=32768, ball=16368, eddy=24576, vacio=601088)
CODIGO = 8217
DATOS = REPARTO["propio"] + REPARTO["restos"] - CODIGO
RUTINAS = 503
INSTRUCCIONES = 4271
COMENTARIOS = 2199


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>Hal Game Collection Vol. 2</em> es un disquete de HAL Laboratory de 1990 para MSX2. Todos los derechos sobre sus "
          "programas siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la "
          "imagen del disco no se distribuye.",
    "en": "<em>Hal Game Collection Vol. 2</em> is a 1990 HAL Laboratory floppy disk for the MSX2. All rights in its programs remain "
          "with their holders. This is preservation, study and documentation work, and the disk image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Hal Game Collection Vol. 2 - desensamblado comentado",
        claim="Un disquete con tres cartuchos y un programa de dibujo. C&oacute;mo HAL <b>meti&oacute; sus propias ROM en la "
              "RAM</b>, byte a byte: la trampa de Roller Ball que tuvo que desmontar, y el fallo que apareci&oacute; al hacerlo. "
              "Y lo que se dej&oacute; en los sectores libres: <b>un men&uacute; anterior con una opci&oacute;n que no existe</b> y un "
              "trozo del directorio de su PC.",
        ficha=["HAL Laboratory - <b>1990</b>", "Disquete de <b>720 KB</b>", "<b>MSX2</b>", "Volcado <b>ed880b0b...</b>"],
        aviso="<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer el disco</b> o de <b>arrancarlo</b> "
              "en un MSX2 escrito para &eacute;l. Los dos cartuchos que ya tienen su web y Eddy II no se desensamblan aqu&iacute;.",
    ),
    "en": dict(
        titulo="Hal Game Collection Vol. 2 - commented disassembly",
        claim="A floppy disk with three cartridges and a drawing program. How HAL <b>put its own ROMs into RAM</b>, byte by byte: the "
              "Roller Ball trap it had to take apart, and the bug that surfaced when it did. And what it left in the free sectors: "
              "<b>an earlier menu with an option that does not exist</b> and a piece of its PC's directory.",
        ficha=["HAL Laboratory - <b>1990</b>", "<b>720 KB</b> floppy disk", "<b>MSX2</b>", "Dump <b>ed880b0b...</b>"],
        aviso="<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the disk</b> or "
              "<b>booting it</b> on an MSX2 written for it. The two cartridges with a site of their own and Eddy II are not "
              "disassembled here.",
    ),
}

PAGINAS = [
    [("THE-DISK.html", "EL-DISCO.html", "The disk", "El disco",
      "starting it, the menu and the four programs", "el arranque, el men&uacute; y los cuatro programas"),
     ("THE-PROGRAMS.html", "LOS-PROGRAMAS.html", "The programs", "Los programas",
      "what changed in each one to leave its cartridge", "lo que cambi&oacute; en cada uno para salir de su cartucho"),
     ("THE-BASIC.html", "EL-BASIC.html", "The BASIC", "El BASIC",
      "the start-up and the billiards, line by line", "el arranque y el billar, l&iacute;nea a l&iacute;nea"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "the title, the menu and the billiards, translated", "el t&iacute;tulo, el men&uacute; y el billar, traducidos")],
    [("WHAT-WAS-LEFT.html", "LO-QUE-QUEDO.html", "What was left", "Lo que qued&oacute;",
      "deleted files, earlier versions and HAL's PC", "ficheros borrados, versiones anteriores y el PC de HAL"),
     ("SECRETS-AND-BUGS.html", "SECRETOS-Y-FALLOS.html", "Secrets and bugs", "Secretos y fallos",
      "the trap, the missing ret and a music engine for one beep", "la trampa, el ret que falta y un motor de m&uacute;sica para un pitido")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the disk, the parts and the tools", "rehacer el disco, las partes y las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "rotulo.png"
