Una o más líneas de tu código no tienen la sangría (indentación) que corresponde. En este proyecto, cada nivel de anidamiento se indenta con 4 espacios, y nunca con tabulaciones.

## ¿Qué hice mal?
La indentación es el espacio que dejamos al principio de una línea para mostrar que está *dentro* de otra cosa: el cuerpo de un método está dentro de la clase, el cuerpo de un `if` está dentro del método, y así. Cada vez que entrás un nivel, la sangría crece 4 espacios; cuando cerrás el bloque con `}`, vuelve al nivel anterior.

```java
// Incorrecto: el método, el if y el println no respetan sus niveles
public class Persona {
    private String nombre;
  public void saludar() {
      if (nombre != null) {
      System.out.println("Hola " + nombre);
        }
  }
}
```

```java
// Correcto: cada nivel, 4 espacios más que el anterior
public class Persona {
    private String nombre;

    public void saludar() {
        if (nombre != null) {
            System.out.println("Hola " + nombre);
        }
    }
}
```

## ¿Por qué importa?
A Java no le importa la sangría: el programa funciona igual. Pero a las personas sí. La indentación es lo que te permite ver, sin contar llaves, qué instrucciones están dentro de un `if`, dónde termina un ciclo o a qué método pertenece una línea.

Cuando la sangría está mal, el código *miente*: te muestra una estructura que no es la real. Y ese es el origen de muchos errores difíciles de encontrar, como creer que una instrucción está dentro de un `if` cuando en realidad está afuera.

## Cómo corregirlo
La forma más rápida es dejar que el IDE lo haga: en Eclipse, seleccioná todo (*Ctrl+A*) y presioná *Ctrl+I* (corrige la sangría) o *Ctrl+Shift+F* (formatea todo el archivo).

Si lo hacés a mano:
1. Empezá desde la línea de la clase (sin sangría).
2. Cada vez que abrís una `{`, las líneas siguientes van 4 espacios más adentro.
3. La `}` que cierra vuelve al nivel de la línea que abrió el bloque.

## Más ejemplos
Las tabulaciones son un error invisible: en tu editor se ven bien, pero Checkstyle cuenta cada tab como 8 columnas, así que una línea con un tab queda "más adentro" de lo que parece. Esto pasa aunque uses solo tabs, no hace falta mezclarlos con espacios.

```java
// Incorrecto: la primera línea del cuerpo usa un tab (→), la segunda espacios
public void saludar() {
→   System.out.println("Hola");
    System.out.println("Chau");
}
```

```java
// Correcto: todo con espacios
public void saludar() {
    System.out.println("Hola");
    System.out.println("Chau");
}
```

Sangría de menos dentro de un ciclo:

```java
// Incorrecto: el cuerpo del for tiene 2 espacios en vez de 4
for (int i = 0; i < 10; i++) {
  System.out.println(i);
}
```

```java
// Correcto
for (int i = 0; i < 10; i++) {
    System.out.println(i);
}
```

## Para tener en cuenta
- Configurá tu editor para que la tecla Tab inserte espacios (el formateador de Eclipse, por defecto, indenta con tabs). En Eclipse: *Window > Preferences > Java > Code Style > Formatter > Edit... > Indentation*, y elegí *Spaces only* con tamaño 4.
- Cuando una instrucción no entra en una línea y la cortás, la continuación lleva más sangría que la línea original (en esta wiki usamos 8 espacios). Ver [OperatorWrap](checkstyle-OperatorWrapCheck).
- Los comentarios también se indentan: ver [CommentsIndentation](checkstyle-CommentsIndentationCheck).
