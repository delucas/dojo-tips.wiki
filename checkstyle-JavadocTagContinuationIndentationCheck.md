Si te apareció este error, significa que una línea que continúa la descripción de una etiqueta de Javadoc (como `@param`, `@return` o `@throws`) no está correctamente indentada.

El objetivo de esta regla es que los comentarios Javadoc tengan un formato uniforme y sean fáciles de leer. Cuando una descripción ocupa varias líneas, las líneas siguientes deben comenzar alineadas con el texto de la descripción, no pegadas al margen.

## 🔍 ¿Qué es una continuación de una etiqueta Javadoc?
Es cuando la explicación de una etiqueta no entra en una sola línea y continúa en la siguiente. Por ejemplo:

```java
/**
 * @param nombre Nombre de la persona que será saludada y que
 * continúa la descripción sin la indentación correcta. // ❌
 */
```

## 💥 ¿Qué hice mal?
Después de una etiqueta como `@param`, `@return` o `@throws`, las líneas que continúan la descripción deben estar indentadas para indicar claramente que siguen perteneciendo a esa misma etiqueta.

Este ejemplo da error:

```java
/**
 * @param nombre Nombre de la persona que será saludada y que
 * continúa la descripción. // ❌
 */
```

En cambio, esta versión está bien:

```java
/**
 * @param nombre Nombre de la persona que será saludada y que
 *     continúa la descripción.
 */
```

Otro ejemplo con `@return`:

```java
/**
 * @return Una lista con todos los elementos encontrados según
 * la búsqueda realizada. // ❌
 */
```

Correcto:

```java
/**
 * @return Una lista con todos los elementos encontrados según
 *     la búsqueda realizada.
 */
```

## 🧠 ¿Por qué existe esta regla?
La indentación permite distinguir fácilmente dónde empieza una etiqueta y dónde termina su descripción, especialmente cuando las explicaciones ocupan varias líneas.

Sin una indentación consistente, los comentarios son más difíciles de leer y mantener.

## ✅ ¿Cómo evito este error?
La solución es sencilla: si la descripción de una etiqueta ocupa más de una línea, asegurate de que todas las líneas de continuación estén indentadas.

Esto aplica a etiquetas como:
- `@param`
- `@return`
- `@throws`
- `@exception`
- `@deprecated`
- y cualquier otra etiqueta de Javadoc que tenga una descripción.

Si usás Eclipse, normalmente el formateador de código puede corregir automáticamente la indentación del Javadoc

## 👍 Buenos ejemplos

```java
/**
 * @param usuario Usuario que realizará la operación y cuya
 *     información será validada antes de continuar.
 */
/**
 * @return El resultado del cálculo realizado. Si ocurre un error,
 *     se devuelve un valor por defecto.
 */
/**
 * @throws IllegalArgumentException Si el parámetro recibido es
 *     inválido o se encuentra fuera del rango permitido.
 */
```

## 👎 Malos ejemplos
```java
/**
 * @param usuario Usuario que realizará la operación y cuya
 * información será validada antes de continuar. // ❌
 */
/**
 * @return El resultado del cálculo realizado. Si ocurre un error,
 * se devuelve un valor por defecto. // ❌
 */
/**
 * @throws IllegalArgumentException Si el parámetro recibido es
 * inválido o se encuentra fuera del rango permitido. // ❌
 */
```