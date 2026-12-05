# Atajos de Neovim

`Space` es la tecla líder. Usá el modo normal salvo donde se indica otro.

## Proyecto y búsqueda

| Atajo | Acción |
| --- | --- |
| `Space e` o `:tree` | Abrir o cerrar el árbol |
| `Space E` | Revelar el archivo actual en el árbol |
| Arrastrar el borde, `Space h` / `Space l` en el árbol o `:NvimTreeResize 45` | Cambiar el ancho del explorador; se recuerda entre aperturas y reinicios |
| `Enter` en el árbol | Abrir el archivo y mantener el explorador abierto |
| `a` en el árbol | Crear un archivo o carpeta |
| `r` o `u` en el árbol | Renombrar o editar la ruta completa para mover; actualizar referencias si el LSP lo admite |
| `U` en el árbol | Activar o desactivar el filtro de carpetas |
| `g?` en el árbol | Ver los atajos del árbol |
| `Space p` o `Space fs` | Encontrar un archivo con Telescope, incluidas las carpetas ocultas |
| `Space rg` | Buscar texto en el proyecto, incluidas las carpetas ocultas |
| `Space P` | Buscar la palabra actual o la selección visual de una línea, incluidas las carpetas ocultas |
| `Space n` | Limpiar el resaltado de búsqueda y de referencias |
| `Space s` | Escribir dos caracteres y saltar con EasyMotion |
| `Space rf` | Buscar y reemplazar en el archivo actual con vista previa y confirmación |
| `Space rr` | Buscar y reemplazar con una expresión regular en el archivo actual |
| `Space rp` | Abrir el panel de reemplazo en el proyecto |
| `R` en el panel de reemplazo | Aplicar al disco los reemplazos del proyecto |
| `Esc` y luego `Space c` en el panel de reemplazo | Cerrar el panel |
| `Space bf` | Buscar en buffers abiertos |
| `Space da` | Buscar diagnósticos con Telescope |
| `Ctrl+q` en Telescope | Enviar resultados a quickfix |
| `Esc` en Telescope | Cerrar directamente el panel |

## LSP y formato

| Atajo | Acción |
| --- | --- |
| `gd`, `gy`, `gi` | Ir a la definición, tipo e implementación |
| `Ctrl+clic izquierdo` sobre un símbolo, en modo normal | Ir a su definición con la navegación nativa de tags/LSP |
| `grr` | Buscar referencias en Telescope con vista previa del archivo |
| `Space rh` | Resaltar las referencias del símbolo en el archivo actual |
| `Enter` o `Esc` en el panel de referencias | Ir a la referencia elegida o cerrar el panel |
| `K` | Ver documentación del símbolo |
| `Space rn` o `grn` | Renombrar el símbolo |
| `Space a` o `gra` | Elegir acciones de código en Telescope, en modo normal o visual |
| `Ctrl+n` / `Ctrl+p` o flechas en acciones | Recorrer opciones; escribir filtra, `Enter` aplica y cierra, `Esc` cancela |
| `Space ia` | Agregar imports faltantes; en Java también organizarlos |
| `Space io` | Organizar imports con el servidor del lenguaje |
| `Space iu` | Eliminar imports sin usar en JavaScript, TypeScript y React |
| `Space cf` | Aplicar una corrección de archivo de tipo `source.fixAll` |
| `Space re` | Elegir una extracción con Telescope, en modo normal o visual |
| `Space f` en modo normal | Formatear manualmente el archivo |
| `Space f` en modo visual | Formatear manualmente la selección |
| `Space gf` en modo normal | Formatear los bloques agregados o modificados sin stage del archivo actual, incluidos cambios sin guardar |
| `:ConformInfo` | Ver el formateador y su disponibilidad; el formato no se ejecuta al guardar |
| `Space ef` | Aplicar correcciones automáticas de ESLint |
| `[g`, `]g` | Ir al diagnóstico anterior y siguiente |
| `Space dd` | Ver el diagnóstico bajo el cursor |
| `Ctrl+L` o `Ctrl+x Ctrl+o` | Pedir completado LSP en modo insertar |
| `Space uh` | Mostrar u ocultar las anotaciones de tipos y parámetros del LSP |
| `Tab`, `Shift+Tab` | Recorrer sugerencias o campos de un snippet |
| `Enter` o `Ctrl+y` | Aceptar la sugerencia seleccionada |
| `Alt+l` | Aceptar la sugerencia en línea si Copilot está activado |
| `:LspTypescriptSourceAction` | Ver acciones sobre todo el archivo de TypeScript o JavaScript |
| `:LspPyrightSetPythonPath /ruta/al/python` | Cambiar el intérprete Python usado por Pyright |
| `:LspPyrightOrganizeImports` | Organizar imports del archivo Python |

