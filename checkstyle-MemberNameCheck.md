El nombre de un atributo de tu clase no respeta el formato del proyecto. Los atributos se escriben en *lowerCamelCase*: empiezan con minúscula, no llevan guiones bajos, y cada palabra nueva empieza con mayúscula (`cantidadDeHijos`).

## ¿Qué hice mal?
Un atributo (también llamado *campo* o *miembro*) es una variable que se declara dentro de la clase pero fuera de los métodos, y guarda el estado de cada objeto. Por ejemplo, `nombre` y `edad` en una clase `Persona`. Su nombre tiene que estar en lowerCamelCase.

```java
// Incorrecto: empieza con mayúscula, usa guion bajo, está todo en mayúsculas
public class Persona {
    private String Nombre;
    private int edad_usuario;
    private boolean ACTIVO;
}
```

```java
// Correcto
public class Persona {
    private String nombre;
    private int edadUsuario;
    private boolean activo;
}
```

## ¿Por qué importa?
En Java, la forma de escribir un nombre te dice qué tipo de cosa es, antes de leer nada más:
- `Persona` (empieza con mayúscula) es una **clase**.
- `nombre` (empieza con minúscula) es una **variable o atributo**.
- `MAXIMO_ALUMNOS` (todo en mayúsculas) es una **constante**.

Si un atributo se llama `Nombre`, cualquiera que lea `Nombre.length()` va a pensar que es una clase. Respetar el formato evita esas confusiones, y además es lo que espera cualquier persona que programe en Java.

## Cómo corregirlo
1. Pasá la primera letra a minúscula.
2. Si el nombre tiene varias palabras, juntalas y poné en mayúscula la primera letra de cada palabra a partir de la segunda: `edad_usuario` pasa a `edadUsuario`.
3. Usá la opción de renombrar del IDE (en Eclipse, *Alt+Shift+R* sobre el nombre), así se actualizan todos los lugares donde se usa el atributo.

## Más ejemplos
```java
// Incorrecto
private String Direccion;
private int cantidad_de_hijos;
private double SALDO;
```

```java
// Correcto
private String direccion;
private int cantidadDeHijos;
private double saldo;
```

## Para tener en cuenta
- Las **constantes** (`static final`) son la excepción: van en mayúsculas con guiones bajos, como `MAXIMO_ALUMNOS`. Por eso `ACTIVO` es un error si es un atributo común, pero estaría bien en una constante.
- Elegí nombres que digan qué guarda el atributo: `cantidadDeHijos` se entiende solo; `cdh` no.
- El nombre tiene que tener al menos dos caracteres, y el segundo no puede ser mayúscula. Por eso `x` y `eMail` dan error; usá `coordenadaX` o `email`.
- Si el nombre tiene una sigla (`ID`, `URL`), ver [AbbreviationAsWordInName](checkstyle-AbbreviationAsWordInNameCheck).
