Si te apareció este error, significa que la notación de tus arreglos (arrays) no cumple con la convención de estilo configurada.

En Java existen dos formas de declarar arreglos:

❌ Estilo antiguo (C-style): los corchetes [] pegados al nombre de la variable.

```java
int numeros[];
String nombres[];
```

✅ Estilo recomendado (Java-style): los corchetes [] pegados al tipo de dato.

```java
int[] numeros;
String[] nombres;
```

Checkstyle con ArrayTypeStyleCheck obliga a usar el segundo estilo (Java-style).

## 🔍 ¿Qué es un array mal declarado?

Es cuando los corchetes [] están después del nombre de la variable en lugar de después del tipo.

❌ Incorrecto:

```java
int valores[];
String nombres[];
```

✔️ Correcto:

```java
int[] valores;
String[] nombres;
```

## 💥 ¿Qué hice mal?
Este error suele aparecer cuando:
- Venís de lenguajes como C o C++ que usan la notación antigua.
- Copiás ejemplos de internet donde todavía se usa ese estilo.
- No conocías la convención moderna de Java.

## ✅ ¿Cómo evito este error?
- Siempre colocá los corchetes [] inmediatamente después del tipo de dato.
- Nunca pegues los corchetes al nombre de la variable.
- Si declarás varias variables, recordá que cada una debe tener su propio [].

✔️ Correcto:

```java
int[] x, y, z;     // todas son arrays
```

❌ Incorrecto:

```java
int x[], y, z[];   // mezcla arrays con no-arrays, poco claro
```

## 👍 Buenos ejemplos:

```java
public class Ejemplo {

    private int[] edades;
    private String[] nombres;

    public void inicializar() {
        edades = new int[5];
        nombres = new String[] {"Ana", "Luis", "Juan"};
    }
}
```

## 👎 Malos ejemplos:
```java
public class Ejemplo {

    private int edades[];
    private String nombres[];

    public void inicializar() {
        edades = new int[5];
        nombres = new String[] {"Ana", "Luis", "Juan"};
    }
}
```

💡 Tip final:
Aunque ambas formas compilan en Java, el estilo `tipo[] nombre` es el estándar oficial. Checkstyle asegura que tu código sea claro, consistente y fácil de leer para cualquier programador Java.