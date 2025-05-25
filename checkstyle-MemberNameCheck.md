Si te apareció este error, significa que el nombre de un atributo (miembro de clase) no sigue las reglas de estilo definidas para el proyecto.

Usar nombres claros y consistentes para los miembros de una clase ayuda a que el código sea más legible, fácil de mantener, y evite confusiones con variables locales, parámetros o constantes. Además, si todos seguimos las mismas reglas se puede mantener el código limpio.

## 🔍 ¿Qué es un "miembro" de clase?
Es un atributo o campo declarado dentro de una clase, fuera de los métodos. Por ejemplo:
```java
public class Persona {
  private String nombre; // ← miembro de clase
  private int edad;      // ← miembro de clase
}
```

## 💥 ¿Qué hice mal?
Este error aparece cuando el nombre del atributo no sigue el formato esperado. Por lo general, la convención estándar es:
- Debe comenzar con minúscula.
- No debe contener guiones bajos.
- No debe estar completamente en mayúsculas (a menos que sea una constante).
- Debe usar camelCase (primera palabra en minúscula, las siguientes con mayúscula).

Por ejemplo:
```java
private String Nombre;     // ❌ empieza con mayúscula
private int edad_usuario;  // ❌ contiene guión bajo
private int X;             // ❌ solo una letra mayúscula
```

✔️ En cambio, estos nombres son correctos:
```java
private String nombre;
private int edadUsuario;
```

## ✅ ¿Cómo evito este error?
- Usá nombres de atributos que empiecen con minúscula.
- No uses guiones bajos ni mayúsculas completas (salvo para constantes).
- Elegí nombres descriptivos que indiquen claramente qué almacena el atributo.
- Si usás constantes (static final), seguí la convención de MAYÚSCULAS_CON_GUIONES.

## 👍 Buenos ejemplos:
```java
private String direccion;
private int cantidadDeHijos;
private boolean estaActivo;
```

## 👎 Malos ejemplos:
```java
private String Direccion;
private int cantidad_de_hijos;
private boolean ACTIVO;
```

💡 Tip: La diferencia entre atributos, variables locales y constantes puede parecer sutil, pero respetar el estilo ayuda a distinguirlos de un vistazo.
