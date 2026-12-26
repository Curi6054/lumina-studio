# Historial de versiones

## 0.17.1 (26-12-2026)
- **«Guardar como proyecto» se lleva también tu programa.** Lo que probaste en el simulador queda listo para mandarlo a la placa, en MicroPython, Arduino o Python. Antes aparecía el programa de ejemplo y había que copiarlo a mano.
- En 3D, al soltar un control deslizante ya no se devuelve a cero.
- En 3D, la tinta electrónica de 2,9" muestra lo que dibuja tu programa.
- En ventanas angostas, los botones de «Programa» pasan a otra línea en vez de quedar cortados.

## 0.17.0 (25-12-2026)
- **Las pantallas se encienden en el simulador.** Al simular, tu diseño corre en el vidrio de la placa, en 2D y en 3D: lo tocas con el mouse, muestra los datos que imprime el programa y le manda los que cambias. Funciona en las 37 placas con pantalla.
- **Las 71 placas corren programas en el simulador.** Se suman la micro:bit v2 (MicroPython con su módulo `microbit`, y Arduino), la Raspberry Pi (Python con gpiozero, RPi.GPIO, smbus y RPLCD) y la Arduino GIGA.
- **Programas que dibujan en la pantalla de la placa:** TFT_eSPI, M5Unified, UIFlow y la biblioteca de la GIGA, con toque. Si en la placa de verdad esa biblioteca no sirve, te avisa.
- **Las luces de la micro:bit y de la UNO R4 se encienden**, y las dibujas haciendo clic. Los botones de la placa también se aprietan.
- **Tinta electrónica de 2,9"** con GxEPD2: demora en cambiar, como la real, y queda dibujada.
- **Edita las pantallas desde el simulador.** «Editar la pantalla» te lleva a tu diseño, LCD u OLED, y vuelves con un botón. En las de números, matrices, pantallas en colores y tinta, escribes un texto y se crea el programa con los pines donde está conectada.
- **Programa la micro:bit** en MicroPython y Arduino, y **la Raspberry Pi en Python**. 🧪 Falta probarlo con las placas en la mano.
- En una placa ESP32, las pantallas por SPI y la tinta funcionan en los pines que pongas en `SPI.begin( )`.

## 0.16.0 (25-12-2026)
- **Más de 180 modelos 3D nuevos.** El simulador llega a 157 piezas y 71 placas: sensores, luces, pantallas en colores, motores, radios, baterías y mucho más.
- **En 2D, cada pieza se ve como es de verdad**, con una foto desde arriba de su propio modelo.
- **«Simular un circuito», desde el inicio.** Entras directo, sin crear un proyecto. Tu circuito queda guardado y puedes convertirlo en proyecto.
- **Las 37 placas con pantalla del catálogo**, con sus conectores. En el vidrio se ve una imagen de tu diseño.
- **Placas nuevas:** Arduino Nano, Mega, Leonardo y UNO R4, NodeMCU, D1 mini, Pico W, Blue Pill, Black Pill, Nucleo, Teensy 4.1, micro:bit y más. Las ESP32 que ya estaban tienen sus pines en el orden real.
- **Se simulan de verdad** luces WS2812B, displays TM1637 y MAX7219, pantallas en colores por SPI, motores paso a paso, 74HC595, y sensores como BME280, MPU6050, BH1750, DS18B20, DS3231, teclados y balanza, con sus bibliotecas de siempre.
- Las piezas que el simulador todavía no lee del todo lo dicen en su ficha.
- «Ordenar en protoboard» también acomoda las piezas nuevas que se enchufan, con los chips sobre la canaleta del medio.
- **Buscador de piezas y de placas**, con las más usadas primero.
- Al hacer clic en una pieza puesta en la protoboard, se elige la pieza y no el hoyo que tapa.

## 0.15.1 (25-12-2026)
- **El simulador corre programas de Arduino para ESP32**, UNO, Nano y Pico, sin compilarlos ni instalar nada. Incluye versiones propias de las bibliotecas más usadas: DHT, Servo, LCD I2C, OLED de Adafruit, U8g2 y más. Los errores se explican en palabras simples, con su línea. El Wi-Fi no se conecta de verdad en la simulación, y te lo avisa.
- **Cables ordenados, en 2D y 3D.** Los cables van por carriles y rodean las piezas. Pasa el mouse por un cable, un hoyo o una pieza y te dice a dónde va; con la tecla C los recorres.
- **Tus piezas llegan puestas en una protoboard**, con 3,3 V, 5 V y GND rotulados. Pasa el mouse por un hoyo y verás cuáles están unidos. Los botones «Ordenar» y «Ordenar en protoboard» mantienen las mismas conexiones, y puedes deshacer.
- La lección 1 enseña a usar la protoboard, y la lista antes de enchufar dice fila y columna.
- **«Importar…» reconoce solo proyectos de otros programas:** Wokwi, Velxio, Fritzing, Tinkercad, Arduino, MicroPython, PlatformIO, EEZ Studio y SquareLine Studio. Muestra qué se trae y qué no.
- Los circuitos de Velxio, Fritzing y Tinkercad llegan al simulador. Con un programa suelto puede armar el circuito a partir de sus pines, si los entiende todos.
- Las pantallas LVGL de EEZ Studio y SquareLine Studio llegan con sus objetos, estilos, imágenes, fuentes y eventos simples.
- Al diseñar, una pantalla que cambia sola a otra se queda quieta para poder editarla.

