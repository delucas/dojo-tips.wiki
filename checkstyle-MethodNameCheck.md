Si te apareció este error, significa que el nombre de un método no cumple con el formato requerido por las reglas de estilo.

Este check usa una expresión regular (regexp) para definir cómo deben escribirse los nombres de los métodos. Por defecto en Checkstyle, la regla suele ser que los métodos estén en _lowerCamelCase_ (primera letra minúscula, sin guiones bajos, usando mayúsculas internas para separar palabras).

## 🔍 ¿Qué es un nombre de método inválido?

Es un método que no coincide con la expresión regular configurada. La regexp por defecto es algo como `^[a-z][a-zA-Z0-9]*$`

Esto significa:

✅ Debe empezar con minúscula (a-z).
✅ Puede contener letras y números.
❌ No se permiten guiones bajos _.
❌ No se permiten espacios ni caracteres especiales.
❌ No puede empezar con mayúscula.

**Ejemplos**

✔️ Correcto:

```java
public void calcularTotal() { }
public int obtenerValor1() { return 1; }
private boolean esValido() { return true; }
```

❌ Incorrecto:

```java
public void CalcularTotal() { }   // ❌ empieza con mayúscula
public void calcular_total() { }  // ❌ usa guion bajo
public void calcular()Total { }   // ❌ carácter inválido
public void 123metodo() { }       // ❌ empieza con número
```

## 💥 ¿Qué hice mal?

Este error suele aparecer cuando:
- Nombrás métodos con mayúscula inicial (confundiendo con nombres de clases).
- Usás guiones bajos como en C o Python.
- Copiás código de otro lenguaje con otras convenciones.
- Te olvidás de la convención Java y escribís algo rápido sin fijarte.

## ✅ ¿Cómo evito este error?
- Usá siempre lowerCamelCase para métodos.
- 👉 Empezá en minúscula y uní las palabras con mayúsculas internas.
- No uses guiones bajos ni otros símbolos.
- Asegurate de que tu IDE tenga activado el formateador o sugerencias de nombres.

✔️ Correcto:

```java
public void mostrarMensaje() { }
```

❌ Incorrecto:

```java
public void MostrarMensaje() { }
```

## 👍 Buenos ejemplos:
```java
public class Calculadora {

    public int sumar(int a, int b) {
        return a + b;
    }

    private void imprimirResultado(int valor) {
        System.out.println("Resultado: " + valor);
    }
}
```

## 👎 Malos ejemplos:
```java
public class Calculadora {

    public int Sumar(int a, int b) {  // ❌ empieza con mayúscula
        return a + b;
    }

    private void imprimir_resultado(int valor) {  // ❌ guion bajo
        System.out.println("Resultado: " + valor);
    }
}
```

💡 Tip final:
Seguir las reglas de nombres de métodos en Java no es solo cuestión de estilo: facilita la lectura, mantiene la coherencia y hace que tu código sea entendible para cualquier programador Java.