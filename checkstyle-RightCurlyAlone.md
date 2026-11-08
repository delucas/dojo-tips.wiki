Una llave de cierre `}` comparte la línea con otra cosa (casi siempre, con otra llave de cierre). En este proyecto, la llave que cierra una clase, un método o un ciclo tiene que estar sola en su línea.

## ¿Qué hice mal?
Cuando un bloque está dentro de otro (un método dentro de una clase, un `if` dentro de un `for`), al final hay que cerrar los dos. Es tentador juntar las llaves en una sola línea, `}}`, pero cada `}` tiene que ir en su propia línea, alineada con el comienzo del bloque que cierra.

```java
// Incorrecto: las llaves del método y de la clase están juntas
public class Persona {

    public void saludar() {
        System.out.println("Hola");
    }}
```

```java
// Correcto: cada llave en su línea
public class Persona {

    public void saludar() {
        System.out.println("Hola");
    }
}
```

## ¿Por qué importa?
La llave de cierre, alineada con la línea que abrió el bloque, te muestra de un vistazo dónde termina cada cosa. Con `}}` esa información se pierde: tenés que contar llaves para saber qué se cerró, y si falta o sobra una es mucho más difícil encontrarla.

También ayuda cuando el código cambia: si mañana tenés que agregar un método a la clase, sabés exactamente en qué línea hacerlo.

## Cómo corregirlo
1. Buscá la línea con dos (o más) llaves juntas.
2. Separalas, una por línea.
3. Indentá cada `}` al mismo nivel que la línea donde empieza su bloque.

El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) lo corrige solo.

## Más ejemplos
Bloques anidados dentro de un método:

```java
// Incorrecto
for (int i = 0; i < 10; i++) {
    if (i % 2 == 0) {
        System.out.println(i);
    }}
```

```java
// Correcto
for (int i = 0; i < 10; i++) {
    if (i % 2 == 0) {
        System.out.println(i);
    }
}
```

Una instrucción en la misma línea que la llave de cierre:

```java
// Incorrecto
while (quedanDatos()) {
    procesar(); }
```

```java
// Correcto
while (quedanDatos()) {
    procesar();
}
```

## Para tener en cuenta
- Esta regla se aplica a clases, métodos, constructores, `for`, `while` y `switch`. Las llaves que cierran un `if`, un `try` o un `do` siguen otra regla, porque pueden compartir la línea con el `else`, el `catch` o el `while` que viene después: ver [RightCurlySame](checkstyle-RightCurlySame).
- Para la llave de apertura, ver [LeftCurlyEol](checkstyle-LeftCurlyEol).