## 0.15.0 (24-12-2026)
- **Lecciones en el simulador.** Cinco circuitos paso a paso para quien nunca ha usado una placa, desde encender un LED hasta una alarma de movimiento. «Revisar» mira tu circuito y te dice qué falta. No necesitas placa y tu proyecto no cambia.
- **«¿Por qué no funciona?»** te dice qué revisar primero y te lo muestra en la mesa, en 2D y 3D. «Lista antes de enchufar» entrega tus conexiones pin por pin, para imprimir o copiar.
- **Comparte un proyecto en un solo archivo** `.panelglint`, con diseño, circuito, imágenes, fuentes y programa. Antes de guardarlo se quitan claves y rutas de tu PC, y se muestra en qué línea hay algo que parece una clave.
- **Abre proyectos de otras personas** con doble clic, desde Abrir… o arrastrándolos. Se revisan antes, quedan en una carpeta nueva y no se compila ni graba nada hasta que confirmes que leíste el programa.
- **Importa circuitos de Wokwi** desde su `diagram.json` o el `.zip`, con un resumen de lo que se trajo y lo que no.
- Los programas con ESP-IDF ahora compilan aunque su carpeta tenga tildes, ñ, paréntesis u otros signos.
- Si una actualización no logra abrirse, PanelGlint vuelve solo a la versión anterior y te avisa. Protege desde la próxima actualización.
- PlatformIO en ESP32: el botón «Plataforma» permite elegir la oficial o la comunitaria pioarduino.
- Los instaladores funcionan mejor en carpetas con tildes o apóstrofos.
- Corregido: soltar un archivo sobre la ventana ya no reemplaza el programa ni escribe su contenido dentro del código.

## 0.14.0 (24-12-2026)
- **Simulador 3D con piezas de verdad.** Las placas, los sensores, los relés, los motores y las pantallas tienen modelos propios hechos en Blender, con sus chips, letras, luces y partes que se mueven. Además, mejor luz y reflejos.
- **Primera compilación más rápida.** Un proyecto nuevo aprovecha lo que ya compilaste en otros con la misma configuración, y PanelGlint adelanta trabajo en segundo plano (se apaga en Herramientas). Se ve el avance real: «Compilando 430 de 1.050».
- **Cámara por Wi-Fi más fluida.** En cámaras que no comprimen la imagen, como la GC0308, la placa comprime un cuadro mientras envía el anterior. Control nuevo «Prioridad»: Equilibrada, Fluidez o Calidad. Hay que cargar el firmware de cámara 1.3.0 y volver a configurar el Wi-Fi. Es nuevo y todavía se está probando en placas reales: si algo falla, cuéntalo en el foro.
- **Tu trabajo, más protegido.** «Sensores y módulos» ya no borra el panel que personalizaste, y Deshacer no quita tus piezas. Si otro programa cambió un archivo, como Arduino IDE o VS Code, PanelGlint pregunta antes de guardar encima. Si un proyecto está dañado, ofrece abrir la última copia buena. Antes de recuperar una versión, guarda lo que tienes ahora.
- «Más tarde» cancela de verdad la actualización, y PanelGlint no se reinicia si está compilando o grabando. Al cerrar con una tarea en marcha, pregunta antes.
- Después de crear un programa, una guía muestra el paso siguiente. Si no hay una placa conectada, explica qué revisar. Los errores quedan a la vista hasta que los cierres.
- Si mueves o renombras la carpeta de un proyecto, vuelve a compilar sin errores.
- Los proyectos nuevos ya no compilan los ejemplos de LVGL, y si falla la memoria de compilación (ccache) se compila sin ella.
- El simulador avisa si tu programa de Arduino cambió después de compilarlo.
- Las ventanas y los menús se manejan mejor con el teclado, un archivo de actualización incompleto se rechaza y hay más mensajes traducidos.

