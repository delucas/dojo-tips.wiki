Partiste una expresión larga en varias líneas y dejaste el operador (`+`, `&&`, `||`, ...) al final de la línea que se corta. En este proyecto, el operador va al principio de la línea nueva.

## ¿Qué hice mal?
Cuando una expresión no entra en una línea, la cortamos en varias. La pregunta es dónde queda el operador que une las partes: ¿al final de la línea que se corta o al principio de la siguiente? En este proyecto va **al principio de la línea nueva**, encabezando lo que se agrega.

```java
// Incorrecto: el + quedó al final de la línea
int total = precio +
        impuesto +
        envio;
```

```java
// Correcto: cada línea nueva empieza con el operador
int total = precio
        + impuesto
        + envio;
```

## ¿Por qué importa?
Cuando leés código, tu vista recorre el borde izquierdo de las líneas. Si el operador está ahí, ves de un vistazo que la línea continúa una expresión anterior, y además **cómo** se conecta: `+` suma, `&&` exige las dos condiciones, `||` alcanza con una. En una condición larga, esto te deja leer la lógica de arriba abajo sin buscar el operador al final de cada renglón, donde es fácil pasarlo por alto.

Ninguna de las dos posiciones es "la correcta" en Java en general (hay proyectos que eligen la otra); lo importante es que dentro de un mismo proyecto se use siempre la misma.

## Cómo corregirlo
1. Buscá la línea que marca el error: va a terminar con un operador.
2. Mové ese operador al principio de la línea siguiente, dejando un espacio entre el operador y lo que sigue.
3. Repetí con cada línea de la expresión que esté en la misma situación.

Esto vale para los operadores aritméticos (`+ - * / %`), los lógicos (`&& ||`), los de comparación (`== != < > <= >=`), el `?` del operador ternario e `instanceof`, entre otros. La asignación (`=`) no está incluida.

## Más ejemplos
Una condición con operadores lógicos:

```java
// Incorrecto
if (esAdministrador ||
        esDocente) {
    habilitarEdicion();
}
```

```java
// Correcto
if (esAdministrador
        || esDocente) {
    habilitarEdicion();
}
```

Una concatenación de textos:

```java
// Incorrecto
String saludo = "Hola, " + nombre +
        ". Tenés " + cantidad + " mensajes nuevos.";
```

```java
// Correcto
String saludo = "Hola, " + nombre
        + ". Tenés " + cantidad + " mensajes nuevos.";
```

Una cuenta entre paréntesis:

```java
// Incorrecto
double promedio = (nota1 +
        nota2 +
        nota3) / 3;
```

```java
// Correcto
double promedio = (nota1
        + nota2
        + nota3) / 3;
```

## Para tener en cuenta
- Las líneas que continúan una expresión llevan más sangría que la primera (en los ejemplos, 8 espacios). Así, en un `if`, la condición no queda alineada con el cuerpo y se distingue a simple vista dónde termina una y empieza el otro.
- Lo más común es cortar una línea porque se pasó del máximo de caracteres (ver [LineLength](checkstyle-LineLengthCheck)). Cuando lo hagas, cortá antes del operador.
- El formateador de Eclipse (*Ctrl+Shift+F*), con su configuración por defecto, ya corta las líneas antes del operador, como pide esta regla.
