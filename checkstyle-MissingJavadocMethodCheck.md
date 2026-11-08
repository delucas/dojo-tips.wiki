A un método (o constructor) le falta el comentario Javadoc que explica qué hace. En este proyecto, los métodos públicos tienen que estar documentados.

## ¿Qué hice mal?
Un comentario Javadoc es un comentario especial que empieza con `/**` y va justo antes del método. Explica qué hace el método y, con etiquetas que empiezan con `@`, describe qué recibe y qué devuelve:
- `@param` explica cada parámetro.
- `@return` explica qué devuelve (si no es `void`).
- `@throws` explica qué excepciones puede lanzar y cuándo.

```java
// Incorrecto: el método no tiene Javadoc
public double calcularArea(double base, double altura) {
    return base * altura;
}
```

```java
// Correcto
/**
 * Calcula el área de un rectángulo.
 *
 * @param base el ancho del rectángulo; debe ser mayor que cero
 * @param altura el alto del rectángulo; debe ser mayor que cero
 * @return el área, en las mismas unidades que los lados, al cuadrado
 */
public double calcularArea(double base, double altura) {
    return base * altura;
}
```

## ¿Por qué importa?
Un método público es algo que otras partes del programa (y otras personas) van a usar sin leer su código. El Javadoc es lo que les dice cómo usarlo: qué tienen que pasarle, qué les va a devolver y qué puede salir mal. El IDE lo muestra cuando pasás el mouse sobre una llamada al método, así que escribirlo le ahorra trabajo a quien lo use.

También te sirve a vos: si no podés explicar en una oración qué hace un método, probablemente está haciendo demasiadas cosas.

## Cómo corregirlo
1. Ubicate en la línea anterior a la declaración del método.
2. Escribí `/**` y presioná Enter: Eclipse arma la estructura con un `@param` por cada parámetro y un `@return` si hace falta.
3. Escribí una primera oración que diga qué hace el método, empezando con un verbo ("Calcula...", "Devuelve...", "Registra...").
4. Completá la descripción de cada etiqueta.

## Más ejemplos
Un constructor:

```java
// Incorrecto
public Persona(String nombre) {
    this.nombre = nombre;
}
```

```java
// Correcto
/**
 * Crea una persona con el nombre indicado.
 *
 * @param nombre el nombre de la persona
 */
public Persona(String nombre) {
    this.nombre = nombre;
}
```

Un método que puede lanzar una excepción:

```java
// Incorrecto
public Alumno buscarAlumno(int legajo) {
    // ...
}
```

```java
// Correcto
/**
 * Busca un alumno por su número de legajo.
 *
 * @param legajo el número de legajo del alumno
 * @return el alumno con ese legajo
 * @throws IllegalArgumentException si no hay ningún alumno con ese legajo
 */
public Alumno buscarAlumno(int legajo) {
    // ...
}
```

## Para tener en cuenta
- Evitá el Javadoc que repite el código: `/** Calcula el área. @param base la base */` no agrega nada. Contá lo que no es obvio: unidades, casos especiales, qué pasa si algo sale mal.
- Los métodos con `@Override` no necesitan Javadoc: heredan la documentación del método que sobrescriben. Según la configuración, otros métodos (privados o muy cortos) también pueden estar exceptuados; si te aparece este error, es porque la configuración sí lo exige para ese método.
- La documentación de la clase tiene su propia regla: [MissingJavadocType](checkstyle-MissingJavadocTypeCheck).
