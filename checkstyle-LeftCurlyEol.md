# RightCurlyAlone

Si te apareció este error, significa que una llave de cierre `}` no está sola en su propia línea.

En particular, esta regla controla que cada bloque termine con una llave de cierre ubicada en una línea independiente. Esto mejora la legibilidad del código y permite identificar claramente dónde termina cada bloque.

## 🔍 ¿Qué es una llave de cierre mal ubicada?

Es cuando escribís dos o más llaves de cierre en la misma línea.

❌ Incorrecto:

```java
public class Persona {

    public void saludar() {
        System.out.println("Hola");
    }}
```

✔️ Correcto:

```java
public class Persona {

    public void saludar() {
        System.out.println("Hola");
    }
}
```

## 💥 ¿Qué hice mal?

Este error suele aparecer cuando:

* Cerrás varios bloques al mismo tiempo y dejás las llaves juntas.
* Reacomodás código manualmente y eliminás saltos de línea sin darte cuenta.
* Copiás y pegás fragmentos de código desde otra fuente.
* El autoformateador de tu editor no está configurado correctamente.

Por ejemplo:

❌ Incorrecto:

```java
if (condicion) {
    while (otraCondicion) {
        hacerAlgo();
    }}
```

Aquí se están cerrando dos bloques (`while` e `if`) en la misma línea.

## ✅ ¿Cómo evito este error?

* Cada llave de cierre debe estar en una línea propia.
* Si cerrás varios bloques seguidos, cada uno debe tener su propia línea.
* Revisá especialmente el final de métodos, ciclos y estructuras anidadas.

✔️ Correcto:

```java
if (condicion) {
    while (otraCondicion) {
        hacerAlgo();
    }
}
```

❌ Incorrecto:

```java
if (condicion) {
    while (otraCondicion) {
        hacerAlgo();
    }}
```

## 👍 Buenos ejemplos:

```java
public class Calculadora {

    public int sumar(int a, int b) {
        if (a > 0 && b > 0) {
            return a + b;
        }
        return 0;
    }
}
```

```java
for (int i = 0; i < 10; i++) {
    if (i % 2 == 0) {
        System.out.println(i);
    }
}
```

## 👎 Malos ejemplos:

```java
public class Calculadora {

    public int sumar(int a, int b) {
        if (a > 0 && b > 0) {
            return a + b;
        }
        return 0;
    }}
```

```java
for (int i = 0; i < 10; i++) {
    if (i % 2 == 0) {
        System.out.println(i);
    }}
```

💡 Tip final:

Cuando varios bloques terminan uno dentro de otro, puede ser tentador cerrar todas las llaves juntas. Sin embargo, dejar cada `}` en su propia línea hace que la estructura del programa sea mucho más fácil de leer. Checkstyle verifica esta regla para mantener el código claro y consistente.
