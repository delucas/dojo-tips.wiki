Escribiste un comentario Javadoc (`/** ... */`) en un lugar donde no documenta nada. Un Javadoc solo tiene sentido justo antes de la declaración de una clase, un método, un constructor o un atributo.

## ¿Qué hice mal?
El Javadoc no es un comentario cualquiera: la herramienta que genera la documentación (también llamada Javadoc) lo "engancha" con la declaración que tiene inmediatamente después, y así arma la documentación de esa clase o método. Si después del Javadoc no viene una declaración (por ejemplo, porque está adentro de un método o antes de un `import`), no se engancha con nada y se pierde.

```java
// Incorrecto: Javadoc adentro de un método, sobre una variable local
public void procesar() {
    /**
     * Cantidad de elementos procesados.
     */
    int cantidad = 0;
    // ...
}
```

```java
// Correcto: para explicar código dentro de un método se usa un comentario común
public void procesar() {
    // Cantidad de elementos procesados.
    int cantidad = 0;
    // ...
}
```

## ¿Por qué importa?
Un Javadoc mal ubicado no aparece en ningún lado: ni en la documentación generada ni cuando pasás el mouse por encima en el IDE. Escribiste documentación que nadie va a ver.

Además, confunde a quien lee: `/**` le dice "esto documenta lo que viene abajo", y si lo que viene abajo no es una clase, método o atributo, el mensaje no tiene sentido.

## Cómo corregirlo
Mirá qué hay justo después del Javadoc que marca el error:
- Si es código dentro de un método, cambiá `/**` por `//` (o `/*`): es un comentario común.
- Si está antes de un `import` o de `package`, movelo para que quede justo antes de `public class ...`.
- Si quedó entre una anotación (como `@Override`) y el método, subilo para que quede antes de la anotación.
- Si hay dos Javadoc seguidos, unilos en uno solo.

## Más ejemplos
Javadoc antes de los `import`:

```java
// Incorrecto
/**
 * Representa un producto del catálogo.
 */
import java.util.List;

public class Producto {
    // ...
}
```

```java
// Correcto
import java.util.List;

/**
 * Representa un producto del catálogo.
 */
public class Producto {
    // ...
}
```

Javadoc entre la anotación y el método:

```java
// Incorrecto
@Override
/**
 * Devuelve una descripción legible del producto.
 */
public String toString() {
    return nombre + " ($" + precio + ")";
}
```

```java
// Correcto
/**
 * Devuelve una descripción legible del producto.
 */
@Override
public String toString() {
    return nombre + " ($" + precio + ")";
}
```

Dos Javadoc seguidos (el primero no documenta nada):

```java
// Incorrecto
/**
 * Precio del producto.
 */
/**
 * En pesos, con IVA incluido.
 */
private double precio;
```

```java
// Correcto
/**
 * Precio del producto, en pesos y con IVA incluido.
 */
private double precio;
```

## Para tener en cuenta
- Aunque no siempre lo marque como error, conviene que el Javadoc quede pegado a lo que documenta, sin líneas en blanco en el medio: así se ve claramente a qué corresponde.
- Si lo que falta es el Javadoc, ver [MissingJavadocType](checkstyle-MissingJavadocTypeCheck) y [MissingJavadocMethod](checkstyle-MissingJavadocMethodCheck).
