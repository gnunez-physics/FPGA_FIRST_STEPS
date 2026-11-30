`timescale 1ns/1ps

module tb_shift_register_example;

    // 1. Declaramos registro para la señal de entrada de reloj
    reg i_clock;
    
    // 2. Declaramos cable para el bus de salida de los LEDs
    wire [3:0] o_led;

    // 3. Instanciamos tu módulo principal ("UUT" = Unit Under Test)
    shift_register_example uut (
        .i_clock(i_clock),
        .o_led(o_led)
    );

    // Generador de Reloj: Inicia en 0 y cambia cada 5ns (período de 10ns)
    initial begin
        i_clock = 0;
        forever #5 i_clock = ~i_clock; 
    end

    // 4. Bloque de estímulos temporales y control de simulación
    initial begin
        // Instrucciones para exportar las ondas al archivo de simulación
        $dumpfile("ondas.vcd");
        $dumpvars(0, tb_shift_register_example);

        // Dejamos correr la simulación durante 60ns para ver varios ciclos de desplazamiento
        #60;
        
        $finish; // Termina la ejecución de la simulación
    end

endmodule
