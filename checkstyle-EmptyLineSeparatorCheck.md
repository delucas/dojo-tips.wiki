Falta una línea en blanco entre dos partes de tu clase, por ejemplo entre los atributos y el primer método, o entre dos métodos. En este proyecto, esas partes se separan con una línea vacía.

## ¿Qué hice mal?
Una clase tiene partes bien distintas: los `import`, los atributos, los constructores y los métodos. Entre cada una de esas partes (y entre un método y el siguiente) tiene que haber una línea en blanco.

```java
// Incorrecto: el método está pegado a los atributos y al otro método
public class Usuario {
    private String nombre;
    private int edad;
    public String getNombre() {
        return nombre;
    }
    public int getEdad() {
        return edad;
    }
}
```

```java
// Correcto
public class Usuario {
    private String nombre;
    private int edad;

    public String getNombre() {
        return nombre;
    }

    public int getEdad() {
        return edad;
    }
}
```

## ¿Por qué importa?
Las líneas en blanco funcionan como los espacios entre párrafos de un texto: te permiten ver dónde termina una idea y empieza otra. En una clase sin separaciones, todos los métodos se funden en un solo bloque, y para encontrar dónde empieza cada uno tenés que leer línea por línea.

Con una línea en blanco entre métodos, podés recorrer la clase de un vistazo y ubicar enseguida el método que buscás.

## Cómo corregirlo
Agregá una línea en blanco:
- después de la línea `package` y después del bloque de `import`;
- entre el último atributo y el primer constructor o método;
- entre cada constructor o método y el siguiente.

El formateador del IDE (en Eclipse, *Ctrl+Shift+F*) agrega estas líneas solo.

## Más ejemplos
Después de los `import`:

```java
// Incorrecto
import java.util.List;
public class Curso {
    // ...
}
```

```java
// Correcto
import java.util.List;

public class Curso {
    // ...
}
```

Entre el constructor y un método:

```java
// Incorrecto
public Producto(String nombre) {
    this.nombre = nombre;
}
public String getNombre() {
    return nombre;
}
```

```java
// Correcto
public Producto(String nombre) {
    this.nombre = nombre;
}

public String getNombre() {
    return nombre;
}
```

## Para tener en cuenta
- Los atributos seguidos pueden ir sin línea en blanco entre ellos, como en los ejemplos.
- Con una línea en blanco alcanza; no hace falta dejar varias.
- Dentro de un método también podés usar líneas en blanco para separar pasos distintos, aunque esta regla no lo exige.
