El nombre de una variable local no respeta el formato del proyecto. Las variables se escriben en *lowerCamelCase*: empiezan con minúscula, no llevan guiones bajos, y cada palabra nueva empieza con mayúscula (`sumaTotal`).

## ¿Qué hice mal?
Una variable local es la que declarás adentro de un método, y solo existe mientras ese método se ejecuta. Su nombre tiene que estar en lowerCamelCase.

```java
// Incorrecto: empiezan con mayúscula o usan guion bajo
int Resultado = 0;
int cantidad_intentos = 5;
int X = 9;
```

```java
// Correcto
int resultado = 0;
int cantidadIntentos = 5;
int x = 9;
```

## ¿Por qué importa?
En Java, la forma de escribir un nombre te dice qué es, antes de leer nada más: si empieza con mayúscula es una clase (`Scanner`), si empieza con minúscula es una variable (`scanner`), y si está toda en mayúsculas es una constante (`MAXIMO`). Una variable llamada `Resultado` se confunde con una clase, y `X` con una constante.

Cuando todo el código respeta estas reglas, se lee más rápido, porque no hace falta adivinar qué es cada cosa. Y es lo que espera cualquier persona que programe en Java, incluidos tus docentes y compañeros.

## Cómo corregirlo
1. Pasá la primera letra a minúscula.
2. Si el nombre tiene varias palabras, juntalas y poné en mayúscula la primera letra de cada palabra a partir de la segunda: `nombre_usuario` pasa a `nombreUsuario`.
3. Aprovechá para que el nombre diga qué guarda: `temp_1` no explica nada; `precioConDescuento`, sí.
4. Usá la opción de renombrar del IDE (en Eclipse, *Alt+Shift+R* sobre el nombre), así se actualizan todos los usos.

## Más ejemplos
```java
// Incorrecto
double Promedio = suma / cantidad;
String nombre_completo = nombre + " " + apellido;
```

```java
// Correcto
double promedio = suma / cantidad;
String nombreCompleto = nombre + " " + apellido;
```

Dentro de un ciclo:

```java
// Incorrecto
for (String Alumno : alumnos) {
    int Nota_Final = calcularNota(Alumno);
    registrar(Alumno, Nota_Final);
}
```

```java
// Correcto
for (String alumno : alumnos) {
    int notaFinal = calcularNota(alumno);
    registrar(alumno, notaFinal);
}
```

## Para tener en cuenta
- Las variables de una sola letra en minúscula, como `i` o `x`, están permitidas. Pero si el nombre tiene dos o más caracteres, el segundo no puede ser mayúscula: `xMaximo` da error. Fuera del contador de un `for`, un nombre descriptivo casi siempre es mejor.
- Si el nombre tiene una sigla (`ID`, `URL`), ver [AbbreviationAsWordInName](checkstyle-AbbreviationAsWordInNameCheck).
