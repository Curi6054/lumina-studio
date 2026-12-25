# Actualizar una versión antigua

Esta guía es para quienes ya tienen el programa instalado con su nombre anterior, Lumina Studio, por ejemplo la versión 0.5.4 que se compartió en un `.zip`. **Solo necesitas descargar un archivo de 79 MB.** Tus proyectos no se tocan.

## Qué descargar y qué no

| | |
|---|---|
| ✅ **Descarga solo esto** | **[Lumina_Studio_0.16.0.actualizacion](https://github.com/Curi6054/panelglint/raw/main/actualizaciones/Lumina_Studio_0.16.0.actualizacion)** (79 MB) |
| ❌ No hace falta | El instalador liviano ni el completo |
| ❌ No hace falta | Volver a instalar ESP-IDF |
| ❌ No hace falta | Desinstalar el programa ni mover tus proyectos |

**¿Tienes la 0.7.2 o una más nueva?** No descargues nada: entra a **Ayuda → Buscar actualizaciones** y la app lo hace sola.

Para ver tu versión, abre un proyecto y entra a **Ayuda → Acerca de Lumina Studio**.

## Pasos

**1. Descarga** el archivo de la tabla. No lo abras con doble clic.

**2. Busca la carpeta del programa.** Normalmente es `Descargas\Lumina_Studio`. Si no la encuentras, haz clic derecho en el ícono «Lumina Studio» del escritorio y elige **Abrir la ubicación del archivo**: se abre la carpeta `Programa`. Sube una carpeta y ya estás en `Lumina_Studio`.

**3. Pon el archivo en `Instalador\actualizaciones`.** Si la carpeta `actualizaciones` no existe, créala con ese nombre, en minúsculas y sin tilde. Debe quedar así:

```
Lumina_Studio
├── Programa
└── Instalador
    └── actualizaciones
        └── Lumina_Studio_0.16.0.actualizacion
```

**4. Abre el programa.** Te pregunta si quieres buscar actualizaciones: presiona **Buscar**.

![Ventana «¿Buscar actualizaciones?»](imagenes/guia/actualizar-buscar.png)

**5. Presiona «Actualizar y reiniciar».** El programa se cierra y se vuelve a abrir solo con la versión nueva, que ahora se llama PanelGlint. El ícono del escritorio conserva el nombre anterior.

![Ventana «Hay una actualización»](imagenes/guia/actualizar-lista.png)

Listo. Desde ahora las próximas versiones se descargan solas en **Ayuda → Buscar actualizaciones**, y no tendrás que repetir estos pasos.

## Si algo no sale

**No aparece la ventana del paso 4.** Abre un proyecto y entra a **Ayuda → Buscar actualizaciones**.

**Dice «Todo al día».** El archivo no está en la carpeta correcta o cambió de nombre. Debe llamarse exactamente `Lumina_Studio_0.16.0.actualizacion`. Si lo descargaste dos veces, Windows le agrega `(1)`: quítaselo.

**El programa se cerró y no volvió a abrir.** Espera un minuto y ábrelo desde el ícono. Si sigue en la versión antigua (puede pasar en la 0.5.0 y anteriores), cámbiala a mano:

1. Cierra el programa.
2. Entra a `Lumina_Studio\Programa\resources` y cambia el nombre de `app.asar` a `app.asar.anterior`.
3. Copia ahí el archivo que descargaste y cámbiale el nombre a `app.asar`.
4. Abre el programa.

Si algo falla, borra el `app.asar` nuevo y devuélvele su nombre al anterior: queda como antes.

**Tu programa se llama «Pantalla Editor».** Es de antes de la 0.4.0. En ese caso sí conviene usar el [instalador liviano](README.md#descargar). Tus proyectos `.pantalla` siguen sirviendo.

¿Otro problema? [Infórmalo con este formulario](https://github.com/Curi6054/panelglint/issues/new?template=1-problema.yml).
