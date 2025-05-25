Si te apareció este error, significa que un comentario en tu código no está bien indentado: no respeta el mismo nivel de indentación que el bloque de código al que pertenece.

Aunque los comentarios no afectan el funcionamiento del programa, ubicarlos correctamente mejora muchísimo la legibilidad, y hace que no "rompan" el flujo visual del código. Un comentario mal alineado puede generar confusión, parecer que pertenece a otro bloque o simplemente hacer que el código se vea desprolijo.

## 🔍 ¿Qué es un comentario mal indentado?
Es un comentario que no está alineado con el código que lo acompaña. Debería tener el mismo nivel de sangría (espacios) que la línea de código a la que se refiere.

Por ejemplo, si una línea de código está indentada con 4 espacios, su comentario también debería estarlo:

✔️ Comentario bien indentado:
```java
public void saludar() {
    // Muestra un saludo en consola
    System.out.println("Hola");
}
```

❌ Comentario mal indentado:
```java
public void saludar() {
// Muestra un saludo en consola (muy pegado a la izquierda)
    System.out.println("Hola");
}
```

❌ También está mal si está más adentro que el código:
```java
public void saludar() {
        // Muestra un saludo en consola (muy adentro)
    System.out.println("Hola");
}
```

## 💥 ¿Qué hice mal?
Este error suele aparecer cuando:
- Ponés un comentario sin la sangría adecuada.
- Copiás código de otra parte con indentación distinta.
- Comentás varias líneas sin alinear todas correctamente.
- Comentás dentro de un bloque, pero dejás el comentario desfasado respecto del código.

## ✅ ¿Cómo evito este error?
- Asegurate de alinear los comentarios con el bloque de código al que pertenecen.
- Usá el formateador del IDE, que normalmente también reubica comentarios.
- Revisá que los comentarios dentro de métodos estén alineados con el resto del contenido del método.
- En comentarios multilínea (/* ... */), alineá todos los renglones:

✔️ Correcto:
```java
    /*
     * Este método calcula la suma
     * de dos números enteros.
     */
    public int sumar(int a, int b) {
        return a + b;
    }
```

❌ Incorrecto:
```java
/*
 * Este método calcula la suma
 * de dos números enteros.
*/
    public int sumar(int a, int b) {
        return a + b;
    }
```

## 👍 Buenos ejemplos:
```java
public class Calculadora {

    // Método que suma dos enteros
    public int sumar(int a, int b) {
        return a + b;
    }
}
```

## 👎 Malos ejemplos:
```java
public class Calculadora {

// Método que suma dos enteros (❌ mal indentado)
    public int sumar(int a, int b) {
        return a + b;
    }
}
```

💡 Tip final: aunque parezca un detalle menor, un comentario mal indentado puede hacer que el código se vea desordenado o incluso que se interprete mal. Y Checkstyle ayuda a que eso no pase.