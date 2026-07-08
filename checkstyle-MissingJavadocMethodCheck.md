Si te apareció este error, significa que un método o constructor debería tener un comentario Javadoc, pero no lo tiene.

El objetivo de esta regla es que todos los métodos importantes del proyecto estén documentados, de modo que otros desarrolladores puedan entender fácilmente qué hacen, qué parámetros reciben, qué devuelven y qué excepciones pueden lanzar.

## 🔍 ¿Qué es un comentario Javadoc?
Un comentario Javadoc es un comentario especial que comienza con /** y que se utiliza para documentar clases, métodos, constructores y otros elementos del código. Por ejemplo:

```java
/**
 * Calcula el área de un rectángulo.
 *
 * @param base La base del rectángulo.
 * @param altura La altura del rectángulo.
 * @return El área del rectángulo.
 */
public double calcularArea(double base, double altura) {
    return base * altura;
}
```

Estos comentarios pueden convertirse automáticamente en documentación utilizando la herramienta Javadoc.

## 💥 ¿Qué hice mal?
El error aparece cuando declarás un método (o un constructor) que debería estar documentado, pero no escribiste su Javadoc. Por ejemplo:

```java
public int sumar(int a, int b) { // ❌
    return a + b;
}
```

La forma correcta es:

```java
/**
 * Suma dos números enteros.
 *
 * @param a El primer número.
 * @param b El segundo número.
 * @return La suma de ambos números.
 */
public int sumar(int a, int b) {
    return a + b;
}
```

También aplica a los constructores:

```java
public Persona(String nombre) { // ❌
    this.nombre = nombre;
}
```

Correcto:

```java
/**
 * Crea una nueva persona.
 *
 * @param nombre El nombre de la persona.
 */
public Persona(String nombre) {
    this.nombre = nombre;
}
```

## 🧠 ¿Por qué existe esta regla?
Cuando un método está documentado:
- resulta más fácil entender qué hace sin leer toda su implementación
- otros desarrolladores pueden usarlo correctamente
- la documentación puede generarse automáticamente
- el mantenimiento del código se vuelve mucho más sencillo

Incluso si el método parece obvio hoy, probablemente no lo sea dentro de algunos meses.

## ✅ ¿Cómo evito este error?
Antes de declarar un método o constructor, agregale un comentario Javadoc que describa:
- qué hace el método;
- el significado de cada `@param` (si tiene parámetros)
- el `@return` (si devuelve un valor)
- los `@throws` (si puede lanzar excepciones)

No hace falta escribir un comentario extremadamente largo: una explicación breve y clara suele ser suficiente.

En muchos IDEs, como Eclipse, escribir /** justo encima de un método y presionar Enter genera automáticamente la estructura básica del Javadoc.

## 👍 Buenos ejemplos

```java
/**
 * Devuelve el nombre completo del usuario.
 *
 * @return El nombre y apellido concatenados.
 */
public String getNombreCompleto() {
    return nombre + " " + apellido;
}

/**
 * Cambia la contraseña del usuario.
 *
 * @param nuevaPassword La nueva contraseña.
 */
public void cambiarPassword(String nuevaPassword) {
    password = nuevaPassword;
}

/**
 * Busca un alumno por su legajo.
 *
 * @param legajo El número de legajo.
 * @return El alumno encontrado.
 * @throws IllegalArgumentException Si el legajo es inválido.
 */
public Alumno buscarAlumno(int legajo) {
    // ...
}
```

## 👎 Malos ejemplos

```java
public void guardar() { // ❌
    // ...
}
public String getNombre() { // ❌
    return nombre;
}
public Persona(String nombre) { // ❌
    this.nombre = nombre;
}
```

> **Nota:** Dependiendo de cómo esté configurado Checkstyle en tu proyecto, no todos los métodos tienen que estar documentados. Es común que la regla ignore métodos privados, sobrescritos (`@Override`), getters y setters, métodos muy simples o métodos generados automáticamente. Si un método da este error, significa que, según la configuración del proyecto, ese método sí requiere un comentario Javadoc.