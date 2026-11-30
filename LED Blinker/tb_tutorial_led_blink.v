`timescale 1ns / 1ps

module tb_tutorial_led_blink;

    reg r_clock = 0;
    reg r_enable = 0;
    reg r_switch_1 = 0;
    reg r_switch_2 = 0;
    wire w_led_drive;

    tutorial_led_blink uut (
        .i_clock(r_clock),
        .i_enable(r_enable),
        .i_switch_1(r_switch_1),
        .i_switch_2(r_switch_2),
        .o_led_drive(w_led_drive)
    );

    // RELOJ DE 25 kHz: Período de 40,000 ns (toggle cada 20,000 ns)
    always #20000 r_clock = ~r_clock;

    initial begin
        $dumpfile("ondas.vcd");
        $dumpvars(0, tb_tutorial_led_blink);

        #100;
        r_enable = 1;          
        
        // 100 Hz
        r_switch_1 = 0; r_switch_2 = 0; 
        #5000000; // 5 ms
        
        // 10 Hz
        r_switch_1 = 1; r_switch_2 = 0; 
        #5000000; // 5 ms
        
        // 50 Hz
        r_switch_1 = 0; r_switch_2 = 1; 
        #5000000; // 5 ms
        
        // 1 Hz (Le damos 600,000,000 ns = 0.6 segundos reales para ver el cambio de estado)
        r_switch_1 = 1; r_switch_2 = 1; 
        #600000000; 
        
        $finish;
    end

endmodule
