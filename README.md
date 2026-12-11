# Comisiones por Vendedor (versión compartida)

Versión **pública** de la app de comisiones por vendedor, publicada con
GitHub Pages para que otra persona la mire y la use desde cualquier lugar.

- Arranca mostrando los datos del local (la PC madre).
- También se puede **cargar un informe propio** (Excel) y usar la app igual
  que en el local: comisiones, objetivos, tildes de plan canje, etc.
- **Siempre gana el dato más reciente:** si cargás un Excel más nuevo que el
  del local, ves tus números; si el local publica datos más nuevos, se
  actualizan solos al recargar la página.

Los datos (ventas por vendedor, objetivos, histórico y requisitos) vienen en
`datos.json` y `datos.js`, y se actualizan solos al recargar la página.

## Cómo actualizar los datos

En la PC madre (la del local), con el Panel corriendo:

1. Cargá el informe de ventas nuevo en la app de Comisiones del local
   (así el Panel guarda los datos frescos).
2. Doble clic en `Publicar actualizacion.bat`.

Ese archivo toma los datos del Panel, regenera `datos.json` y `datos.js`,
y los sube a GitHub. La otra persona recarga la página y ve los datos nuevos.

## Archivos

- `index.html` — la app.
- `datos.json` / `datos.js` — los datos del local.
- `xlsx.full.min.js` — librería para leer Excel.
- `actualizar-datos.ps1` — genera `datos.json` y `datos.js` desde el Panel.
- `Publicar actualizacion.bat` — atajo: actualiza y sube a GitHub.
- `robots.txt` — pide a los buscadores que no la indexen.
