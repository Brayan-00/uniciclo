# Descripción
Se desarrolla un procesador uniciclo basado en `rv32i`, tomando como guía la documentación del libro *Computer Organization and Design: The Hardware Software Interface, RISC-V edition*. Este se desarrolla haciendo uso del lenguaje de descripción de hardware System Verilog.

El procesador debe ser capaz de ejecutar las siguientes instrucciones:

1. Tipo R: 
```asm
add, sub, xor, or, and, sll, srl, sra, slt
```
2. Tipo I:
    * No requieren acceso a memoria:
    ```asm
    addi, xori, ori, andi, slli, srli, srai, slti, sltui, jalr
    ```
    * Requieren acceso a memoria:
    ```asm
    lw
    ```
3. Tipo S:
```asm
sw
```
4. Tipo B:
```asm
beq, bne, blt, bge
```
5. Tipo J: 
```asm
jal
```


## Bloques internos del procesador
El procesador está compuesto por una serie de componentes que trabajando en conjunto permiten tomar instrucciones y computarlas.

![Diagrama del procesador uniciclo RV32I](./figs/Uniciclo.png)

### PC
Es un registro que almacena la dirección en la memoria de instrucciones donde se almacena la siguiente instrucción por ejecutar
### Memoria de Instrucciones
Esta memoria contiene el programa(conjunto de instrucciones) en formato hexadecimal.
### Memoria de Registros
Esta memoria contiene los registros en los cuales se almacenan los datos por computar. Obtiene estos datos de las instrucciones y las hace disponibles a la ALU.
### ALU 
La Unidad Aritmética Lógica toma dos datos y los opera. El tipo de operación que realiza es determinado en la sección de control y se le comunica mediante el bloque ALU Control
### Memoria de datos
Esta memoria almacena los datos de interés del programa. Permite tanto la lectura como la escritura de datos.

### Generador de inmediatos 
Este bloque tiene como objetivo ajustar el tamaño de datos que van a ser operados por la ALU considerando su signo. No es necesario utilizarlo siempre por lo que depende del control si la ALU puede utilizar este valor. 

### Control
Esta sección se encarga de controlar el funcionamiento de los demás componentes, y lo hace interpretando la instrucción.

De la instrucción extrae el *opcode* que permite identificar el tipo de instrucción, *funct3* permite identificar la instrucción específica, y finalmente *funct7* cuando es aplicable permite reconocer más específicamente lo que la instrucción requiere que sea ejecutado.

#### Control 
A continuación se resumen las señales de control según el tipo de instrucción que será ejecutada.
##### Tipo R
```
Branch = 0;
MemRead = 0;
MemtoReg = 0;
ALUOp = 10;
MemWrite = 0;
ALUSrc = 0;
RegWrite = 1;
```
##### Tipo I sin acceso a memoria
```
Branch = 0;
MemRead = 0;
MemtoReg = 0;
ALUOp = 10;
MemWrite = 0;
ALUSrc = 1;
RegWrite = 1;
```
##### Tipo I con acceso a memoria
```
Branch = 0;
MemRead = 1;
MemtoReg = 1;
ALUOp = 00;
MemWrite = 0;
ALUSrc = 1;
RegWrite = 1;
```
##### Tipo S
```
Branch = 0;
MemRead = 0;
MemtoReg = 0;
ALUOp = 00;
MemWrite = 1;
ALUSrc = 1;
RegWrite = 0;
```
##### Tipo B
```
Branch = 1;
MemRead = 0;
MemtoReg = 0;
ALUOp = 01;
MemWrite = 0;
ALUSrc = 0;
RegWrite = 0;
```
##### Tipo J
```
Branch = 0;
MemRead = 0;
MemtoReg = 0;
ALUOp = 11;
MemWrite = 0;
ALUSrc = 1;
RegWrite = 1;
```

#### ALU Control

|Tipo| Instrucción | ALUOp | ALUControl |
| :--:| :--: | :--: | :--: |
|R|    add    | 10  |   0000   |
|R|    sub    | 10  |   0001   |
|R|    xor    | 10  |   0100   |
|R|    or    | 10  |   0011   |
|R|    and    | 10  |  0010    |
|R|    sll    | 10  |  0101    |
|R|    srl    | 10  |  0110    |
|R|sra|10|0111|
|R|slt|10|1000|
|I|addi|10|0000|
|I|xori|10|0100|
|I|ori|10|0011|
|I|andi|10|0010|
|I|slli|10|0101|
|I|srli|10|0110|
|I|srai|10|0111|
|I|slti|10|1000|
|I|lw|00||
|I|jalr|11||


### Mux

### Sumador