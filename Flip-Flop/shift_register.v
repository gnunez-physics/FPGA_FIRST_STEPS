module shift_register_example (
    input wire i_clock,        // El pin físico conectado al cristal de cuarzo de la placa
    output wire [3:0] o_led    // 4 LEDs físicos de salida para ver el estado de cada registro
);

    // Declaración de los registros (los 4 Flip-Flops en cadena) con sus valores iniciales
    reg test1 = 1'b1;
    reg test2 = 1'b0;
    reg test3 = 1'b0;
    reg test4 = 1'b0;

    // El bloque secuencial que se ejecuta estrictamente en cada flanco de subida del reloj
    always @ (posedge i_clock)
    begin
        test2 <= test1;
        test3 <= test2;
        test4 <= test3;
    end

    // Agrupamos los 4 registros y los mandamos a los LEDs de la placa para ver el desplazamiento visualmente
    assign o_led = {test4, test3, test2, test1};

endmodule