## 0.13.0 (24-12-2026)
- **«No sé qué placa tengo».** Conectas la placa y PanelGlint junta las pistas (adaptador USB, chip, memoria y cámara), te sugiere los modelos con su motivo y tú eliges. Leer la placa no borra nada.
- **Cámara y panel por Wi-Fi, sin cable.** Configuras la red una vez con el cable puesto; solo tu computador puede entrar. En el panel, para programas nuevos en C y C++.
- **Fotos en la microSD de la placa:** guardar, ver, bajar y borrar desde la pestaña Cámara, y una foto cada cierto tiempo aunque el computador esté apagado. Nunca formatea la tarjeta.
- **Pantallas pequeñas: LCD de texto y OLED.** Eliges tu modelo, escribes o dibujas lo que quieres mostrar, ves el resultado al instante y PanelGlint te dice dónde va cada cable y crea el programa.
- **Sensores y módulos.** Marcas las piezas que tienes (movimiento, temperatura, luz, obstáculos, joystick, relés, servo y más) y PanelGlint elige pines que no chocan, muestra las conexiones y arma un programa que las usa. Con tres proyectos listos.
- **Simulador en 2D y 3D.** PanelGlint arma el circuito con las piezas y pantallas pequeñas de tu proyecto; tocas los sensores y ves moverse el servo, los relés y la pantalla. Avisa si algo dañaría una pieza. Corre MicroPython para ESP32 y Raspberry Pi Pico, y programas de Arduino para el UNO y el Nano.
- **Tu panel en Node-RED.** Convierte el «Panel en el PC» en un tablero web de Node-RED: copia el código, comparte los datos en vivo dentro de tu computador, o míralo y edítalo sin salir de PanelGlint.
- Si algo se daña mientras se graba la placa, PanelGlint lo graba de nuevo sin que tengas que hacer nada.
- Si falla la lectura o el respaldo de una placa, ahora se reinicia sola en vez de quedar detenida.

## 0.12.1 (24-12-2026)
- **Las placas sin pantalla parten con un programa que ya conversa con el panel en el PC.** Crea el proyecto, graba y abre el panel: la temperatura de ejemplo se dibuja sola y el interruptor «motor» enciende el LED. Vale para C, C++, Arduino, MicroPython y PlatformIO.
- En C y C++, `panel_enviar("temperatura", t)` manda un dato y `panel_leer(dato, valor)` lee lo que se toca en el panel.
- **La cámara funciona en más placas.** El programa de cámara prueba solo los pines de la ESP32-CAM, la Freenove ESP32-WROVER, la ESP-EYE y dos M5Stack Camera. Antes solo servía la ESP32-CAM. Probada en una Freenove ESP32-WROVER v3.0; si tienes otra, cuéntanos cómo te fue.
- También acepta cámaras que no comprimen la imagen, como la GC0308. La placa la comprime con un compresor propio y manda siempre la imagen más nueva, para que haya menos retraso.
- **Mejorar imagen**, en la pestaña Cámara: el computador quita el ruido del video, lo agranda al doble y le da nitidez, sin cargar a la placa. También sirve para «Foto» y «Grabar video». Se puede apagar.
- PanelGlint recuerda los ajustes de cada cámara (espejo, tamaño, brillo y los demás) y los repone al conectar, aunque la placa se reinicie o se cargue de nuevo.
- Conectar la cámara ya no reinicia la placa, así que puede usar la velocidad USB alta. Si llegan imágenes dañadas, baja sola a la siguiente velocidad.
- En el panel en el PC, los gráficos esperan el primer dato de la placa en vez de partir en cero.

## 0.12.0 (23-12-2026)
- **Panel en el PC, para placas sin pantalla.** Diseñas un panel y lo ves en tu computador con los datos que manda la placa por USB. No usa internet.
- La placa solo escribe `temperatura:23.5`. Sirve con Arduino, ESP-IDF, MicroPython o cualquier otro lenguaje, y «Qué escribir en la placa» trae ejemplos para copiar.
- También funciona al revés: un botón o un deslizador del panel le manda su valor a la placa.
- Si la placa manda un dato que no está en tu panel, PanelGlint te ofrece crearlo.
- Si se suelta el cable, el panel se vuelve a conectar solo.

## 0.11.0 (23-12-2026)
- **Gráficos que se dibujan solos.** Enlaza un dato a cada serie y elige cada cuánto se agrega un punto.
- **Más objetos con datos:** desplegable, rodillo, selector numérico y área de texto. Lo que la persona escribe o elige lo lee tu programa con `ui_get_…()`.
- **Botones que cambian datos sin programar:** en los eventos, la acción nueva «Cambiar un dato» pone un valor, suma, resta o alterna entre sí y no.
- **Play y «En vivo» responden:** al tocar un objeto enlazado cambian también los demás. Para verlo en la placa hay que cargar el visor nuevo.
- **Claude puede crear y enlazar datos** con la herramienta «PanelGlint para Claude».
- Los gráficos tienen la opción «Marcar puntos»: apágala cuando haya muchos.
- **Corregido: el teclado no aparecía en la placa.** En el código generado quedaba fuera de la pantalla.
- **Corregido:** en la vista rápida, los textos usaban otra letra, y las barras y los deslizadores verticales se veían horizontales.

