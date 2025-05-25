Si te apareció este error, significa que la indentación (o sangría) de una o más líneas de tu código no respeta las reglas del proyecto.

Esto incluye tanto la cantidad de espacios como el tipo de caracter usado para indentar (espacios o tabulaciones). Es decir, aunque tu código funcione, puede estar mal indentado y generar este error de estilo.

La indentación no solo sirve para "embellecer" el código: es fundamental para entender la estructura y jerarquía de lo que escribimos. Un código bien indentado es más claro, más fácil de leer y menos propenso a errores.

## 🔍 ¿Qué es la indentación?
Es el desplazamiento hacia la derecha que le damos al código para indicar que un bloque está dentro de otro (por ejemplo, dentro de un if, un for, un método, una clase, etc.).

```java
public void saludar() {
    System.out.println("Hola"); // ← indentado con 4 espacios
}
```

## 💥 ¿Qué hice mal?
Este error aparece cuando:
- Usás una cantidad incorrecta de espacios/tabulaciones para indentar.
- Mezclás tabs y espacios, lo que puede hacer que el código se vea bien en un editor pero mal en otro.
- No respetás la jerarquía esperada (por ejemplo, un if al mismo nivel que su método padre).

❌ Mal indentado:
```java
public void saludar() {
  System.out.println("Hola"); // ← solo 2 espacios (deberían ser 4)
}
```

❌ Mezcla de espacios y tabs (invisible, pero genera errores):
```java
public void saludar() {
→  System.out.println("Hola"); // ← este tab puede mezclarse con espacios y generar error
}
```

✔️ Bien indentado (4 espacios):
```java
public void saludar() {
    System.out.println("Hola");
}
```

## 🧠 ¿Qué convención usamos?
En la mayoría de los proyectos Java, la indentación estándar es de 4 espacios por nivel. Además, está prohibido mezclar espacios y tabs: se debe usar uno solo y de forma consistente.

💡 Algunas configuraciones de Checkstyle incluso fallan si usás tabs en lugar de espacios, aunque todo esté alineado “a ojo”.

## ✅ ¿Cómo evito este error?
- Configurá tu editor para usar espacios en lugar de tabs (o viceversa, según la convención del proyecto).
- Usá el formateador automático de tu IDE (como Ctrl+Shift+F en Eclipse o Shift+Alt+F en VSCode).
- No copies y pegues código desde otras fuentes sin revisar la indentación.
- Evitá alinear cosas "a mano" con espacios extra: seguí la regla base (por ejemplo, 4 espacios por nivel).

## 👍 Buenos ejemplos:
```java
public class Persona {
    private String nombre;

    public void saludar() {
        if (nombre != null) {
            System.out.println("Hola " + nombre);
        }
    }
}
```

## 👎 Malos ejemplos:
```java
public class Persona {
    private String nombre;
  public void saludar() { // ❌ mal alineado con la clase
      if (nombre != null) {
      System.out.println("Hola " + nombre); // ❌ mal indentado
        }
  }
}
```