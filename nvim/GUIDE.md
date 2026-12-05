# Neovim como IDE

`Space` es la tecla líder. La mayoría de los atajos de esta guía se usan en modo normal. Consultá la [referencia de atajos](./KEYMAPS.md) para ver los demás.

## Primera instalación

Necesitás Neovim 0.11.3 o posterior, Git, Node.js con npm, ripgrep (`rg`) y un compilador de C para los parsers de Tree-sitter. Para Java necesitás un JDK 21 o posterior para ejecutar JDTLS, Python 3.9 o posterior para su lanzador y el JDK que pida tu proyecto. Para instalar `sqls` con Mason necesitás Go.

1. Abrí Neovim y esperá a que lazy.nvim instale los plugins. Usá `Space L` para abrir el panel y `:Lazy restore` para recuperar las versiones de `lazy-lock.json`.
2. Ejecutá en Neovim los comandos de Mason que correspondan a los lenguajes que usás. También podés elegir los paquetes desde `:Mason`.

   ```vim
   :MasonInstall typescript-language-server html-lsp css-lsp json-lsp
   :MasonInstall eslint-lsp
   :MasonInstall jdtls
   :MasonInstall sqls
   :MasonInstall pyright ruff
   :MasonInstall gopls goimports
   :MasonInstall lua-language-server stylua
   :MasonInstall marksman
   :MasonInstall bash-language-server shfmt shellcheck
   :MasonInstall angular-language-server@22.2.6 vue-language-server
   ```

3. Cuando termine la instalación, volvé a abrir el archivo del proyecto. Si el servidor no se conecta, revisá `:checkhealth vim.lsp` en ese archivo y `:MasonLog` para errores de instalación.

### Formato manual

El formato se ejecuta con `Space f`: en modo normal formatea el archivo y, en modo visual, la selección. Guardar con `Space w` o `:w` no formatea ni elimina espacios finales. Después de formatear, guardá cuando quieras escribir los cambios en disco.

| Lenguajes | Formateador |
| --- | --- |
| JavaScript / Node.js, TypeScript y React (`.jsx`, `.tsx`) | Prettier |
| HTML, CSS, SCSS, Less, JSON y JSONC | Prettier |
| Java | google-java-format |
| SQL y MySQL | sql-formatter |
| Python | Ruff |
| Go | goimports; gofmt como alternativa si falta goimports |
| Lua | StyLua |
| Markdown y MDX | Prettier |
| Bash / scripts `.sh` | shfmt |
| Angular HTML, Vue (`.vue`) y Next.js (`.js`, `.jsx`, `.ts`, `.tsx`) | Prettier |

Los ejecutables se gestionan con Mason. Para instalarlos en otra máquina:

```vim
:MasonInstall prettier google-java-format sql-formatter@15.9.0
:MasonInstall ruff goimports stylua shfmt
```

Conform busca el Prettier del proyecto cuando está disponible y respeta su configuración, como `.prettierrc`. Para SQL, podés definir el dialecto y el estilo en `.sql-formatter.json`; no hace falta una conexión a la base de datos para formatear. El tipo de archivo `mysql` usa el dialecto MySQL.

Conform se carga al usar el atajo o `:ConformInfo`, que muestra los formateadores disponibles para el archivo actual. Si falta el ejecutable configurado y el LSP ofrece formato, se usa como alternativa.

Ruff respeta `pyproject.toml` o `ruff.toml`; StyLua, `stylua.toml` o `.stylua.toml`; shfmt respeta `.editorconfig`. `goimports` también agrega imports resolubles y elimina los que no se usan al formatear. `gofmt` viene con Go y sirve como alternativa sin organizar imports.

Los templates HTML de Angular se detectan como `htmlangular` dentro de su proyecto y usan el parser `angular` de Prettier. Los archivos `.vue` usan el parser de Vue, con sus bloques de template, script y estilos. Next.js conserva los formateadores de JavaScript y TypeScript. El formato sigue siendo manual con `Space f`.

Para formatear los bloques modificados del archivo actual, usá `Space gf` en modo normal. Compara el buffer, incluidos los cambios sin guardar, con el índice de Git. Procesa las líneas agregadas o modificadas que todavía no están staged; omite las eliminaciones puras. El archivo debe estar seguido por Git.

El formato se aplica por rangos: algunos formateadores pueden ajustar la instrucción o bloque que contiene la línea modificada. Revisá el resultado con `Space gd` y guardá con `Space w`. El atajo no guarda ni agrega cambios al stage. Para un archivo nuevo que Git aún no sigue, usá `Space f`.

## Apariencia

Neovim usa **OneDark** con la variante `dark` al iniciar.

La cabecera de cada split muestra su archivo. La barra de estado incluye el modo, la ruta, la rama Git, el símbolo en el que estás cuando el LSP lo informa, y la posición del cursor. Los iconos y separadores se ven con una fuente compatible con Nerd Font en el terminal.

