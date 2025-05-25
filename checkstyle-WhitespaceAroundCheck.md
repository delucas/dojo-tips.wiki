Si te apareció este error, significa que falta (o sobra) un espacio en blanco alrededor de algún operador o símbolo en tu código.

Los espacios en blanco no solo mejoran la apariencia del código, sino que facilitan la lectura y comprensión rápida. Cuando todo está pegado, el código se ve apretado y cuesta entender qué parte es qué. Por eso, las reglas de estilo exigen espacios en ciertos lugares clave, para que el código tenga una estructura visual clara.

## 🔍 ¿Qué es el espacio en blanco "alrededor"?
Son los espacios que deben haber antes y después de operadores como =, +, -, ==, &&, ||, y símbolos como , (coma), ; (punto y coma), entre otros.

Por ejemplo, el espacio alrededor del operador + es este:
```java
int suma = a + b;  // espacios antes y después del '+'
```

## 💥 ¿Qué hice mal?
Este error aparece cuando escribís algo así:
```java
int suma=a+b;       // ❌ sin espacios alrededor de '=' y '+'
if(a==b){          // ❌ sin espacios alrededor de '=='
  System.out.println("Iguales");
}
```

✔️ En cambio, lo correcto es:
```java
int suma = a + b;
if (a == b) {
  System.out.println("Iguales");
}
```

## 🧠 ¿Dónde se aplican estas reglas?
- Operadores aritméticos: +, -, *, /, %
- Operadores de asignación: =, +=, -=, etc.
- Operadores lógicos y relacionales: ==, !=, <, >, <=, >=, &&, ||
- Después de comas , en listas de parámetros o variables
- Después de punto y coma ; en ciertas configuraciones
- Alrededor de operadores ternarios ? y :

## ✅ ¿Cómo evito este error?
- Poné siempre un espacio antes y después de los operadores y símbolos mencionados.
- No pongas espacios innecesarios dentro de los paréntesis o entre palabras que no lo requieran.
- Usá el formateador automático del IDE, que suele corregir estos espacios.

## 👍 Buenos ejemplos:
```java
int resultado = a + b;
if (x != y && y > 0) {
    System.out.println("Condición cumplida");
}
lista.add(valor1, valor2);
```

## 👎 Malos ejemplos:
```java
int resultado=a+b;
if(x!=y&&y>0){
    System.out.println("Condición cumplida");
}
lista.add(valor1,valor2);
```

💡 Tip: Estos detalles de espacios parecen mínimos, pero hacen que el código sea mucho más legible y profesional.