## 0.10.0 (23-12-2026)
- **Datos: la pantalla se actualiza sola.** En la pestaña nueva «Datos» creas un valor con nombre, como «temperatura», y lo enlazas a un texto, una barra, un medidor, un arco, un deslizador, un interruptor, una casilla o un LED. En tu programa basta una línea: `ui_set_temperatura(23.5f);`.
- No hace falta bloquear la pantalla, y se puede cambiar un dato desde cualquier tarea.
- Si alguien mueve en la placa un deslizador, un arco, un interruptor o una casilla con un dato, los demás objetos enlazados cambian también, y tu programa lee el valor con `ui_get_…()`.
- Con «Probar» ves el cambio en el editor y en la placa con «En vivo», sin escribir código.
- Los textos con decimales eligen cuántos mostrar y si usan coma o punto.
- **Corregido: la pantalla podía quedar negra después de grabar.** La placa no se reiniciaba sola; ahora el programa parte apenas termina de grabarse.

## 0.9.3 (23-12-2026)
- **Cuatro placas Guition nuevas:** JC4880P443 (4,3"), JC1060P470 (7"), JC8012P4A1 (10,1") y ESP32-4848S040 (4"). PanelGlint prepara la pantalla, el táctil y la luz de fondo.
- En el catálogo dicen **«Falta probarla»**: compilan, pero todavía nadie las ha probado en la placa real. Si tienes una, cuéntanos en el foro cómo te fue.

## 0.9.2 (23-12-2026)
- **Cargar en la placa es más seguro:** si la placa no entra en modo de carga, el programa la reinicia y lo intenta de nuevo, hasta tres veces. Sirve para el visor, para «Grabar» y para identificar, respaldar o borrar la placa.
- **Placas Waveshare ESP32-P4 de 4,3", 5" y 7" (7B) y ESP32-S3 4.3C:** ahora se usa la versión de LVGL que pide cada una.
- **Corregido: en algunas placas Waveshare tu código podía dibujar sin esperar su turno.** Los programas que ya creaste se corrigen solos al compilar.
- Los paquetes de placa quedan en la serie revisada, para que un cambio del fabricante no rompa tu programa.
- Corregido el nombre del instalador en un mensaje.

## 0.9.1 (23-12-2026)
- La pantalla de espera de «En vivo» en la placa ESP32-P4 ahora dice PanelGlint. Si ya cargaste el visor, sigue funcionando igual; para ver el nombre nuevo, usa En vivo → «Cargar visor en la placa».
- **Video explicativo nuevo**, con todas las funciones: está en la guía de uso.

## 0.9.0 (23-12-2026)
- **Nombre nuevo: Lumina Studio ahora se llama PanelGlint.** Es el mismo programa. Tus proyectos, plugins, preferencias y carpetas siguen donde estaban.
- **Corregido: tildes y ñ en los textos que cambian las acciones.** Salían como cuadrados en la placa.
- **Corregido: una sola ventana del programa.** Al abrir otro proyecto desde Windows se usa la ventana que ya está abierta. Antes, dos ventanas podían borrarse los cambios una a la otra.
- **Mucha menos memoria** en los proyectos con imágenes, y los cambios se aplican al instante.
- **Versiones anteriores:** el programa guarda copias del diseño mientras trabajas. Están en Archivo → «Versiones anteriores…».
- La tecla Escape cierra las ventanas en Diseño, y Supr ya no borra objetos cuando hay una ventana abierta.
- Si un proyecto está dañado, el programa explica qué pasa.
- El código generado ya no falla con nombres especiales, y avisa cuando un nombre no sirve.
- ESP-IDF ya no aparece como «no instalado» si lo revisas mientras compilas.
- Nuevo aviso de licencias de terceros en Ayuda → «Acerca de PanelGlint».
- Mejoras para lectores de pantalla y textos que faltaba traducir.

## 0.8.3 (23-12-2026)
- **Programa sin pasos previos:** al entrar en «Programa», el proyecto se guarda y la carpeta del código se crea sola, junto al proyecto. Ya no hay que crear ni elegir nada, como en Arduino IDE.
- **Guardado automático** del diseño y del código, un segundo después de cada cambio. Se apaga en Archivo → «Guardado automático».
- **Exportar código** ya no pregunta dónde: usa una carpeta junto al proyecto.
- **Las opciones de ubicación están en «Archivo»:** guardar como, abrir la carpeta del proyecto, usar otra carpeta para el programa y exportar en otra carpeta.
- «Guardar como» ahora copia también el programa, para que cada copia tenga su propio código.
- Si cambias la placa del proyecto, «Programa» avisa y crea uno para la nueva sin borrar el anterior.
- Al cerrar ya no se pregunta si guardar, salvo que no se haya podido.
- En el inicio, un botón lleva a la comunidad de plugins y herramientas.

