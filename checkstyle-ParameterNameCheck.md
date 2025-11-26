Si te apareció este error, significa que alguno de los parámetros de un método no cumple con el estilo de nombres permitido por Checkstyle.

Este tipo de regla existe para mantener un código coherente y fácil de leer: cuando todos usamos el mismo estilo para los nombres, entender un método se vuelve mucho más rápido y menos propenso a confusiones.

## 🔍 ¿Qué es “Parameter Name”?

Es la regla que valida que los parámetros de los métodos usen nombres adecuados y sigan las convenciones establecidas (generalmente lowerCamelCase).

Ejemplos de parámetros válidos:

```java
void procesarDatos(int cantidad, String nombre);
void mover(int deltaX, int deltaY);
```

Ejemplos de parámetros inválidos:

```java
void procesarDatos(int Cantidad);  // ❌ empieza con mayúscula
void mover(int delta-x);           // ❌ contiene caracteres no permitidos
void calcular(int A, int b_1);     // ❌ no respeta el formato camelCase
```

## 💥 ¿Qué hice mal?
Este error aparece cuando un parámetro:
- No está en camelCase
- Empieza con mayúscula
- Tiene guiones, subrayados, o caracteres no permitidos
- Es demasiado genérico o poco descriptivo (según la configuración)

Ejemplo típico:
```java
void sumar(int A, int b_value) {}  // ❌ ambos parámetros están mal nombrados
```

✔️ La versión correcta sería:

```java
void sumar(int a, int bValue) {}
```

## ✅ ¿Cómo evito este error?
- Usá siempre lowerCamelCase para los parámetros (ej: cantidadMaxima, nombreAlumno).
- No uses abreviaturas crípticas (ej: x1, prm, vl).
- Nunca empieces con mayúsculas.
- Evitá guiones bajos o caracteres especiales.
- Usá nombres descriptivos: los parámetros cuentan parte de la historia del método.

## 👍 Buenos ejemplos:
```java
void registrarUsuario(String nombre, int edad) {}

void actualizarSaldo(double saldoActual, double monto) {}

void moverPunto(int deltaX, int deltaY) {}
```

## 👎 Malos ejemplos:
```java
void registrarUsuario(String Nombre, int Edad) {} // ❌ empiezan con mayúscula

void actualizarSaldo(double saldo_actual, double monto_) {} // ❌ underscores

void moverPunto(int dx1_, int D) {} // ❌ poco descriptivo + formato incorrecto
```