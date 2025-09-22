Si te apareció este error, significa que en una misma línea de código declaraste varias variables.

Aunque Java lo permite, es una mala práctica porque hace que el código sea menos legible, más difícil de mantener y propenso a errores.

## 🔍 ¿Qué es una declaración múltiple de variables?

Es cuando escribís varias variables en una sola línea:

```java
int x = 0, y = 1, z = 2;
```

Aunque funciona, Checkstyle lo marca porque cada variable debería declararse en su propia línea. Así, el código queda más claro y más fácil de leer.

✔️ Forma correcta:
```java
int x = 0;
int y = 1;
int z = 2;
```

## 💥 ¿Qué hice mal?
Este error suele aparecer cuando:
- Querés ahorrar espacio y escribís varias variables separadas por comas.
- Copiás código de ejemplos antiguos o de otros lenguajes.
- Usás variables temporales y pensás que juntarlas en una sola línea es más prolijo (spoiler: no lo es).

## ✅ ¿Cómo evito este error?
- Una variable, una línea.
- Siempre declarala por separado.
- Inicializá en el momento de declarar, así evitás variables que queden sin valor.
- Evitá “listas de variables” en la misma línea, aunque tengan el mismo tipo.

✔️ Correcto:
```java
String nombre = "Ana";
String apellido = "López";
int edad = 25;
```

❌ Incorrecto:
```java
String nombre = "Ana", apellido = "López";
int edad = 25, altura = 170;
```

## 👍 Buenos ejemplos:
```java
public class Persona {
    private String nombre;
    private String apellido;
    private int edad;

    public Persona() {
        nombre = "Ana";
        apellido = "López";
        edad = 25;
    }
}
```

## 👎 Malos ejemplos:
```java
public class Persona {
    private String nombre, apellido; // ❌ múltiples variables en la misma línea
    private int edad, altura;        // ❌ mal declarado también

    public Persona() {
        nombre = "Ana";
        apellido = "López";
        edad = 25;
        altura = 170;
    }
}
```

💡 Tip final:
Declarar variables de a una línea hace que el código sea más claro, más fácil de mantener y más compatible con estándares de estilo. Checkstyle asegura que mantengas esta disciplina.