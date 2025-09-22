Si te apareció este error, significa que declaraste una variable muy lejos del lugar donde realmente la usás.

En Java, lo recomendable es declarar las variables lo más cerca posible de su primer uso. Esto hace que el código sea más claro, más fácil de mantener, y evita tener variables “muertas” que no aportan nada hasta que, mucho más abajo, aparecen usadas.

## 🔍 ¿Qué es una declaración de variable demasiado lejana?

Es cuando escribís algo como:

❌ Declarás la variable arriba de todo...
✔️ ...pero recién la usás mucho después.

Por ejemplo:
```java
public void procesar() {
    int suma; // ❌ declarada muy arriba

    // Muchas líneas de código...
    realizarCalculos();
    verificarDatos();

    // Recién acá la usamos
    suma = obtenerValor() + 10;
    System.out.println(suma);
}
```

En este caso, la variable suma debería haberse declarado justo antes de usarse.

✔️ Forma correcta:
```java
public void procesar() {
    realizarCalculos();
    verificarDatos();

    int suma = obtenerValor() + 10; // ✅ declarada donde corresponde
    System.out.println(suma);
}
```

## 💥 ¿Qué hice mal?
Este error suele aparecer cuando:
- Declarás todas las variables al principio del método (un hábito de otros lenguajes).
- Copiás y pegás código y dejás declaraciones olvidadas arriba.
- Tenés variables que pensabas usar antes, pero terminaste usándolas mucho después.
- Declarás variables "por costumbre" aunque todavía no sabés si las vas a usar.

## ✅ ¿Cómo evito este error?
- Declaralas justo antes de usarlas.
- Si una variable se usa en un bucle, declarála adentro del bucle si no se necesita fuera.
- Evitá “acumular” variables arriba del método.
- En Java moderno, no hace falta declararlas todas al principio.

Usá inicialización al declarar cuando sea posible:

✔️ Correcto:
```java
int resultado = calcular(); 
System.out.println(resultado);
```

❌ Incorrecto:
```java
int resultado;
// ...
resultado = calcular();
System.out.println(resultado);
```

Si una variable no se usa, borrala. Checkstyle también te va a marcar las variables sin uso.

## 👍 Buenos ejemplos:
```java
public class Calculadora {

    public int sumarYMultiplicar(int a, int b, int factor) {
        int suma = a + b;            // ✅ declarada donde se usa
        int resultado = suma * factor;
        return resultado;
    }
}
```

## 👎 Malos ejemplos:
```java
public class Calculadora {

    public int sumarYMultiplicar(int a, int b, int factor) {
        int resultado;  // ❌ demasiado lejos del uso
        int suma;       // ❌ también mal ubicada

        // muchas líneas sin usarlas...

        suma = a + b;
        resultado = suma * factor;
        return resultado;
    }
}
```

💡 Tip final:
Declarar variables cerca de su uso hace que el código sea más limpio, menos propenso a errores y más fácil de leer. Checkstyle te obliga a mantener este hábito saludable.