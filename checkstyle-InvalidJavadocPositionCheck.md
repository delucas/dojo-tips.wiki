Si te apareció este error, significa que el comentario Javadoc está ubicado en un lugar incorrecto dentro del código.

El Javadoc es una herramienta muy útil para documentar clases, métodos o atributos, pero para que funcione bien y sea reconocido por las herramientas automáticas, debe estar justo antes de lo que documenta, sin líneas vacías ni código intermedio.

## 🔍 ¿Qué es un Javadoc mal ubicado?
Es cuando el comentario de Javadoc:
- No está pegado a la declaración de la clase, método o atributo que describe.
- Está separado por líneas vacías o comentarios normales.
- Está en un lugar que no corresponde, por ejemplo, antes de una importación o en medio de código que no documenta.

✔️ Correcto:

```java
/**
 * Esta clase representa un usuario.
 */
public class Usuario {
    /**
     * Obtiene el nombre del usuario.
     */
    public String getNombre() {
        return nombre;
    }
}
```
❌ Incorrecto (Javadoc separado por línea vacía):

```java
/** 
 * Esta clase representa un usuario.
 */

// línea vacía aquí

public class Usuario {
}
```
❌ Incorrecto (Javadoc en lugar equivocado):

```java
import java.util.List;

/**
 * Esta clase representa un usuario.
 */
public class Usuario {
}
```

## 💥 ¿Qué hice mal?
Este error aparece cuando:
- Ponés el Javadoc en un lugar donde no corresponde (antes de imports, variables locales, o en medio de código).
- Dejás líneas vacías o comentarios entre el Javadoc y el elemento documentado.
- Documentás algo que no puede tener Javadoc (como variables locales o dentro de métodos).

## ✅ ¿Cómo evito este error?
- Asegurate que el Javadoc esté justo antes de la declaración que documenta, sin líneas vacías ni otros comentarios en medio.
- Usá Javadoc sólo para clases, métodos, atributos públicos o protegidos (según las reglas del proyecto).
- No pongas Javadoc para variables locales o dentro de bloques de código (métodos).

## 👍 Buenos ejemplos:
```java
/**
 * Clase que representa un producto.
 */
public class Producto {

    /**
     * Precio del producto.
     */
    private double precio;

    /**
     * Devuelve el precio.
     */
    public double getPrecio() {
        return precio;
    }
}
```

## 👎 Malos ejemplos:

```java
/**
 * Precio del producto.
 */

private double precio;  // ❌ Javadoc separado por línea vacía

// O

public void metodo() {
    /**
     * Variable local x.  ❌ Javadoc para variable local, no permitido
     */
    int x = 5;
}
```