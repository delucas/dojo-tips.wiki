Falta un espacio antes o después de un operador (`=`, `+`, `==`, `&&`, ...), de una llave `{ }` o de una palabra clave como `if`. En este proyecto, esos elementos van rodeados de espacios.

## ¿Qué hice mal?
Un operador une dos partes de una expresión: en `a + b`, el `+` une `a` y `b`. Para que se lea con claridad, el operador tiene que tener un espacio de cada lado. Lo mismo pasa con las llaves que abren y cierran bloques.

```java
// Incorrecto: todo pegado
int suma=a+b;
if (a==b){
    System.out.println("Iguales");
}
```

```java
// Correcto: espacios alrededor de =, +, == y antes de {
int suma = a + b;
if (a == b) {
    System.out.println("Iguales");
}
```

## ¿Por qué importa?
Cuando todo está pegado, cuesta distinguir qué es una variable y qué es un operador. Compará `if(x!=y&&y>0){` con `if (x != y && y > 0) {`: es la misma condición, pero en la segunda ves de inmediato que son dos comparaciones unidas por un `&&`.

Esto se vuelve importante cuando buscás un error: si la condición se lee fácil, es más fácil darte cuenta de que pusiste `>` donde iba `>=`.

## Cómo corregirlo
Dejá un espacio antes y después de:
- los operadores de **asignación**: `=`, `+=`, `-=`, ...
- los operadores **aritméticos**: `+`, `-`, `*`, `/`, `%`
- los operadores de **comparación** y **lógicos**: `==`, `!=`, `<`, `>`, `<=`, `>=`, `&&`, `||`
- el operador ternario: `? :`
- las llaves `{` y `}` de los bloques: `) {`, `} else {`
- palabras clave como `if`, `for`, `while`, `else`, `try`, `catch`

El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) agrega estos espacios solo.

## Más ejemplos
Una condición compuesta:

```java
// Incorrecto
if(x!=y&&y>0){
    procesar();
}
```

```java
// Correcto
if (x != y && y > 0) {
    procesar();
}
```

Un `else`:

```java
// Incorrecto
if (aprobado) {
    felicitar();
}else{
    alentar();
}
```

```java
// Correcto
if (aprobado) {
    felicitar();
} else {
    alentar();
}
```

Un operador ternario:

```java
// Incorrecto
String estado = (nota>=4)?"Aprobado":"Desaprobado";
```

```java
// Correcto
String estado = (nota >= 4) ? "Aprobado" : "Desaprobado";
```

## Para tener en cuenta
- Los operadores de un solo lado, como `i++`, `!activo` o `-x`, van **pegados** a su variable, sin espacio.
- El espacio después de las comas lo controla [WhitespaceAfter](checkstyle-WhitespaceAfterCheck).