## 0.8.2 (23-12-2026)
- **Crear plugins:** en Herramientas → «Plugins…» puedes convertir tu diseño, tus colores o tu código en un plugin para compartir.
- **Catálogo de la comunidad:** «Ver catálogo» ya muestra los plugins publicados en github.com/Curi6054/lumina-comunidad y los instala con un botón.
- **Conexión con Claude, nueva:** con la herramienta «Lumina Studio para Claude» (en la comunidad), Claude ve la app completa, diseña y programa contigo. Funciona solo si la activas, sin internet de por medio entre la herramienta y la app.
- En Ayuda: informar un problema, foro, y plugins y herramientas de la comunidad.
- Las plantillas de otras personas se abren sin rutas de carpetas de su PC.

## 0.8.1 (23-12-2026)
- Corregido: abrir la biblioteca de íconos dejaba el programa en blanco, y agregar un ícono no funcionaba.
- Si una ventana falla, ahora aparece un aviso para volver al programa sin perder el proyecto.
- **Guía paso a paso** con imágenes, en Ayuda → «Guía de uso».

## 0.8.0 (23-12-2026)
- **Idiomas:** español, inglés, portugués y francés, en el menú «Idioma» y en la pantalla de inicio. Los comentarios del código generado siguen en español.
- **Paneles ajustables:** arrastra el borde de los paneles de Diseño, Programa y Cámara para cambiar su tamaño; queda guardado. Doble clic en el borde: tamaño original.
- **Guardado automático de proyectos nuevos:** cada proyecto se crea en su propia carpeta dentro de «Proyectos», sin preguntar. «Guardar como» sigue dejando elegir otra carpeta, y ya no pierde el programa de la placa al cambiar de lugar.
- Corregido: el panel izquierdo cortaba los botones y los campos cuando el contenido era más ancho.
- Corregido: los textos largos de los menús se montaban unos sobre otros.
- Corregido: «Archivo nuevo» en Programa no hacía nada.
- **Licencia nueva:** Lumina Studio sigue siendo gratis, con todos los derechos reservados para su autor. Tus diseños y el código que genera son tuyos.
- «Apoyar el proyecto» en el menú Ayuda.

## 0.7.2 (23-12-2026)
- **Actualizaciones por internet:** «Buscar actualizaciones» revisa github.com/Curi6054/lumina-studio, descarga la versión nueva (unos 13 MB), comprueba que llegó completa y la instala. Sin internet sigue sirviendo la carpeta «actualizaciones».
- **Descargas públicas:** versión liviana y versión completa, cada una con su instalador.
- En Programa → Herramientas, «Partes para GitHub» divide ESP-IDF en archivos de menos de 2 GB para publicar la versión completa.
- Los paquetes para compartir llevan solo la guía y el historial, sin las notas de trabajo.
- El autor ahora aparece como Curi.

## 0.7.1 (22-12-2026)
- Corregido: la X no cerraba el programa desde la pantalla de inicio (cuando no había un proyecto abierto). Si la ventana se queda pegada, la X ahora la cierra igual a los 4 segundos.
- Al cerrar con cambios sin guardar se puede elegir «Guardar y salir», «Salir sin guardar» o «Cancelar».
- El código sin guardar en «Programa» ya no se pierde: se guarda solo al cambiar de pestaña y se avisa al cerrar.

## 0.7.0 (22-12-2026)
- **Varios lenguajes en «Programa»:** C, C++, C++ de Arduino, Python (MicroPython), Rust, Go (TinyGo) y PlatformIO. Con «Otro lenguaje» se puede usar cualquiera, escribiendo sus comandos. Cada lenguaje tiene su carpeta: se puede cambiar y volver sin perder nada.
- **Arduino como en Arduino IDE:** compila y graba desde la app, instala solo el paquete de la placa y busca bibliotecas. Las pantallas de Arduino (CYD, T-Display-S3 y GIGA) ya no necesitan Arduino IDE.
- **Python:** «Ejecutar» prueba el código al instante, «Guardar en la placa» lo deja fijo, y se pueden ver, traer y borrar los archivos de la placa. «Instalar MicroPython» lo descarga y lo graba.
- **28 placas nuevas sin pantalla:** ESP32, S2, S3, C3, C5, C6, H2 y P4, ESP8266, Arduino UNO, Nano, Mega, Leonardo y UNO R4, Raspberry Pi Pico, STM32, Teensy y micro:bit. Son 62 en total.
- **Editor:** colores para más de 100 lenguajes, autocompletado según el lenguaje, buscar en todos los archivos (Ctrl+Shift+F), compilar con Ctrl+R y grabar con Ctrl+U. Se puede abrir una carpeta que ya tengas.
- **Monitor:** elegir la velocidad, escribirle a la placa y ver los números como gráfico en directo, con descarga para Excel.
- **Botón «Placa» (ESP32 y ESP8266):** identificar el chip, respaldar toda la memoria en un archivo, restaurarla y borrarla.
- Los archivos .cpp nuevos en `main/` ahora se compilan solos.

