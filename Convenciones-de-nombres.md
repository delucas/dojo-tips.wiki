Ponerle nombre a las cosas es una de las tareas más difíciles de programar. Las convenciones de nombres no te dicen *qué* palabra elegir, pero sí *cómo* escribirla. Esa parte queda resuelta de una vez, y podés concentrarte en lo importante: que el nombre diga bien qué es cada cosa.

## ¿Por qué seguir una convención?
- **Se lee más rápido.** Cuando todos los nombres siguen las mismas reglas, el ojo no se frena. Un nombre que se sale de la regla te obliga a detenerte y preguntarte por qué es distinto.
- **Elimina ambigüedades.** Si ves `MINUTOS_POR_HORA`, sabés que es una constante sin leer nada más. No hace falta aclararlo con un comentario ni con nombres como `constanteMinutosPorHora`.
- **Ahorra decisiones.** No tenés que pensar cada vez si va `totalVentas`, `total_ventas` o `TotalVentas`: la convención ya lo decidió.
- **Le da coherencia al código.** El código de todo el equipo se ve igual, como si lo hubiera escrito una sola persona.

Las convenciones sirven aunque programes solo, y todavía más cuando trabajás en equipo.

## Los formatos más comunes
| Formato | Cómo se escribe | Ejemplo |
|---|---|---|
| camelCase | primera palabra en minúscula, las siguientes con mayúscula inicial | `productosEnCarrito` |
| PascalCase | como camelCase, pero la primera palabra también con mayúscula | `CarritoDeCompras` |
| snake_case | todo en minúscula, palabras separadas con `_` | `productos_en_carrito` |
| SCREAMING_SNAKE_CASE | todo en mayúscula, palabras separadas con `_` | `MINUTOS_POR_HORA` |

Cada lenguaje elige los suyos. Python, por ejemplo, usa snake_case para las variables. Java no.

## Las convenciones de Java
| Qué es | Formato | Ejemplo |
|---|---|---|
| Clase, interfaz, `enum` | PascalCase | `CuentaBancaria` |
| Método | camelCase, idealmente un verbo | `calcularSaldo()` |
| Atributo, variable local, parámetro | camelCase | `saldoActual` |
| Constante (`static final`) | SCREAMING_SNAKE_CASE | `MAXIMO_EXTRACCIONES` |
| Paquete | todo en minúscula, sin `_` | `ar.edu.dojo.banco` |

Así, la forma de un nombre ya te dice qué es: `CuentaBancaria` es una clase, `saldoActual` es una variable y `MAXIMO_EXTRACCIONES` es una constante.

## Reglas extra del dojo
Además de lo anterior, Checkstyle controla algunos detalles:
- **Sin guiones bajos ni tildes** fuera de las constantes: `cantidadDeHijos`, no `cantidad_de_hijos` ni `cantidadDeAños`.
- **Las siglas se escriben como palabras:** `userId`, `XmlParser`, no `userID` ni `XMLParser`.
- **Atributos y métodos tienen al menos dos caracteres, y el segundo no puede ser mayúscula:** `x` y `eMail` dan error; `coordenadaX` y `email`, no.
- **Las variables locales y los parámetros pueden ser de una letra** (`i`, `x`), aunque casi siempre conviene un nombre descriptivo.

Si Checkstyle te marcó un error de nombres, estas páginas lo explican en detalle:
- [Atributos (MemberName)](checkstyle-MemberNameCheck)
- [Métodos (MethodName)](checkstyle-MethodNameCheck)
- [Parámetros (ParameterName)](checkstyle-ParameterNameCheck)
- [Variables locales (LocalVariableName)](checkstyle-LocalVariableNameCheck)
- [Siglas (AbbreviationAsWordInName)](checkstyle-AbbreviationAsWordInNameCheck)

## Más info
Para profundizar en por qué importan las convenciones, y en sus límites, leé [Las convenciones de nombres](https://sipofcode.com/post/conventions.html), en sipofcode.
