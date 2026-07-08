Si te apareció este error, significa que un comentario Javadoc no tiene los párrafos correctamente formateados.

Cuando un comentario tiene más de un párrafo, Checkstyle exige que cada nuevo párrafo comience con la etiqueta HTML `<p>`. Esto ayuda a que la documentación se vea correctamente al generar el Javadoc y mantiene un formato consistente en todo el proyecto.

## 🔍 ¿Qué es un párrafo en Javadoc?
Un párrafo es un bloque de texto separado de otro por una línea en blanco. Por ejemplo, este comentario tiene dos párrafos:

```java
/**
 * Calcula el promedio de una lista de valores.
 *
 * Este método ignora los valores nulos antes de realizar el cálculo.
 */
```

Sin embargo, para Javadoc ese segundo párrafo debería comenzar con `<p>`.

## 💥 ¿Qué hice mal?
El error aparece cuando dejás una línea en blanco para comenzar un nuevo párrafo, pero no agregás la etiqueta `<p>`. Este ejemplo da error:

```java
/**
 * Calcula el promedio de una lista de valores.
 *
 * Este método ignora los valores nulos antes de realizar el cálculo. // ❌
 */
```

La forma correcta es:

```java
/**
 * Calcula el promedio de una lista de valores.
 *
 * <p>Este método ignora los valores nulos antes de realizar el cálculo.
 */
```

También ocurre con descripciones más largas:

```java
/**
 * Busca un usuario por su identificador.
 *
 * Devuelve {@code null} si el usuario no existe. // ❌
 */
```

Correcto:

```java
/**
 * Busca un usuario por su identificador.
 *
 * <p>Devuelve {@code null} si el usuario no existe.
 */
```

## 🧠 ¿Por qué existe esta regla?
Aunque muchos editores muestran los comentarios correctamente, el generador de Javadoc interpreta el contenido como HTML. Usar `<p>` permite indicar explícitamente dónde comienza un nuevo párrafo, haciendo que la documentación generada sea más consistente y evitando diferencias entre herramientas.

## ✅ ¿Cómo evito este error?
Cada vez que quieras comenzar un nuevo párrafo dentro de un comentario Javadoc:
- dejá una línea en blanco
- hacé que la primera línea del nuevo párrafo empiece con `<p>`
- no hace falta cerrar la etiqueta con `</p>`.
- si el comentario tiene un solo párrafo, no necesitás usar `<p>`.

## 👍 Buenos ejemplos

```java
/**
 * Crea un nuevo usuario con los datos recibidos.
 */

/**
 * Crea un nuevo usuario con los datos recibidos.
 *
 * <p>Si el nombre ya existe, el método lanza una excepción.
 */

/**
 * Obtiene la configuración actual.
 *
 * <p>Si el archivo de configuración no existe, se utilizan los valores
 * predeterminados.
 */
```

## 👎 Malos ejemplos

```java
/**
 * Crea un nuevo usuario con los datos recibidos.
 *
 * Si el nombre ya existe, el método lanza una excepción. // ❌
 */

/**
 * Obtiene la configuración actual.
 *
 * Se utilizan valores predeterminados cuando no existe un archivo
 * de configuración. // ❌
 */
```

> **Nota:** Esta regla solo controla los párrafos del texto descriptivo del Javadoc. Las etiquetas como `@param`, `@return` o `@throws` no necesitan comenzar con `<p>`.