Cuando falta espacio, el recorte comienza por el principio de la ruta para dejar visible su parte final y dar espacio al blame y los demás indicadores. `<` marca el inicio del texto recortado; el ajuste se recalcula al cambiar el ancho del terminal.

Las guías verticales muestran la indentación. Los servidores compatibles muestran tipos y nombres de parámetros junto al código. Usá `Space uh` para mostrar u ocultar esas anotaciones en el archivo actual.

## Abrir y navegar un proyecto

Desde la raíz del repositorio, ejecutá `nvim .` para abrir el árbol o `nvim` para empezar con un buffer vacío. Telescope busca desde el directorio actual, que podés consultar con `:pwd`.

Al seleccionar un archivo con `Enter`, el explorador permanece abierto y el foco pasa al archivo. Usá `Space e` para cerrar o volver a abrir el explorador cuando quieras.

El explorador recuerda el último ancho que usaste, también después de cerrar y volver a abrir Neovim. Podés cambiarlo arrastrando su borde, con `Space h` / `Space l` mientras tenga el foco, o con `:NvimTreeResize 45` para usar 45 columnas. Se guarda una preferencia global en el directorio de estado de Neovim (`nvim-tree-width`); si no existe, empieza con 32 columnas. Se lee al cargar el explorador y se guarda al cambiar el ancho.

| Atajo | Acción |
| --- | --- |
| `Space e` | Abrir o cerrar el árbol |
| `Space E` | Revelar el archivo actual en el árbol |
| `U` dentro del árbol | Mostrar u ocultar las carpetas filtradas, como `node_modules`, `target` y `dist` |
| `Space p` | Buscar un archivo por nombre con Telescope |
| `Space rg` | Buscar texto en el proyecto con ripgrep |
| `Space P` | Buscar la palabra bajo el cursor o la selección visual de una línea desde la raíz Git o el directorio actual |
| `Space n` | Limpiar el resaltado de búsqueda y de referencias |
| `Space s` | Saltar a dos caracteres visibles con EasyMotion |
| `Space bf` | Buscar entre los buffers abiertos |

En Telescope, presioná `Enter` para abrir el resultado elegido y `Esc` para cerrar directamente el panel. `Ctrl+q` envía los resultados a quickfix, donde podés recorrerlos con `:cnext` y `:cprev`. Usá `:Telescope` para descubrir otros buscadores.

`Space p` (y `Space fs`), `Space rg` y `Space P` incluyen archivos y carpetas ocultos, como `.github` o `.config`. Se excluyen `.git` y `node_modules` desde ripgrep para evitar recorrerlos. Se respetan `.gitignore` y los demás archivos de exclusión de ripgrep. Para buscar archivos ignorados puntualmente, usá `:Telescope find_files no_ignore=true`; las exclusiones de `.git` y `node_modules` se mantienen.

### Buscar y reemplazar

- **Archivo actual con `Space rf`.** Escribí el texto que querés buscar, pulsá `→` para pasar al reemplazo y escribí el texto nuevo. Revisá la vista previa y pulsá `Enter`. En cada coincidencia, `y` reemplaza, `n` salta, `a` aplica las restantes y `q` termina. Guardá el archivo para escribir los cambios en disco.
- **Expresión regular con `Space rr`.** Usá el mismo flujo con la sintaxis *very magic* de Vim. Por ejemplo, buscá `id_([0-9]+)` y reemplazá por `item_\1` para convertir `id_42` en `item_42`.
- **Proyecto con `Space rp`.** El panel busca desde la raíz Git o el directorio actual. Guardá los cambios que quieras incluir, completá **Search** y **Replace** y revisá los resultados. Podés acotar por ruta o extensión con **Files Filter**. Pulsá `Esc` y luego `R` para aplicar el reemplazo en disco. Para cerrar el panel, pulsá `Esc` y después `Space c`.

### Historial del cursor

En modo normal, al hacer clic en otra línea de la ventana de edición activa se guarda la posición anterior. Después de hacer clic en las líneas 10, 25 y 40, usá `Space -` para volver a 25 y 10, y `Space =` para avanzar. También podés retroceder con `Ctrl+o`. Cada ventana mantiene su propio historial, que podés consultar con `:jumps`.

Los botones laterales **Atrás** y **Adelante** del mouse recorren el mismo historial en modo normal, conservando los atajos de teclado. Neovim los recibe como `X1Mouse` y `X2Mouse`; el terminal y el software del mouse deben enviarlos a la aplicación en vez de usarlos para sus propias acciones.

En **cmux 0.65.2**, los botones laterales no se reenvían al terminal: su implementación de `otherMouseDown` / `otherMouseUp` solo entrega el botón central. La opción `mouse-shift-capture` controla el modificador Shift y no habilita estos botones. Esto se puede comprobar con `:lua print(vim.fn.keytrans(vim.fn.getcharstr()))`: si no aparece nada al pulsar un botón lateral, usá `Esc` para salir de la espera.

