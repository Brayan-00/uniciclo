# Proyecto 2: Implementación de un procesador uniciclo basado en `rv32i`
### EL3310 - Diseño de Sistemas Digitales
### Escuela de Ingeniería Electrónica
### Tecnológico de Costa Rica

<br/><br/>

### Preámbulo

Para el desarrollo de este proyecto 2, usted deberá guiarse por la documentación que se encuentra en el capítulo 2 y 4 del libro *Computer Organization and Design: The Hardware Software Interface, RISC-V edition*.

<br/><br>

## Procesador uniciclo basado en `rv32i`

Usted desarrollará un procesador uniciclo como el que muestra en la siguiente figura.

![Diagrama de bloques para el procesador uniciclo. Este diagrama de bloques no representa todas las conecciones necesarias para implementar todas las instrucciones deseadas](https://github.com/IE-EL3310/proy2-1S2025/blob/main/figs/diagram_unicycle.png?raw=true "Diagrama de bloques de un procesador multiciclo con pipeline basado en `rv32i`")

Usted deberá implementar las siguientes instrucciones del [_greencard_](https://tecdigital.tec.ac.cr/dotlrn/classes/E/EL4314/S-2-2024.CA.EL4314.1/file-storage/view/materiales%2Fgreencard.pdf):

```asm
lw
sw
sll, slli, srl, srli, sra, srai
add, addi, sub
xor, xori, or, ori, and, andi
beq, bne, blt, bge
slt, slti, sltu, sltui
jal, jalr
```

<br/><br>

## Programas de prueba
Deberá escribir al menos 2 programas, en lenguaje ensamblador, que le permitan estresar su diseño y asegurarse de que todas las instrucciones anteriores están debidamente soportadas. Dichos programas deberán tener algún sentido algorítmico y no ser simplemente una serie de instrucciones que no ejecutan algo con sentido.

**Importante**: Cada uno de los bloques funcionales a desarrollar deberá contar con un _testbench_ individual que servirá para validar el funcionamiento. Deberá contar con un _testbench_ con el que valide el funcionamiento total con sus programas de prueba. La implementación completa debe ser sintetizable, empleando Yosys y NanGate 15 nm como biblioteca de tecnología (*tech library*).

<br/><br>

## Evaluación
Este proyecto corto se evaluará con la siguiente rúbrica.


| Rubro | % | C | EP | D | NP |
|-------|---|---|----|---|----|
|Diagrama de bloques | 5 |   |  X  |   |    |
|Desarrollo de procesador | 55 | X  |    |   |    |
|Validación funcional del procesador con programas desarrollados  |30|   |  X  |  |    |
|Uso de repositorio |10| X  |    |   |    |

C: Completo,
EP: En progreso ($\times 0,8$),
D: Deficiente ($\times 0,5$),
NP: No presenta ($\times 0$)

_Nota_: El uso del repositorio implica que existan contribuciones de todos los miembros del equipo. El último _commit_ debe registrarse antes de las 11:59 pm del sábado 24 de mayo de 2025. Queda prohibida la utilización de código fuente que no haya sido escrito/desarrollado por el equipo de trabajo.


<br/><br>

## Cronograma propuesto
| Milestone | Fecha |
|-------|---|
| Lógica de PC (PC+4 y PC target) | 07.05.25 |
| Archivo de registros, ALU, control | 12.05.25 |
| Muxes, memoria de datos | 14.05.25 |
| Preparación de programas | 14.05.25 |
| Integración completa | 19.05.25 |
| Validación con programas | 21.05.25 |
