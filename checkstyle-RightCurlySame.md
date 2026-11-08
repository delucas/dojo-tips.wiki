Una llave de cierre `}` de un `if`, `try` o `do` no está donde corresponde. En este proyecto, si al bloque le sigue un `else`, `catch`, `finally` o `while`, la `}` va en la misma línea que esa palabra: `} else {`. Si no le sigue nada, la `}` va sola en su línea.

## ¿Qué hice mal?
Hay instrucciones que tienen varias partes encadenadas: `if` / `else if` / `else`, `try` / `catch` / `finally` y `do` / `while`. La llave que cierra una parte y la palabra que empieza la siguiente tienen que ir juntas, en la misma línea. Es lo que se llama estilo "same" (*misma línea*).

```java
// Incorrecto: el else quedó en la línea de abajo de la llave
if (edad >= 18) {
    habilitar();
}
else {
    rechazar();
}
```

```java
// Correcto: la llave y el else en la misma línea
if (edad >= 18) {
    habilitar();
} else {
    rechazar();
}
```

## ¿Por qué importa?
Con `} else {` en una sola línea, se ve claramente que el `else` es la continuación del `if` y no una instrucción nueva. El `if` y el `else` quedan visualmente unidos, como una sola estructura, que es lo que son.

Además, es la forma en que está escrito casi todo el código Java que vas a leer. Escribir igual que el resto hace que tu código sea más fácil de leer para los demás (y para vos, cuando leas el de otros).

## Cómo corregirlo
1. Buscá el `else`, `catch`, `finally` o `while` que quedó al principio de una línea.
2. Subilo a la línea anterior, después de la `}`, separado por un espacio: `} else {`, `} catch (Exception e) {`.
3. Si el error marca una `}` que no tiene nada después, asegurate de que esté sola en su línea, sin instrucciones antes.

El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) lo corrige solo.

## Más ejemplos
Un `try` con `catch` y `finally`:

```java
// Incorrecto
try {
    abrirArchivo();
}
catch (IOException e) {
    informarError(e);
}
finally {
    cerrarArchivo();
}
```

```java
// Correcto
try {
    abrirArchivo();
} catch (IOException e) {
    informarError(e);
} finally {
    cerrarArchivo();
}
```

Un `do` / `while`:

```java
// Incorrecto
do {
    intentos++;
}
while (!conectado);
```

```java
// Correcto
do {
    intentos++;
} while (!conectado);
```

Una llave de cierre pegada a la última instrucción:

```java
// Incorrecto
if (condicion) {
    hacerAlgo(); }
```

```java
// Correcto
if (condicion) {
    hacerAlgo();
}
```

## Para tener en cuenta
- Las llaves que cierran clases, métodos y ciclos `for`/`while` siguen otra regla: tienen que ir siempre solas en su línea. Ver [RightCurlyAlone](checkstyle-RightCurlyAlone).
- Para la llave de apertura, ver [LeftCurlyEol](checkstyle-LeftCurlyEol).