Python, Go, Lua, Markdown/MDX, JSON/JSONC y Bash usan los mismos atajos de completado (`Ctrl+L`), navegación (`gd`, `grr`), renombrado (`Space rn`) y acciones (`Space a`) cuando el servidor ofrece esa función. `Space f` aplica formato manual con Ruff, goimports, StyLua, Prettier o shfmt según el archivo. Guardar no formatea.

Angular, Angular Universal/SSR, Vue 3 y Next.js usan estos mismos atajos. En Angular, `gd` también navega de una referencia del template a su componente; en Vue, entre template y script. `Space f` formatea con Prettier el archivo o la selección, con el parser de Angular para sus templates. `Ctrl+\` abre la terminal para ejecutar el script de desarrollo del proyecto.

## Multicursor y edición

| Atajo | Acción |
| --- | --- |
| `(`, `{`, `[`, `"`, `'` en modo insertar | Insertar el par y dejar el cursor entre ambos |
| `Enter` entre `()`, `{}` o `[]` en modo insertar | Abrir una línea interior indentada y mover el cierre a su propia línea; si hay una sugerencia seleccionada, aceptarla |
| `Space C` con texto seleccionado | Elegir un formato como camelCase, snake_case o Title Case |
| `Space C` con selecciones de Visual Multi | Convertir todas las selecciones con `c` para camelCase, `s` para snake_case o `t` para Title Case |
| `Ctrl+n` | Seleccionar la siguiente coincidencia en modo normal o visual |
| `\\A` | Seleccionar todas las coincidencias en modo normal o visual |
| `Space mk` o `Ctrl+Shift+Command/Super+↑` | Agregar un cursor arriba |
| `Space mj` o `Ctrl+Shift+Command/Super+↓` | Agregar un cursor abajo |
| `Option+Shift+clic izquierdo` en macOS / `Alt+Shift+clic izquierdo` en Linux/Windows | Iniciar Visual Multi o agregar un cursor donde hagas clic, en modo normal |
| `w`, `e`, `b`, `h`, `l` con Visual Multi activo | Mover todos los cursores; en modo selección, extender todas las selecciones |
| `Tab` con Visual Multi activo, en modo normal | Alternar entre cursores y selecciones múltiples |
| `siw` con Visual Multi activo | Seleccionar la palabra completa bajo cada cursor |
| `c` con regiones activas | Reemplazar las coincidencias seleccionadas |
| `Esc` | Salir de Visual Multi. En modo insertar, presionalo dos veces |
| `gcc` o `Ctrl+/` | Comentar o descomentar la línea |
| `gc` o `Ctrl+/` en modo visual | Comentar o descomentar la selección |
| `J`, `K` en modo visual | Mover la selección hacia abajo y arriba |
| `Ctrl+c` en modo visual | Copiar al portapapeles |
| `Space ;` | Agregar punto y coma al final de la línea |

`Command` corresponde a `⌘` en macOS y `Super` a la tecla Windows en Linux/Windows. La combinación requiere que el terminal envíe esos modificadores a Neovim; si el terminal o el sistema la intercepta, usá `Space mk` / `Space mj`.

Para `Option/Alt+Shift+clic` en cmux/Ghostty, configurá `mouse-shift-capture = always` en `~/.config/ghostty/config`. En cmux aplicalo desde **cmux → Reload Configuration**; en Ghostty para Linux, usá la acción **Reload Config**. Usalo en modo normal, después de `Esc`. `Ctrl+clic` conserva la navegación a la definición.

## Historial del cursor

| Atajo | Acción |
| --- | --- |
| Clic izquierdo en otra línea en modo normal | Registrar la posición anterior en la ventana de edición activa |
| `Space -` o `Ctrl+o` | Volver a la posición anterior |
| `Space =` | Avanzar en el historial |
| Botón lateral Atrás del mouse (`X1Mouse`) | Volver a la posición anterior, en modo normal |
| Botón lateral Adelante del mouse (`X2Mouse`) | Avanzar en el historial, en modo normal |
| `F18` / `F19` | Retroceder / avanzar; destinos opcionales para remapear los botones laterales en cmux |
| `:jumps` | Ver el historial de la ventana actual |

cmux 0.65.2 no reenvía los botones laterales. Para usarlos, configurá un perfil exclusivo de cmux en una app como LinearMouse: **Atrás → F18**, **Adelante → F19**. Los mapeos nativos `X1Mouse` / `X2Mouse` siguen disponibles para Ghostty en Linux.

## Macros

| Atajo | Acción |
| --- | --- |
| `qa` y luego `q` | Empezar a grabar en el registro `a` y detener la grabación |
| `@a` o `3@a` | Ejecutar la macro `a` una o tres veces |
| `@@` | Repetir la última macro |

## Buffers, ventanas y pestañas

| Atajo | Acción |
| --- | --- |
| `Space w`, `Space q`, `Space Q` | Guardar, cerrar la ventana o cerrarla descartando cambios |
| `Tab`, `Shift+Tab` en modo normal | Siguiente buffer y buffer anterior |
| Clic en `×` en la cabecera de un split | Cerrar ese split |
| `Alt+→`, `Alt+←` | Siguiente buffer y buffer anterior |
| `Space bd`, `Space bD`, `Space F4` | Cerrar, forzar el cierre o eliminar el buffer |
| `Space ba` | Cerrar todos los buffers con `:%bd`, sin forzar cambios sin guardar |
| `gt`, `gT` | Pestaña siguiente y anterior |
| `:tabnew`, `:tabclose` | Crear y cerrar la pestaña actual |
| `Space ur` o `:e!` | Recargar el archivo desde disco y descartar los cambios sin guardar |
| `Space L` | Abrir el panel de plugins de Lazy |
| `Ctrl+j`, `Ctrl+k` | Desplazar la ventana diez líneas abajo y arriba |
| `Space h`, `Space l` | Reducir y ampliar el ancho de la ventana |

## Sesiones y tmux

Las sesiones se guardan al salir y se restauran al iniciar `nvim` o `nvim .` desde el mismo directorio. Guardá los cambios de los archivos antes de cerrar Neovim. La `S` de estos atajos es mayúscula.

`Space S` es un prefijo: requiere la siguiente tecla (`r`, `s`, `l` o `d`). `Space s`, con minúscula, activa el salto de EasyMotion.

| Atajo | Acción |
| --- | --- |
| `Space Sr` | Restaurar la sesión del directorio actual |
| `Space Ss` | Elegir una sesión guardada con Telescope |
| `Space Sl` | Restaurar la última sesión guardada |
| `Space Sd` | Desactivar el guardado de la sesión hasta cerrar Neovim |
| `Space td` | Desconectar tmux conservando Neovim y sus buffers en ejecución |
| `Ctrl+b` y después `d`, dentro de tmux | Desconectar con el atajo predeterminado de tmux |

## Bases de datos

El cliente se carga solamente al usar `Space D`, `Space df` o sus comandos. Abrir un SQL normal no lo carga. Los atajos de consulta requieren una conexión asignada.

| Atajo | Acción |
| --- | --- |
| `Space D` | Abrir o cerrar Dadbod UI; `D` mayúscula |
| `A` en el panel o `:DBUIAddConnection` | Agregar una conexión |
| `Enter` u `o` en el panel | Conectar, expandir o abrir la opción seleccionada; **New query** crea una consulta |
| `Space df` desde un SQL | Asignar una conexión al buffer o revelarlo en el panel |
| `Space de` en modo normal o visual | Ejecutar la consulta completa o la selección |
| `Space dw` en una consulta temporal | Guardar una consulta reutilizable; escribir el nombre con `.sql` |
| `Space dp` | Editar los parámetros de la consulta |
| `Ctrl+L` en una consulta vinculada, modo insertar | Completar tablas y columnas de la conexión |
| `Tab`, `Shift+Tab`, `Enter` en el menú | Recorrer y aceptar las sugerencias |

Guardar no ejecuta SQL ni formatea. Usá `Space de` para ejecutar y `Space f` para formatear manualmente.

## Git y terminal

| Atajo | Acción |
| --- | --- |
| `Space G` | Abrir LazyGit en la raíz del repositorio |
| `q` en LazyGit | Cerrar LazyGit y volver al editor |
| `e` en LazyGit | Abrir el archivo seleccionado como buffer en la ventana principal de Neovim |
| `:Git` | Abrir el estado de Git con Fugitive |
| `Space gd` | Comparar el archivo actual con HEAD |
| `Space gf` | Formatear los bloques modificados sin stage del archivo actual |
| `Space gD` | Preguntar la rama y comparar el archivo actual con ella |
| `Space gR` en el archivo de trabajo del diff | Aceptar el bloque actual de REMOTE (etapa 3 en Fugitive) |
| `Space gL` en el archivo de trabajo del diff | Aceptar el bloque actual de LOCAL/HEAD (etapa 2 en Fugitive) |
| `Space gc` | Crear un commit con los cambios agregados al índice |
| `Space gH` | Abrir el historial del archivo actual en Diffview, con commits y diff lado a lado |
| `Space gH` en modo visual | Ver el historial de las líneas seleccionadas |
| `j` / `k` y `Enter` en el historial de Diffview | Recorrer entradas y mostrar el diff de la elegida |
| `Tab` / `Shift+Tab` en Diffview | Mostrar el diff de la entrada siguiente / anterior |
| `L` en el historial de Diffview | Ver los detalles del commit |
| `g!` en el historial de Diffview | Abrir los filtros del historial, como autor y mensaje |
| `gf` en Diffview | Abrir el archivo de trabajo en la pestaña de edición anterior |
| `q` / `Esc` en los paneles principales de Diffview | Cerrar Diffview y volver al editor |
| `g?` en Diffview | Mostrar la ayuda de los atajos del panel actual |
| `s`, `u`, `=`, `cc` en el estado de Git | Agregar al índice, sacar del índice, mostrar diff y abrir el editor de commit |
| `[c`, `]c` | Ir al bloque de cambios anterior y siguiente |
| `Space gb` | Mostrar u ocultar el autor y la fecha del cambio de la línea actual en la barra de estado |
| `Space ghp`, `Space ghs`, `Space ghr` | Previsualizar, agregar al índice o revertir el bloque de cambios |
| `Ctrl+\` | Abrir o cerrar la terminal horizontal |
| `Space tf` | Abrir la terminal flotante |
| `Space ai` | Abrir Claude Code en una terminal flotante si el CLI está instalado |
| `Space x` | Ejecutar el archivo actual con Node.js |
| `Space jt` | Ejecutar la clase de prueba actual con Maven |
