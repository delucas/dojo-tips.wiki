Si te apareció este error, significa que un operador quedó en una posición incorrecta al dividir una expresión en varias líneas.

Cuando una expresión es demasiado larga y necesitás hacer un salto de línea, el proyecto define una forma consistente de ubicar los operadores (`+`, `-`, `&&`, `||`, `==`, etc.). En esta configuración, los operadores deben quedar al final de la línea anterior, no al comienzo de la siguiente.

Mantener siempre el mismo estilo hace que las expresiones largas sean más fáciles de leer y evita discusiones sobre el formato del código.

## 🔍 ¿Qué significa "envolver" un operador?
"Envolver" (wrap) un operador significa dividir una expresión en varias líneas porque no entra cómodamente en una sola. Por ejemplo, esta expresión puede escribirse en varias líneas:

```java
int total = precio +
    impuesto +
    descuento;
```

La regla verifica que los operadores estén ubicados donde indica el estilo del proyecto.

## 💥 ¿Qué hice mal?

El error aparece cuando hacés un salto de línea y dejás el operador en el lugar incorrecto. Por ejemplo:

```java
int total = precio
    + impuesto
    + descuento; // ❌
```

En cambio, esta versión está bien:

```java
int total = precio +
    impuesto +
    descuento;
```

Lo mismo ocurre con operadores lógicos:

```java
if (esAdministrador
    || esProfesor
    || esAyudante) { // ❌
    ...
}
```

Correcto:

```java
if (esAdministrador ||
    esProfesor ||
    esAyudante) {
    ...
}
```

## 🧠 ¿Por qué existe esta regla?
Cuando todos los operadores se colocan siempre en la misma posición:
- las expresiones largas son más fáciles de seguir
- el código tiene un aspecto uniforme
- resulta más sencillo detectar qué partes pertenecen a una misma operación

Lo importante no es que un estilo sea "mejor" que otro, sino que todo el proyecto use el mismo.

# ✅ ¿Cómo evito este error?
Si necesitás dividir una expresión en varias líneas, dejá el operador al final de la línea anterior. Esto aplica a operadores como:
- `+`, `-`, `*`, `/`, `%`
- `&&`, `||`, `==`, `!=`
- `<`, `>`, `<=`, `>=`
` y muchos otros operadores de Java.

💡 Si usás Eclipse, el formateador de código suele colocar automáticamente los operadores en la posición esperada por el estilo configurado.

## 👍 Buenos ejemplos
```java
String nombreCompleto = nombre +
    " " +
    apellido;

if (edad >= 18 &&
    tieneDocumento &&
    aprobóExamen) {
    habilitarIngreso();
}

double promedio = (nota1 +
    nota2 +
    nota3) / 3;
```

## 👎 Malos ejemplos
```java
String nombreCompleto = nombre
    + " "
    + apellido; // ❌

if (edad >= 18
    && tieneDocumento
    && aprobóExamen) { // ❌
    habilitarIngreso();
}

double promedio = (nota1
    + nota2
    + nota3) / 3; // ❌
```
 
> **Nota:** La posición correcta del operador depende de la configuración de Checkstyle. En algunos proyectos se exige que el operador quede al comienzo de la línea siguiente, mientras que en otros (como este) debe quedar al final de la línea anterior. Si aparece este error, seguí el estilo definido por la configuración del proyecto.