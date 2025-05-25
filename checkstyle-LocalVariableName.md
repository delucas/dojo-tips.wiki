Si te apareció este error, significa que el nombre de una variable local no sigue las reglas de estilo del proyecto.

Respetar la convención de nombres en las variables no es solo una cuestión de estilo, sino de comunicación y mantenimiento del código. Cuando todos usamos nombres predecibles y consistentes, el código se vuelve más fácil de leer, entender y modificar, incluso por otras personas (o por nosotros mismos en el futuro). Además, las herramientas automáticas como Checkstyle pueden ayudarnos a detectar errores más fácilmente si el código sigue ciertas reglas claras. En equipos de trabajo, estas convenciones evitan malentendidos y aseguran que todos escribamos de forma coherente, como si habláramos un mismo idioma.

## 🔍 ¿Qué es una variable local?
Es una variable declarada dentro de un método, o en los parámetros de un bloque catch, por ejemplo:

```java
void sumar() {
  int resultado = 0; // ← variable local
}
```

## 💥 ¿Qué hice mal?
Este error aparece cuando el nombre de la variable no empieza con minúscula o no tiene el formato esperado. Por ejemplo:

```java
int Resultado = 0; // ❌ empieza con mayúscula
int nombre_1 = 5;  // ❌ contiene guión bajo
int X = 9;         // ❌ solo una letra mayúscula
```
✔️ En cambio, estos nombres son correctos:

```java
int resultado = 0;
int nombreUsuario1 = 5;
```

### 🤔 ¿Y qué pasa con variables como i, j?
En muchos proyectos se permite usar letras sueltas como i o j solo en bucles for, como contadores:

```java
for (int i = 0; i < 10; i++) {} // ✅ OK
```

Pero si usás i o j fuera de un bucle, podría marcarse como error dependiendo de las reglas que estén configuradas:

```java
int i = 0; // ⚠️ Puede marcarse como violación si no está permitido
```

## ✅ ¿Cómo evito este error?
Simple: poné nombres de variables locales que empiecen en minúscula, y que sean claros y descriptivos. Evitá usar mayúsculas al principio o guiones bajos en el medio del nombre.

## 👍 Buenos ejemplos:

```java
contador
sumaTotal
nombreUsuario
```

## 👎 Malos ejemplos:

```java
X
Nombre
temp_1
```