## 0.6.0 (22-12-2026)
- **ESP32-CAM:** nueva placa en el catálogo y nueva opción al abrir, «Usar la ESP32-CAM».
- **Cámara en vivo por USB:** en la pestaña «Cámara» se ve en directo lo que ve la ESP32-CAM, sin Wi-Fi. Se puede sacar una foto, tomarla a la máxima resolución, grabar video, girar la imagen y verla en pantalla completa.
- **Ajustes al instante:** tamaño, compresión, flash, brillo, contraste, saturación, exposición, luz, efectos, espejo y al revés.
- **«Cargar firmware de cámara»:** deja la ESP32-CAM lista con un botón, sin compilar nada.
- **Programar la ESP32-CAM:** en «Programa» se crea su proyecto en C, con funciones para fotos, flash, LED y mensajes. El video en vivo sigue funcionando con tu programa grabado. Trae 4 fragmentos de código listos.
- Corregido: con dos placas enchufadas, la pregunta «¿En qué puerto está la placa?» no aparecía en la pestaña Programa y la grabación quedaba esperando. Ahora aparece siempre, y se recuerda cuál es la pantalla y cuál la cámara.
- Corregido: al salir de la pestaña Programa con el monitor abierto, el puerto quedaba ocupado.

## 0.5.5 (22-12-2026)
- Guardar un proyecto nuevo propone la carpeta **Proyectos** (`Lumina_Studio\Proyectos`) en vez de Descargas. Si el proyecto ya tiene archivo, propone el mismo lugar. «Abrir proyecto» también parte en Proyectos.

## 0.5.4 (16-12-2026)
- Corregido: LVGL usaba solo 64 KB de memoria propia en la placa (opción mal escrita). Ahora usa la memoria normal del chip (incluida la PSRAM), así que las pantallas grandes, tablas e imágenes no se quedan sin memoria. Afecta a los programas nuevos y al visor 0.5.1 (En vivo ofrece cargarlo).
- Probado en el PC: el programa para la ESP32-P4-Function-EV-Board baja su paquete con LVGL 9.3.

## 0.5.3 (16-12-2026)
- Probado en el PC: el programa para ESP32-S3-BOX-3 se crea, instala solo el compilador del ESP32-S3, baja el paquete de la placa y compila.
- Corregido: si la compilación fallaba, a veces decía «Compilado sin errores». Ahora revisa lo que imprime el compilador.
- Las barras de avance de las descargas ya no llenan la salida con la misma línea repetida.
- Los programas con paquete de placa usan LVGL 9.3, la misma versión de la vista previa.
- Al armar paquetes para compartir, los de versiones anteriores van a la Papelera.

## 0.5.2 (16-12-2026)
- Corregido: el paquete para compartir guardaba el programa de forma que no abría en el otro PC.

## 0.5.1 (16-12-2026)
- **Paquetes para compartir:** en Programa → Herramientas, «Liviano y completo» arma en Lumina_Studio\Para_compartir el paquete liviano (~170 MB, ESP-IDF se descarga al usarlo) y el completo (~4 GB, con ESP-IDF e instalador de Espressif para instalar sin internet), más una guía de cuál compartir.
- Corregido: «Actualizar y reiniciar» podía cerrar el programa sin terminar de actualizar. Ahora el actualizador corre aparte y deja un registro (lumina_actualizar.log en la carpeta temporal).

