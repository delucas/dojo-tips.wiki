Un comentario Javadoc tiene más de un párrafo y el segundo (o alguno de los siguientes) no empieza con `<p>`. En este proyecto, cada párrafo nuevo de un Javadoc se separa con una línea en blanco y empieza con `<p>`.

## ¿Qué hice mal?
El texto de un Javadoc se interpreta como HTML, y en HTML una línea en blanco **no** crea un párrafo nuevo. Para que la documentación generada muestre dos párrafos separados, hay que marcar el comienzo del nuevo con `<p>`, pegado a la primera palabra.

```java
// Incorrecto: el segundo párrafo no tiene <p>
/**
 * Calcula el promedio de una lista de notas.
 *
 * Las notas nulas se ignoran antes de hacer el cálculo.
 */
```

```java
// Correcto
/**
 * Calcula el promedio de una lista de notas.
 *
 * <p>Las notas nulas se ignoran antes de hacer el cálculo.
 */
```

## ¿Por qué importa?
Sin el `<p>`, el Javadoc se ve bien en el código, pero en la documentación generada (y en la ayuda que te muestra el IDE) los dos párrafos aparecen pegados en uno solo. Lo que escribiste separado para que se lea mejor termina mezclado.

## Cómo corregirlo
1. Buscá el párrafo que marca el error.
2. Asegurate de que haya una línea en blanco (solo con `*`) antes de él.
3. Agregá `<p>` al principio, **pegado** a la primera palabra: `<p>Las notas...`.

No hace falta cerrar con `</p>`. Si el Javadoc tiene un solo párrafo, no lleva `<p>`.

## Más ejemplos
```java
// Incorrecto
/**
 * Busca un usuario por su identificador.
 *
 * Devuelve {@code null} si el usuario no existe.
 */
```

```java
// Correcto
/**
 * Busca un usuario por su identificador.
 *
 * <p>Devuelve {@code null} si el usuario no existe.
 */
```

Un párrafo sin la línea en blanco previa:

```java
// Incorrecto
/**
 * Crea un nuevo usuario con los datos recibidos.
 * <p>Si el nombre ya existe, lanza una excepción.
 */
```

```java
// Correcto
/**
 * Crea un nuevo usuario con los datos recibidos.
 *
 * <p>Si el nombre ya existe, lanza una excepción.
 */
```

## Para tener en cuenta
- Las etiquetas como `@param`, `@return` o `@throws` no llevan `<p>`. Para cuando su descripción ocupa varias líneas, ver [JavadocTagContinuationIndentation](checkstyle-JavadocTagContinuationIndentationCheck).
