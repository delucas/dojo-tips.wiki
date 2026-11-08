Un comentario tiene una sangría distinta a la del código que lo rodea. En este proyecto, un comentario en su propia línea va alineado con el código que describe.

## ¿Qué hice mal?
Un comentario en su propia línea (con `//` o `/* ... */`) habla del código que tiene debajo. Por eso tiene que tener la misma sangría que ese código: ni más a la izquierda ni más a la derecha.

```java
// Incorrecto: el comentario quedó pegado al margen
public void saludar() {
// Muestra un saludo en consola
    System.out.println("Hola");
}
```

```java
// Correcto: el comentario está al mismo nivel que la línea que describe
public void saludar() {
    // Muestra un saludo en consola
    System.out.println("Hola");
}
```

## ¿Por qué importa?
La sangría indica a qué bloque pertenece cada cosa, y eso incluye a los comentarios. Un comentario pegado al margen parece hablar de la clase entera; uno que está más adentro que el código parece pertenecer a un bloque que no existe. En los dos casos, quien lee tiene que detenerse a pensar a qué se refiere.

Además, un comentario desalineado rompe la "forma" del código, que es lo primero que mirás para entender su estructura.

## Cómo corregirlo
1. Mirá la línea de código que está justo debajo del comentario.
2. Dale al comentario exactamente la misma sangría.
3. Si es un comentario de varias líneas (`/* ... */`), alineá todas sus líneas con el mismo criterio.

El IDE lo hace solo: en Eclipse, seleccioná el código y presioná *Ctrl+I*.

## Más ejemplos
Un comentario más adentro que el código:

```java
// Incorrecto
public void saludar() {
            // Muestra un saludo en consola
    System.out.println("Hola");
}
```

```java
// Correcto
public void saludar() {
    // Muestra un saludo en consola
    System.out.println("Hola");
}
```

Un comentario de varias líneas antes de un método:

```java
// Incorrecto
public class Calculadora {

/*
 * Suma dos números enteros.
 */
    public int sumar(int primero, int segundo) {
        return primero + segundo;
    }
}
```

```java
// Correcto
public class Calculadora {

    /*
     * Suma dos números enteros.
     */
    public int sumar(int primero, int segundo) {
        return primero + segundo;
    }
}
```

## Para tener en cuenta
- Los comentarios al final de una línea de código (`int total = 0; // acumulador`) no tienen este problema: van donde termina la instrucción.
- Para documentar un método o una clase, en lugar de `/* */` conviene usar Javadoc (`/** */`). Ver [MissingJavadocMethod](checkstyle-MissingJavadocMethodCheck).
- La sangría del código en general se explica en [Indentation](checkstyle-IndentationCheck).
