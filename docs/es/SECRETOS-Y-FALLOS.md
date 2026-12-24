# Secretos y fallos

## HAL contra su propia trampa

Roller Ball se protegía contra las copias en RAM, y para meterlo en un disco hay que copiarlo a la RAM. El disco lleva la trampa desmontada pieza a pieza, y además un parche para un fallo que el cartucho tenía y que en una ROM no se podía ver. Está contado en [LOS PROGRAMAS](LOS-PROGRAMAS.html).

## El `ret` que falta

El cargador de `HP1.BIN` acaba sin `ret`. Después de `ei` (0xD048) el programa sigue de largo y se mete en `hay_ram`, la rutina de abajo, que cambia un byte de la memoria, mira si ha cambiado y lo deja como estaba. Esa sí tiene `ret`, y por ahí se vuelve al BASIC. Funciona de casualidad.

En `EDDY2.BIN` y `EDDY22.BIN`, que llevan el mismo cargador, no pasa.

## Un premio que mentía

El cartucho de Super Billiards enseñaba el premio de la tronera de la suerte multiplicado por el nivel y luego sumaba 200 a secas. En el disco, la línea 490 ya enseña lo que suma.

## La línea apagada

`BILL.BAK` es `BILL.BAS` antes del último cambio, y solo se diferencian en una cosa: la línea 101, la de CTRL+STOP y los errores, está anulada con un apóstrofo. Así el programa se puede parar: serviría para probarlo.

## Un motor de música para un pitido

`TITLE.BIN` lleva dentro un motor de música completo, unos 2.200 bytes de programa: diez voces, dos pistas, dieciséis instrumentos, vibrato, caída y temblor, y maneja también el **MSX-MUSIC**, el sintetizador FM de Yamaha, con su batería (`musica`, 0xB92D). Lo único que toca es el pitido de la mano (`pitido`, 0xC4A7).

El FM está apagado desde el principio: 0xC501 se pone a FF y nadie lo cambia. También hay código para pasar solo de una canción a otra, hasta seis (0xB7C4), y no se usa. Parece el motor de otro juego. Es una suposición.

## Teclas para nadie

El menú lee SHIFT, ESC y el segundo botón, y no los usa. También lleva, sin que nadie las llame, rutinas para el mando 2 y para un segundo jugador en el teclado: F, T, G y V para moverse, y X y Z de botones (`mando_2`, 0xA2D3, y `teclado_2`, 0xA336).

## La cabecera que promete de más

`TITLE.BIN` dice que llega hasta 0xC979, y el fichero acaba en 0xC809. Los 368 bytes que faltan son las variables de la música, que se ponen a cero al empezar. El BASIC lee lo que hay y no protesta.

## Restos

Un título anterior con una opción fantasma, tres `AUTOEXEC.BAS`, medio Eddy II que no carga nadie y un trozo del directorio de un PC: [LO QUE QUEDÓ EN EL DISCO](LO-QUE-QUEDO.html).