Para conservar cmux, podés usar [LinearMouse](https://linearmouse.app/es-ES/) u otra app que permita remapear botones por aplicación. Creá un perfil solo para **cmux** (`com.cmuxterm.app`) y asigná **Atrás → F18** y **Adelante → F19** como acciones de teclado. Neovim ya tiene esos dos alias para recorrer el historial en modo normal; reinicialo o ejecutá `:luafile ~/.config/nvim/lua/config/keymaps.lua` para cargarlos. El remapeador requiere el permiso de Accesibilidad de macOS para convertir los clics en teclas. Los demás programas conservan sus botones originales al limitar el perfil a cmux.

Los alias usan teclas de función para evitar que el avance se confunda con `Tab`, que en esta configuración cambia de buffer. En Ghostty para Linux siguen funcionando directamente `X1Mouse` / `X2Mouse`, sin remapeador.

### Buffers, ventanas y pestañas

La barra superior de buffers está desactivada. Bufferline conserva su configuración y su instalación: para reactivarlo, cambiá `cond = false` por `cond = true` en `lua/plugins/ui.lua` y reiniciá Neovim. Al reactivarlo, muestra los archivos abiertos y permite cambiar de archivo con un clic o cerrarlo con `×`; `●` indica cambios sin guardar.

Una ventana muestra un buffer y una pestaña de Neovim agrupa ventanas.

| Qué querés hacer | Atajo o comando |
| --- | --- |
| Cambiar de buffer | `Tab` adelante, `Shift+Tab` atrás o `Space bf` para elegir |
| Cerrar el buffer actual | `Space bd` |
| Cerrar todos los buffers y dejar Neovim abierto | `Space ba` (`:%bd`, sin forzar cambios sin guardar) |
| Volver a la última versión guardada y descartar los cambios sin guardar | `Space ur` o `:e!` |
| Cambiar de pestaña | `gt` adelante, `gT` atrás |
| Crear o cerrar una pestaña | `:tabnew` o `:tabclose` |
| Cerrar la ventana actual | `Space q` |

### Recuperar la sesión y usar tmux

[persistence.nvim](https://github.com/folke/persistence.nvim) guarda automáticamente los archivos abiertos, pestañas, ventanas y posiciones al salir de Neovim. Al ejecutar `nvim` o `nvim .` desde el mismo directorio, restaura esa sesión. Cada directorio tiene su sesión; en la raíz de un repositorio también se distingue la rama Git. Si abrís un archivo explícito, por ejemplo `nvim Main.java`, se respeta ese archivo sin restaurar la sesión encima.

Si Neovim ya estaba abierto cuando se agregó el plugin, ejecutá `:Lazy load persistence.nvim` para activar el guardado antes de salir.

| Atajo | Acción |
| --- | --- |
| `Space Sr` | Restaurar la sesión del directorio actual |
| `Space Ss` | Elegir una sesión guardada con Telescope |
| `Space Sl` | Restaurar la última sesión guardada |
| `Space Sd` | Desactivar el guardado de la sesión durante esta ejecución |
| `Space td` | Desconectar el cliente de tmux y mantener Neovim abierto |

La `S` es mayúscula. `Space Sd` no cierra Neovim ni guarda archivos; permite salir conservando la sesión guardada anterior. Si cerrás todos los buffers con `Space ba`, ese espacio de trabajo vacío también queda guardado. Las sesiones se almacenan en el directorio de estado de Neovim, normalmente `~/.local/state/nvim/sessions/`.

La sesión conserva la disposición de los archivos; su contenido se lee de disco al restaurar. Guardá las ediciones con `Space w` o `:wall` antes de cerrar Neovim. Los cambios descartados con `:q!` o `:qa!` no se recuperan mediante Persistence.

Para conservar Neovim ejecutándose, incluidas las ediciones sin guardar, usá tmux. Desde la carpeta del proyecto:

```sh
tmux new-session -A -s mi-proyecto
nvim
```

`Space td`, o el atajo predeterminado de tmux `Ctrl+b` seguido de `d`, desconecta el terminal manteniendo la sesión en segundo plano. Volvé a ejecutar `tmux new-session -A -s mi-proyecto` para regresar al mismo Neovim. Esto conserva el proceso mientras el servidor de tmux siga vivo; después de reiniciar el equipo, Persistence permite recuperar los archivos guardados y su disposición.

Tmux es opcional: la restauración de archivos funciona sin él. `Space td` avisa si Neovim no está dentro de tmux. La configuración no modifica los atajos globales ni las preferencias de tmux.

## Grabar y repetir macros

En modo normal, presioná `qa` para grabar tus teclas en el registro `a`. Neovim muestra `recording @a` mientras grabás. Volvé a modo normal y presioná `q` para terminar. `@a` ejecuta la macro, `@@` repite la última y `3@a` ejecuta la macro de `a` tres veces.

Por ejemplo, para agregar un punto y coma al final de varias líneas, grabá `qa` → `A;` → `Esc` → `j` → `q`. La primera línea ya quedó editada durante la grabación. Usá `3@a` para aplicar el cambio a las tres siguientes.

## Navegar y refactorizar código

1. Poné el cursor sobre un símbolo. Usá `gd` para ir a su definición o `grr` para abrir sus referencias en Telescope con vista previa. La lista muestra el nombre del archivo, la línea y la columna. Podés escribir para filtrar los resultados. `Enter` salta a la referencia elegida y cierra el panel. `Esc` lo cierra sin moverte.
2. Presioná `Space rn`, escribí el nuevo nombre y confirmá con `Enter`. El servidor actualiza la declaración y las referencias que reconoce en el proyecto. Revisá los cambios y guardá los buffers modificados con `:wall`.
3. Presioná `Space a` sobre un símbolo o desde una selección visual para ver sus acciones de código en un menú compacto de Telescope. Escribí para filtrar, recorré las opciones con `Ctrl+n` / `Ctrl+p` o las flechas y elegí con `Enter`; el menú se cierra al aplicar la acción. `Esc` cierra sin aplicar cambios. El servidor decide qué acciones ofrece, como implementar métodos, generar constructores o extraer una función a partir de las líneas seleccionadas.

Para resaltar las referencias del símbolo en el archivo actual, poné el cursor sobre el nombre y pulsá `Space rh`. `Space n` quita el resaltado.

Al detener el cursor sobre una palabra durante unos 300 ms, se resaltan sutilmente sus coincidencias completas en el archivo. El resaltado se limpia al mover el cursor, entrar en modo insertar o pulsar `Space n`.

En modo insertar, usá `Ctrl+L` para pedir sugerencias LSP. También podés usar la secuencia nativa `Ctrl+x Ctrl+o`. El menú se abre automáticamente con los caracteres de activación del servidor, como `.` en TypeScript. Recorré las sugerencias con `Tab` y `Shift+Tab` y aceptá la seleccionada con `Enter`; `Ctrl+E` cancela el menú. En un snippet, `Tab` y `Shift+Tab` también mueven el cursor entre campos.

### Imports y acciones de desarrollo

Estos atajos usan el servidor del lenguaje del proyecto:

| Atajo | Acción |
| --- | --- |
| `Space ia` | Agregar imports faltantes en JavaScript, TypeScript, React o Java |
| `Space io` | Ordenar y organizar imports |
| `Space iu` | Eliminar imports sin usar en JavaScript, TypeScript y React |
| `Space cf` | Aplicar las correcciones de archivo que ofrece el servidor |
| `Space re` | Elegir con Telescope una extracción de variable, función o método; también desde una selección visual |
| `Space rn` | Renombrar un símbolo y sus referencias |

En Java, `Space ia` y `Space io` usan **Organize Imports** de JDTLS: agrega imports resolubles, ordena y elimina los innecesarios. Si hay varios tipos con el mismo nombre, elegí el paquete correcto. En TypeScript, `Space io` ordena los imports y `Space iu` elimina los que no se usan.

Para una corrección puntual, poné el cursor sobre el error y usá `Space a`; también ofrece generar constructores, implementar métodos o cambiar una firma cuando el servidor lo permite. `Space cf` ejecuta las acciones `source.fixAll` disponibles, por ejemplo convertir una función con `await` en `async`. Para las correcciones de ESLint, seguí usando `Space ef`. Los atajos directos aplican una acción única; si hay varias, elegí una en Telescope. La integración usa `telescope-ui-select.nvim` y se carga con Telescope al conectarse el primer LSP o al abrir un buscador.

Los imports dependen de que el servidor haya indexado el proyecto y pueda resolver sus dependencias. Revisá los cambios y guardá con `Space w` o `:wall` si se modificaron varios archivos.

### Renombrar o mover archivos y actualizar referencias

[nvim-lsp-file-operations](https://github.com/antosha417/nvim-lsp-file-operations) conecta el árbol con los servidores de lenguaje. Se carga al abrir el árbol.

1. Abrí un archivo del proyecto y esperá a que su servidor termine de iniciar e indexar.
2. Usá `Space E` para localizarlo en el árbol y `r` para cambiar su nombre. Con `u` podés editar la ruta completa para moverlo a otra carpeta.
3. El servidor actualiza los imports y referencias que reconoce. Por ejemplo, al renombrar `math.ts` a `greeting.ts`, un import desde `./math` pasa a `./greeting`, incluso en archivos que estaban cerrados.
4. El nombre cambia en disco. Las ediciones de referencias quedan en buffers para revisarlas; guardalas con `:wall`.

La actualización depende del soporte del servidor y se activa al renombrar desde el árbol de Neovim. Para renombrar variables, funciones o clases, usá `Space rn` sobre el símbolo.

### Sugerencias de IA con GitHub Copilot

Copilot se carga al invocar `:Copilot`. Necesita Node.js 22 o posterior y una cuenta de GitHub con acceso a Copilot. Para usarlo por primera vez, ejecutá `:Copilot auth` y completá el inicio de sesión. En sesiones siguientes, activalo con `:Copilot enable`. Copilot usa el contexto del código para generar sugerencias en línea. Aceptalas con `Alt+l` y desactivá Copilot con `:Copilot disable`.

## Edición y varios cursores

El autocierre lo hace [nvim-autopairs](https://github.com/windwp/nvim-autopairs), que se carga al entrar en modo insertar. Escribir una comilla, paréntesis, llave o corchete de apertura agrega su cierre y deja el cursor entre los dos.

Presioná `Enter` entre `()`, `{}` o `[]` para abrir una línea interior indentada y dejar el cierre en su propia línea. La indentación usa Tree-sitter y las reglas del lenguaje, respetando la configuración del archivo. Por ejemplo, dentro de un método Java (`|` representa el cursor):

```java
class Example {
  void run() {
    |
  }
}
```

Si hay una sugerencia de autocompletado seleccionada, `Enter` la acepta. Sin una sugerencia seleccionada, inserta el salto de línea. No hace falta instalar otro plugin para este comportamiento.

Para cambiar el formato de un texto, seleccioná con `v`, pulsá `Space C` y elegí un estilo con `Enter`. Por ejemplo, `nombre de usuario` se puede convertir en `nombreDeUsuario`, `nombre_de_usuario`, `Nombre De Usuario` o `nombre-de-usuario`.

Para modificar coincidencias de texto en el mismo archivo, poné el cursor sobre una palabra y presioná `Ctrl+n` una vez por cada coincidencia que quieras seleccionar. También podés empezar con texto seleccionado en modo visual. Presioná `c`, escribí el reemplazo y pulsá `Esc` para terminar de insertar y otra vez para salir de Visual Multi.

Usá `\\A` (dos barras invertidas y una A mayúscula) para seleccionar todas las coincidencias. Agregá un cursor en la línea de abajo con `Ctrl+Shift+Command+↓` en macOS o `Ctrl+Shift+Super+↓` en Linux/Windows; usá `↑` para la línea de arriba. Neovim identifica Command/Super con el modificador `D`. El terminal debe enviar la combinación completa al editor. `Space mj` y `Space mk` también agregan cursores abajo y arriba y sirven en terminales que no transmiten Command/Super. Para cambiar el nombre de un símbolo y sus referencias, usá `Space rn`.

Al agregar cursores verticalmente, Visual Multi empieza en modo cursor: `w`, `e`, `b`, `h` y `l` mueven todos los cursores. Para seleccionar texto con todos, pulsá `Tab` y después el movimiento: `e` extiende hasta el final de la palabra y `w` hasta el inicio de la siguiente. Pulsá `Tab` otra vez para volver al modo cursor. Mientras Visual Multi está activo, este `Tab` tiene prioridad sobre el cambio de buffer.

Para agregar cursores con el mouse, usá `Option+Shift+clic izquierdo` en macOS o `Alt+Shift+clic izquierdo` en Linux/Windows, desde modo normal. El primer clic inicia Visual Multi en esa posición y los siguientes agregan cursores donde hagas clic. Después podés usar `w` para moverlos, `Tab` y `e` para seleccionar hasta el final de la palabra y `c` para reemplazar las selecciones. El terminal debe enviar los modificadores a Neovim. El plugin también se carga bajo demanda al usar este atajo.

`Ctrl+clic izquierdo` sobre un símbolo conserva la navegación nativa a su definición mediante tags/LSP, en modo normal. Para volver, usá `Space -`. Si el sistema intercepta el atajo de multicursor, podés usar `Space mj` / `Space mk` para agregar cursores abajo o arriba.

En cmux/Ghostty, habilitá el envío de `Shift+clic` a las aplicaciones con esta opción en `~/.config/ghostty/config`:

```ini
mouse-shift-capture = always
```

Después, en cmux elegí **cmux → Reload Configuration**. También podés ejecutar `cmux reload-config` desde una terminal dentro de cmux. Si usás Ghostty directamente en Linux, agregá la opción en ese equipo y aplicala con la acción **Reload Config** de Ghostty. Por defecto, Ghostty reserva `Shift+clic` para su propia selección de texto; con esta opción las aplicaciones que capturan el mouse, como Neovim, reciben la combinación. El atajo de multicursor se usa después de pulsar `Esc`, en modo normal.

Para seleccionar la palabra completa bajo cada cursor, usá `siw` (las tres teclas en secuencia). Después, `c` y el texto nuevo reemplazan todas las selecciones; `Esc` termina la inserción y otro `Esc` sale del multicursor. Usá `Tab` para extender selecciones en Visual Multi: `v` entra en el modo visual normal sobre el cursor activo.

Con varias coincidencias seleccionadas, pulsá `Space C` y después `c` para camelCase, `s` para snake_case, `t` para Title Case, `P` para PascalCase o `-` para kebab-case. Cada selección se convierte por separado.

## Git

Usá `Space G` desde un archivo del repositorio para abrir LazyGit. Desde ahí podés revisar cambios, preparar commits y gestionar ramas. Pulsá `q` para volver al editor.

La fila seleccionada usa un fondo gris azulado oscuro para mantener el contraste con los colores de archivos, ramas y worktrees. La selección en paneles sin foco usa un fondo más tenue. Estos colores se definen en `lazygit.yml` y se aplican al LazyGit abierto desde Neovim.

En el panel de archivos de LazyGit, `e` oculta la ventana de LazyGit y abre el archivo seleccionado como buffer en la ventana principal de Neovim. Desde el diff, también conserva la línea seleccionada. Volvé a LazyGit con `Space G`. `o` usa la aplicación asociada del sistema operativo.

Usá `:Git` para abrir Fugitive y `Space gd` para comparar el archivo actual con HEAD. Podés ejecutar `:Git pull` y `:Git push` desde el editor. Para navegar los bloques de cambios en el archivo, usá `[c` y `]c` con Gitsigns.

`Space gH` abre el historial del archivo actual con [Diffview.nvim](https://github.com/sindrets/diffview.nvim). Se muestra en una pestaña de revisión separada, con la lista de commits abajo y el antes y después del cambio lado a lado. El historial de un archivo sigue sus renombres. Diffview se carga únicamente al usar un atajo o comando suyo.

En la lista, usá `j` / `k` y `Enter` para elegir el cambio que querés ver; `Tab` / `Shift+Tab` recorren los diffs directamente. `L` muestra los detalles del commit y `g!` abre las opciones para filtrar, por ejemplo, por autor o mensaje. En ese panel de opciones, `q` vuelve al historial. `g?` muestra la ayuda del panel actual. Podés moverte entre la lista y los dos lados del diff con `Ctrl+w` seguido de `h`, `j`, `k`, `l` o `w`.

`q` o `Esc` en la lista principal o en cualquiera de los dos lados del diff cierran la vista y vuelven a tu edición. También podés ejecutar `:DiffviewClose`. Las revisiones históricas se muestran como buffers de solo lectura. `gf` abre el archivo de trabajo en la pestaña de edición anterior; la revisión queda disponible hasta que la cierres.

Para investigar solo una parte del archivo, seleccioná las líneas con `V` y los movimientos de cursor y pulsá `Space gH`: se muestra la evolución de ese rango. Desde la línea de comandos también están disponibles `:DiffviewFileHistory %` para el archivo actual, `:DiffviewFileHistory` para el repositorio y `:DiffviewOpen` para revisar los cambios locales.

`Space gf` formatea los bloques con cambios sin stage del archivo actual. Los cambios que solo están staged quedan fuera de esta comparación.

Para comparar el archivo con otra rama, pulsá `Space gD` y escribí, por ejemplo, `develop` u `origin/develop`. `Tab` completa los nombres disponibles y `Enter` abre la comparación. `Esc` cancela.

Para resolver conflictos en la vista diff del mergetool, ubicate en el archivo de trabajo (el panel central en la vista de tres columnas) y en el bloque que querés resolver. `Space gR` obtiene ese bloque de **REMOTE** y `Space gL` de **LOCAL/HEAD**. La última letra es mayúscula. Si el cursor está entre `<<<<<<<` y `>>>>>>>`, se obtiene el conflicto completo, incluidos sus marcadores; fuera de ellos se aplica `diffget` al bloque diff actual. También funcionan con las etapas 3 y 2 de una vista de conflictos de Fugitive. Usá `]c` y `[c` para recorrer los bloques y `Space w` para guardar después de revisarlos. Los atajos no guardan ni hacen stage.

En un merge de `develop` hacia tu rama, REMOTE contiene `develop` y LOCAL/HEAD tu rama. En un rebase los papeles pueden cambiar: revisá los nombres y el contenido de los paneles. Los atajos toman el lado del diff, sin fijar una rama. Cada lado debe estar visible como buffer diff en la misma pestaña.

En archivos de Git, la barra de estado muestra el autor y la fecha y hora del último cambio de la línea actual. `Sin commit` indica que la línea tiene cambios pendientes. Usá `Space gb` para mostrar u ocultar ese dato.

## Bases de datos dentro de Neovim

El cliente usa [Dadbod](https://github.com/tpope/vim-dadbod), [Dadbod UI](https://github.com/kristijanhusak/vim-dadbod-ui) y su complemento de autocompletado. Los tres se cargan al abrir el cliente con `Space D` o un comando `:DBUI…`. Iniciar Neovim o abrir un `.sql` normal no carga estos plugins. `:DB` carga solamente el núcleo si todavía no abriste la interfaz.

1. Pulsá `Space D` para abrir el panel de conexiones.
2. Pulsá `A` dentro del panel, o ejecutá `:DBUIAddConnection`, e ingresá la URL y un nombre para la conexión.
3. Usá `Enter` u `o` para conectar y expandir la base. Elegí **New query** para escribir una consulta.
4. Ejecutá con `Space de`. En modo normal ejecuta el contenido del buffer; en modo visual, solamente la selección. Los resultados aparecen en otra ventana.

| Atajo | Acción |
| --- | --- |
| `Space D` | Abrir o cerrar el panel de bases de datos; `D` mayúscula |
| `Space df` desde un SQL abierto | Elegir su conexión y mostrarlo en el panel, o revelar la conexión ya asignada |
| `Space de` en una consulta vinculada | Ejecutar el buffer o la selección visual |
| `Space dw` en una consulta temporal | Guardarla con un nombre para reutilizarla; incluí `.sql`, por ejemplo `usuarios-activos.sql` |
| `Space dp` en una consulta vinculada | Editar los parámetros de la consulta |
| `Ctrl+L` en modo insertar | Completar tablas y columnas de la conexión; `Tab` / `Shift+Tab` recorren y `Enter` acepta |

Los atajos de consulta y el completado de Dadbod se aplican solamente a buffers vinculados a una conexión. No necesitás duplicar esa conexión en la configuración de `sqls`. Guardar con `:w` no ejecuta consultas ni formatea; el formato sigue siendo manual con `Space f`.

Las conexiones agregadas y las consultas guardadas con `Space dw` quedan en `~/.local/share/db_ui/`. Las consultas nuevas son temporales hasta que las guardás con nombre o en una ruta propia.

Dadbod necesita el cliente de consola correspondiente en el `PATH`:

| Motor | URL de ejemplo | Cliente |
| --- | --- | --- |
| SQLite | `sqlite:/ruta/absoluta/demo.sqlite3` | `sqlite3` |
| PostgreSQL | `postgresql://usuario@localhost:5432/base` | `psql` |
| MySQL / MariaDB | `mysql://usuario@localhost:3306/base` | `mysql` |
| BigQuery | `bigquery:proyecto:dataset` | `bq`, con autenticación configurada |

Al agregar una conexión, usá la URI nativa, por ejemplo `mysql://usuario@localhost:3306/base`. Dadbod UI no normaliza el prefijo `jdbc:` y puede fallar con `DB: no adapter for jdbc`. Las opciones del driver Java también tienen que convertirse: `useSSL=false` equivale a `ssl-mode=DISABLED`, `useSSL=true` a `ssl-mode=PREFERRED` y `useUnicode=true` se puede expresar como `default-character-set=utf8mb4` en el cliente MySQL.

En esta máquina están disponibles `sqlite3`, `bq` y el cliente MySQL de Homebrew. Al cargar el módulo de bases de datos, la configuración busca `mysql-client/bin` en las ubicaciones habituales de Homebrew si `mysql` no está en el `PATH`. PostgreSQL requiere instalar `psql` si vas a usarlo. Se verificaron las consultas, resultados y el completado con una base SQLite temporal; no se probaron conexiones a servicios externos.

## Flujos por lenguaje

Los servidores arrancan solamente al abrir sus tipos de archivo. Los formateadores se ejecutan al pedir formato y Tree-sitter usa los parsers del buffer y sus lenguajes incrustados. Tener los demás lenguajes instalados ocupa disco, pero no inicia sus servidores ni ejecuta sus formateadores. Se reutilizan los plugins existentes.

- **Node.js, TypeScript y React.** Abrí el proyecto desde la raíz e instalá sus dependencias. Un mismo servidor atiende `.js`, `.jsx`, `.ts` y `.tsx`, con el `tsconfig.json` o `jsconfig.json` del proyecto para resolver el entorno y los imports. `Space x` ejecuta el archivo JavaScript actual con Node. Para iniciar un proyecto React, corré su script habitual en la terminal integrada, que se abre con `Ctrl+\`.
- **Angular.** Abrí la raíz del proyecto e instalá sus dependencias. `angularls` se activa en workspaces con `angular.json` o con `@angular/core` declarado en su `package.json`, también en proyectos Nx que lo declaran. Ofrece completado, diagnósticos y navegación entre componentes y templates HTML, incluidos los templates en línea. TypeScript se ocupa del código general y Angular del contexto del framework. Tree-sitter resalta los templates como `htmlangular`.
- **Angular Universal / SSR.** Usa la misma integración de Angular y TypeScript para los componentes y las entradas del servidor (`server.ts`, `main.server.ts` y equivalentes). Las versiones modernas con `@angular/ssr` y las anteriores con `@nguniversal/*` usan las dependencias del proyecto. Para iniciar SSR, ejecutá el script que defina su `package.json` desde la terminal integrada.
- **Vue 3.** Los archivos `.vue` activan `vue_ls` y `ts_ls` en modo híbrido: template y estilos en Vue, y JavaScript/TypeScript con `@vue/typescript-plugin`. Se usa el plugin del proyecto si está instalado o el que acompaña al servidor de Mason. Se reconocen proyectos que declaran `vue` o `@vue/compat`; instalá sus dependencias antes de abrirlos. El resaltado incluye `<script setup lang="ts">`, templates y SCSS.
- **Next.js.** Reutiliza TypeScript, React, HTML/CSS y ESLint. Cuando el proyecto declara `next`, el servidor TypeScript carga el plugin oficial de ese proyecto para aportar diagnósticos y ayudas de App Router, páginas y componentes de servidor/cliente. Se respetan `tsconfig.json` y `jsconfig.json`; conservá la configuración habitual del proyecto, incluido `{"name":"next"}` en `compilerOptions.plugins` cuando corresponda. Para ejecutar la aplicación, usá su script habitual, como `npm run dev`, en la terminal integrada.
- **ESLint.** Instalá ESLint como dependencia del proyecto y usá la configuración del repositorio. Cuando se conecte el servidor, `Space ef` aplica las correcciones automáticas disponibles.
- **HTML, CSS y JSON.** Abrí archivos de estos tipos para activar sus servidores. Usá completado, diagnósticos y el formateador del proyecto desde los mismos atajos.
- **Java.** Abrí un archivo del proyecto Maven o Gradle y dejá que JDTLS importe e indexe el proyecto la primera vez. Si se demora al iniciar, verificá que el JDK con el que arranca JDTLS sea 21 o posterior. En una clase de prueba de Maven, `Space jt` ejecuta esa clase desde el módulo que contiene su `pom.xml` con el comando `mvn`.
- **SQL.** Abrí un archivo `.sql` después de instalar `sqls` para usar el servidor del lenguaje. Para consultar una base y completar con su esquema real, abrí Dadbod con `Space D` o vinculá el archivo con `Space df`. Si preferís el completado de esquema de `sqls` en archivos sin vincular a Dadbod, configurá su conexión por separado en `~/.config/sqls/config.yml`. [Configuración de sqls](https://github.com/sqls-server/sqls#db-configuration)
- **Python.** Pyright ofrece completado, tipos, navegación y renombrado, con diagnósticos centrados en los archivos abiertos. Activá el entorno virtual antes de abrir Neovim o configurá el proyecto en `pyrightconfig.json` / `pyproject.toml`. Para cambiar el intérprete en la sesión, usá `:LspPyrightSetPythonPath /ruta/al/venv/bin/python`. Ruff se usa para el formato manual.
- **Go.** Necesitás el toolchain de Go en el `PATH`. `gopls` reconoce `go.mod` y `go.work`, y atiende código, módulos, workspaces y plantillas Go. Usá `Space io` para organizar imports o `Space f` para organizar y formatear con `goimports`. Tree-sitter también resalta `go.sum`.
- **Lua.** LuaLS ofrece completado, diagnósticos y navegación. En esta configuración de Neovim se agregan los tipos de su runtime sin indexar todos los plugins. Los demás proyectos pueden definir sus opciones en `.luarc.json` / `.luarc.jsonc`. El formato manual usa StyLua.
- **Markdown / MDX.** Marksman ofrece navegación y referencias de enlaces y encabezados. Para trabajar con varios documentos, abrí la raíz del repositorio o agregá `.marksman.toml` en la raíz de tus notas. El resaltado incluye Markdown inline y el formato manual usa Prettier.
- **JSON / JSONC.** Ya cuentan con `jsonls` para completado y validación, Tree-sitter para resaltado y Prettier para formato. Podés indicar un esquema mediante `$schema` en el documento.
- **Bash.** Bash LSP ofrece completado y navegación en scripts `.sh`, `.bash` y archivos con shebang Bash. ShellCheck aporta diagnósticos a través del servidor y shfmt se usa al pedir formato.

Usá `:Lazy profile` para revisar el costo de carga. Los plugins se declaran en `lua/plugins/`. Al sumar uno, elegí el comando, atajo, evento o tipo de archivo que activa la función.

Las integraciones web reutilizan los plugins existentes. Angular solo inicia en sus workspaces y Vue al abrir `.vue`; los plugins de TypeScript para Vue y Next solo se agregan a sus respectivos proyectos. La instalación actual de Angular Language Server usa `22.2.6`, una versión publicada en npm; para un proyecto Angular de otra versión, instalá una versión compatible del servidor con `:MasonInstall angular-language-server@VERSION` y revisá las versiones de TypeScript y `@angular/language-service` del proyecto.
