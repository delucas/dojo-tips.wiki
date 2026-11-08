Una línea de tu código tiene más de 120 caracteres. En este proyecto, ninguna línea (ni de código ni de comentario) puede pasar ese largo.

## ¿Qué hice mal?
Checkstyle cuenta los caracteres de cada línea, incluidos los espacios de la sangría y los comentarios. Si alguna pasa de 120, la marca. Suele pasar con textos largos entre comillas, con llamadas a métodos con muchos argumentos y con comentarios extensos.

```java
// Incorrecto: la línea mide más de 120 caracteres
System.out.println("Este mensaje es tan largo que supera los 120 caracteres permitidos por el chequeo de estilo del proyecto.");
```

```java
// Correcto: el texto se corta en dos partes unidas con +
System.out.println("Este mensaje es tan largo que supera los 120 caracteres "
        + "permitidos por el chequeo de estilo del proyecto.");
```

## ¿Por qué importa?
Una línea muy larga no entra en la pantalla: tenés que desplazarte hacia la derecha para leerla, y mientras lo hacés perdés de vista el resto del código. Esto empeora cuando tenés dos archivos abiertos lado a lado, o cuando revisás los cambios en Git, donde las versiones vieja y nueva se muestran una al lado de la otra.

Además, una línea larga suele ser una señal de que está pasando demasiado en un solo lugar. Muchas veces, partirla te obliga a ordenar mejor el código.

## Cómo corregirlo
Según qué tenga la línea:
- **Un texto largo:** partilo en varios textos más cortos unidos con `+`.
- **Una llamada con muchos argumentos:** pasá los argumentos a líneas nuevas.
- **Una expresión larga:** guardá partes en variables con nombres claros.
- **Un comentario largo:** seguilo en una línea nueva.

Al cortar, la línea que continúa lleva más sangría que la original (en esta wiki usamos 8 espacios), y si hay un operador en el corte, va **al principio** de la línea nueva, no al final de la anterior (ver [OperatorWrap](checkstyle-OperatorWrapCheck)).

En Eclipse podés ver una línea vertical que marca el límite: *Window > Preferences > General > Editors > Text Editors > Show print margin*, con el valor 120.

## Más ejemplos
Una llamada con muchos argumentos:

```java
// Incorrecto
String resultado = servicio.calcularResultado(parametroA, parametroB, parametroC, parametroD, parametroE, parametroF, parametroG);
```

```java
// Correcto
String resultado = servicio.calcularResultado(parametroA, parametroB, parametroC,
        parametroD, parametroE, parametroF, parametroG);
```

Una condición larga, separada en variables con nombre:

```java
// Incorrecto
if (alumno.getPromedio() >= 7 && alumno.getAsistencia() >= 75 && alumno.getTrabajosEntregados() == totalTrabajosDelCurso) {
    promocionar(alumno);
}
```

```java
// Correcto
boolean tieneBuenPromedio = alumno.getPromedio() >= 7;
boolean asistioLoSuficiente = alumno.getAsistencia() >= 75;
boolean entregoTodo = alumno.getTrabajosEntregados() == totalTrabajosDelCurso;
if (tieneBuenPromedio && asistioLoSuficiente && entregoTodo) {
    promocionar(alumno);
}
```

Un comentario largo:

```java
// Incorrecto
// Este comentario explica un detalle importante del algoritmo, pero es tan largo que se pasa del límite de caracteres por línea.
```

```java
// Correcto
// Este comentario explica un detalle importante del algoritmo,
// pero lo cortamos en dos líneas para no pasarnos del límite.
```

## Para tener en cuenta
- Las líneas de `import` y `package`, y las que contienen una dirección web (`http://...`), están exceptuadas, porque no se pueden cortar.
- Cortar en cualquier lugar no siempre ayuda: elegí puntos de corte que tengan sentido, como después de una coma o antes de un operador.
