La descripción de una etiqueta de Javadoc (`@param`, `@return`, `@throws`, ...) ocupa varias líneas, y la continuación no tiene sangría. En este proyecto, las líneas que continúan una etiqueta llevan 4 espacios de sangría extra: el espacio de siempre después del `*`, más 4.

## ¿Qué hice mal?
Cuando la descripción de una etiqueta no entra en una línea, sigue en la de abajo. Esa línea de continuación tiene que estar corrida 4 espacios hacia la derecha respecto del texto normal, para que se note que todavía pertenece a la etiqueta anterior.

```java
// Incorrecto: la segunda línea arranca pegada al *
/**
 * @param nombre nombre de la persona a saludar, tal como
 * lo escribió en el formulario de registro
 */
```

```java
// Correcto: la continuación lleva 4 espacios de sangría
/**
 * @param nombre nombre de la persona a saludar, tal como
 *     lo escribió en el formulario de registro
 */
```

## ¿Por qué importa?
Cuando un método tiene varios parámetros con descripciones largas, la sangría es lo que te permite ver dónde termina la descripción de uno y empieza la del siguiente. Sin sangría, todas las líneas se ven iguales y hay que leer palabra por palabra para encontrar el siguiente `@param`.

Es el mismo recurso que usamos en el código: lo que pertenece a algo va más adentro.

## Cómo corregirlo
1. Buscá la línea que marca el error: es la continuación de una etiqueta.
2. Agregá 4 espacios más entre el `*` y el texto (en total quedan 5): ` *     lo escribió...`.
3. Hacé lo mismo con las demás líneas de continuación de esa etiqueta.

## Más ejemplos
Con `@return`:

```java
// Incorrecto
/**
 * @return una lista con los alumnos encontrados, ordenada
 * por apellido
 */
```

```java
// Correcto
/**
 * @return una lista con los alumnos encontrados, ordenada
 *     por apellido
 */
```

Con `@throws`:

```java
// Incorrecto
/**
 * @throws IllegalArgumentException si el monto es negativo o
 * supera el saldo disponible
 */
```

```java
// Correcto
/**
 * @throws IllegalArgumentException si el monto es negativo o
 *     supera el saldo disponible
 */
```

## Para tener en cuenta
- La sangría se aplica solo a las líneas de **continuación**. La línea de la etiqueta (`* @param ...`) va sin sangría extra.
- Si podés, escribí descripciones cortas que entren en una línea: muchas veces no hace falta continuar.
- Los párrafos del texto descriptivo (antes de las etiquetas) siguen otra regla: [JavadocParagraph](checkstyle-JavadocParagraphCheck).