## 0.5.0 (16-12-2026)
- **Al abrir eliges qué hacer:** «Diseñar pantalla» o «Programar código», la placa y una plantilla para empezar. Los proyectos recientes se abren en el modo elegido.
- **Catálogo de 33 placas y pantallas:** ESP32-P4 (Guition, Espressif, M5Stack Tab5, Waveshare), ESP32-S3 (ESP32-S3-BOX-3, LCD-EV-Board, M5Stack CoreS3 y Dial, Waveshare, VIEWE, Panda Touch), ESP32 y ESP32-C3 (M5Stack Core2/Core, WROVER-KIT, Elecrow, C3-LCDkit), Raspberry Pi y Arduino. Buscador y filtros por chip.
- **Programa para cualquier placa del catálogo:** con el paquete oficial de la placa (BSP) que se descarga solo al compilar; para ESP32 y ESP32-S3 se instala solo el compilador del chip la primera vez. Grabar revisa que el chip conectado sea el correcto.
- **Raspberry Pi:** proyecto LVGL para Linux (pantalla y táctil directos), con «compilar.sh» y arranque automático. **Arduino:** sketch para la CYD (ESP32-2432S028), la LilyGO T-Display-S3 y la Arduino GIGA con su Display Shield.
- **7 objetos nuevos:** Medidor (aguja y escala), Lista, Tabla, Código QR, Botonera, Calendario y Línea.
- **Más estilos:** degradado, sombra completa, contorno, espaciado de letras y líneas, subrayado/tachado, relleno por lado y teñido de imágenes. 12 estilos listos, y copiar/pegar estilo entre objetos.
- **Paletas listas** (Lumina, Industrial, Océano, Bosque, Atardecer, Violeta, Grafito, Neón), cada una con tema oscuro y claro.
- **Plantillas de pantallas:** Panel de máquina (con pantalla de alarmas), Termostato, Reloj y clima, Ajustes e Inicio de sesión.
- **Íconos:** botón para poner íconos de LVGL dentro de textos, botones y listas, y biblioteca de más de 2.000 íconos gratis (Lucide) que se agregan como imagen con el tamaño y color que elijas.
- **Actualizaciones:** al abrir, Lumina Studio pregunta si quieres buscar actualizaciones (del programa y de ESP-IDF); puedes pedir que recuerde tu respuesta.
- **Instalador completo:** en Herramientas, «Armar instalador completo» deja ESP-IDF dentro de la carpeta de Lumina Studio para instalar en otros PC sin internet. Si el paquete está, «Instalar ESP-IDF» lo usa sin descargar nada.
- Visor 0.5.0 para la placa (con los objetos nuevos): En vivo avisa y ofrece cargarlo.

## 0.4.2 (16-12-2026)
- Probado en la placa real: visor 0.4.0 cargado desde la app (15 s), En vivo conecta en ~2,6 s, cada cambio llega en ~70 ms y desconectar tarda ~0,2 s.
- Volver a conectar (En vivo, Monitor o Grabar) usa el mismo puerto de antes sin volver a preguntar.
- Corregido: el actualizador podía quedarse esperando en una ventana negra («find») hasta cerrarla. Ahora trabaja oculto y con tiempo límite.

## 0.4.1 (16-12-2026)
- Corregido: «Instalar ESP-IDF» fallaba al empezar (el instalador de Espressif pedía un valor para «--cleanup»).
- La salida ya no muestra los códigos de color de la consola como cuadrados.
- **Conexión con Claude** (Herramientas → Activar conexión con Claude): Claude puede ver el estado, los errores y capturas de Lumina Studio y manejarlo por archivos en la carpeta «Puente», sin tomar el control de la pantalla. No usa internet ni abre puertos.
- En vivo avisa si la placa tiene un visor más viejo y destaca «Cargar visor en la placa» para actualizarlo (el visor 0.4.0 arregla las tildes de la pantalla de espera).

## 0.4.0 (16-12-2026) — Lumina Studio
- **Nuevo nombre: Lumina Studio**, con ícono propio. En el Administrador de tareas y en la barra de Windows ya no aparece «Electron». Los proyectos `.pantalla` y los recientes siguen funcionando.
- **Programa:** nueva pestaña para escribir el código de la placa en la misma app: archivos del proyecto ESP-IDF, editor de código con colores y autocompletado (objetos del diseño, LVGL y ESP-IDF), **Compilar**, **Grabar en la placa**, **Compilar y grabar** y **Monitor serie**. La interfaz se exporta sola a `components/ui` al compilar; los errores se pueden abrir con un clic en la línea.
- **Herramientas:** instala ESP-IDF 6.1.1 sola, con el instalador oficial de Espressif (EIM), la primera vez.
- **Bibliotecas de la comunidad:** buscar y agregar componentes del registro de Espressif (se descargan al compilar), con recomendadas para la placa.
- **Plugins:** archivos `.lumina-plugin` gratuitos con plantillas, fragmentos de código, bibliotecas recomendadas y paletas (solo datos). Se instalan desde archivo, enlace o catálogo. Viene «Ejemplos de Lumina» con 8 fragmentos para la placa.
- **Tildes, ñ y signos sin cuadrados:** la placa (visor 0.4.0) y el código exportado agregan solos Montserrat con á é í ó ú ñ ü ¿ ¡ ° « » — … €.
- **En vivo ya no se pega:** cada paso tiene tiempo límite, botón Cancelar mientras conecta, registro de lo que está pasando y avisos si el puerto está ocupado o se desenchufa el cable. Desconectar nunca deja la app esperando.
- **Borrar objetos:** la tecla Supr vuelve a funcionar después de editar un campo, y hay botones de basurero en el Inspector y en la Jerarquía.

## 0.3.1 (15-12-2026)
- Todo queda en una sola carpeta: Descargas\Pantalla_Editor con Programa, Instalador (y sus actualizaciones), Proyectos, Codigo_fuente y Documentacion.
- El programa busca las actualizaciones en Pantalla_Editor\Instalador\actualizaciones.

