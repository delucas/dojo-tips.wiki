Pusiste la llave de apertura `{` en una línea aparte. En este proyecto, la llave que abre un bloque va al final de la misma línea que la declaración (de la clase, del método, del `if`, del `for`, etc.).

## ¿Qué hice mal?
Un bloque es todo lo que va entre `{` y `}`: el cuerpo de una clase, de un método o de un `if`. La llave que lo abre tiene que quedar pegada a lo que lo declara, al final de esa línea ("EOL" viene de *end of line*), y no sola en la línea de abajo.

```java
// Incorrecto: la llave quedó sola en la línea siguiente
public class Persona
{
    private String nombre;
}
```

```java
// Correcto: la llave va al final de la línea de la declaración
public class Persona {
    private String nombre;
}
```

## ¿Por qué importa?
Las dos formas compilan igual: esto es una cuestión de estilo, no de funcionamiento. Pero en Java la convención es casi universal: la enorme mayoría del código que vas a leer (el de la biblioteca estándar, el de los ejemplos, el de tus compañeros) pone la llave al final de la línea. Si escribís igual que el resto, tu código se lee sin fricción.

Poner la llave abajo es lo habitual en otros lenguajes, como C#. Si venís de ahí, o copiaste código de otra fuente, es muy probable que este sea el origen del error.

## Cómo corregirlo
1. Buscá la línea que tiene la `{` sola.
2. Subila al final de la línea anterior, dejando un espacio antes: `public void saludar() {`.
3. Revisá el resto del archivo: si el error aparece una vez, suele aparecer en todos los bloques.

El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) lo hace solo para todo el archivo.

## Más ejemplos
En un método y un `if`:

```java
// Incorrecto
public int sumar(int a, int b)
{
    if (a > 0 && b > 0)
    {
        return a + b;
    }
    return 0;
}
```

```java
// Correcto
public int sumar(int a, int b) {
    if (a > 0 && b > 0) {
        return a + b;
    }
    return 0;
}
```

En un `if` con `else`, cada llave de apertura va al final de su línea:

```java
// Incorrecto
if (saldo >= monto)
{
    extraer(monto);
} else
{
    rechazar();
}
```

```java
// Correcto
if (saldo >= monto) {
    extraer(monto);
} else {
    rechazar();
}
```

## Para tener en cuenta
- La llave de cierre `}` tiene sus propias reglas: ver [RightCurlyAlone](checkstyle-RightCurlyAlone) y [RightCurlySame](checkstyle-RightCurlySame).