## 0.3.0 (15-12-2026)
Etapa 3 (vista previa con LVGL real) y Etapa 4 por USB (edición en directo en la placa).

- **En vivo:** botón en la barra; conecta la placa por USB y cada cambio se ve en ella en menos de un segundo (el diseño viaja comprimido; imágenes y fuentes se mandan una sola vez). Indicador de conexión y «Guardar en la placa» para que el diseño quede al encenderla, sin PC.
- **Firmware visor** (`esp/visor`): ESP-IDF 6.1 + LVGL 9.3 + el mismo `visor.c` de la vista previa. Imágenes para chip v1.x y v3.x.
- **Cargar visor en la placa:** graba el firmware desde el editor (esptool-js), sin Python; detecta la revisión del chip y elige la imagen.
- **Actualizaciones:** el programa busca `Pantalla_Editor_X.Y.Z.actualizacion` en `Descargas\Pantalla_Editor_instalador\actualizaciones` al abrirse (y en Ayuda → Buscar actualizaciones), la instala y se reinicia solo. `instalar_pantalla_editor.bat` instala la base y deja puesta la versión más nueva.

- **Botón «LVGL real»:** la pantalla del editor la dibuja LVGL 9.3 compilado a WebAssembly, igual que en la placa (fuentes, temas, símbolos y medidas exactas). Se sigue seleccionando, arrastrando y redimensionando como antes; los recuadros de selección siguen lo que dibuja LVGL.
- **Modo Play con LVGL real:** los toques van a LVGL, así que los eventos, las acciones, las animaciones y los cambios de pantalla se comportan como en la placa.
- **Visor en C** (`visor/visor.c`): arma la interfaz desde la descripción del proyecto (JSON) sin compilar. Es la base del firmware «visor» de la Etapa 4.
- Corregido: el modo «Cortar con …» de las etiquetas exportaba una constante que no existe en LVGL 9.3.
- Corregido: las fuentes TTF importadas no se cargaban en la vista previa por la política de seguridad de la ventana.

## 0.2.0 (15-12-2026)
Etapa 2: el editor queda completo para la placa.

- **Fuentes con tildes y ñ:** Montserrat incluida o un TTF/OTF/WOFF propio, con tamaño, suavizado, rangos y símbolos. Se convierten a C al exportar. Una fuente puede ser la base de todo el proyecto. Avisa si un texto usa letras que la fuente no trae.
- **Animaciones:** posición, tamaño, opacidad, escala y rotación, con 7 curvas, espera, ida y vuelta y repeticiones. Se prueban en el modo Play y se reproducen con la acción «Reproducir una animación».
- **Colores del proyecto y temas de color:** un color cambia en todos los objetos que lo usan, y los temas se pueden cambiar en la placa con un evento.
- **Widgets nuevos:** contenedor, pestañas, rodillo, selector numérico, teclado, botón con imagen y gráfico.
- **Acción «Fijar una propiedad»:** posición, tamaño, opacidad, texto, valor, opción o pestaña elegida e imagen.
- **Guías de alineación** con imán (Alt las desactiva).
- **Perfil de placa JC-ESP32P4:** 800×480 a 24 bits y notas del chip v1 en el LEEME exportado.
- **Rutas de exportación** guardadas relativas al archivo del proyecto.
- **Excluir pantallas** de la exportación desde el panel Pantallas.
- La vista previa usa las mismas medidas del tema de LVGL según la resolución.
- Instalador `.exe` para Windows (se instala sin permisos de administrador y asocia los archivos `.pantalla`) e íconos propios.

## 0.1.0 (15-12-2026)
Primera versión probada en la placa real.

- Lanzador con plantillas (800×480, 480×320, 320×240, 1024×600 y tamaño libre), tema claro u oscuro y proyectos recientes.
- Lienzo: arrastrar desde la paleta, soltar dentro de contenedores, mover, redimensionar con 8 manijas, selección múltiple, zoom y desplazamiento.
- 13 widgets: label, button, panel, image, textarea, switch, checkbox, slider, dropdown, arc, bar, led y spinner.
- Paneles de Paleta, Pantallas, Jerarquía e Imágenes (PNG y JPG, hasta 1 megapíxel).
- Inspector con pestañas de Propiedades, Estilo (por parte y estado) y Eventos.
- Deshacer y rehacer (100 pasos), copiar, pegar, duplicar y atajos de teclado.
- Modo Play (F5), consola de mensajes y avisos al exportar.
- Exportación a LVGL 9.3 como componente de ESP-IDF. Compila con `gcc -Wall -Wextra` sin advertencias.

### Límites conocidos
- Las tildes y la ñ salen como cuadrados (Montserrat de LVGL solo trae ASCII).
- La vista previa imita LVGL con HTML; no es LVGL real.
- Solo hay versión portable en zip; falta el instalador .exe.
