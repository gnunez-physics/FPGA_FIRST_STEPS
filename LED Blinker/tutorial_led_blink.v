module tutorial_led_blink 
  (
   input wire i_clock,
   input wire i_enable,
   input wire i_switch_1,
   input wire i_switch_2,
   output wire o_led_drive
   );
 
  // Fórmulas para reloj de entrada de 25 kHz:
  parameter c_CNT_100HZ = 125;
  parameter c_CNT_50HZ  = 250;
  parameter c_CNT_10HZ  = 1250;
  parameter c_CNT_1HZ   = 12500;
 
  // Contadores de 32 bits
  reg [31:0] r_CNT_100HZ = 0;
  reg [31:0] r_CNT_50HZ  = 0;
  reg [31:0] r_CNT_10HZ  = 0;
  reg [31:0] r_CNT_1HZ   = 0;
   
  // Señales de toggle
  reg        r_TOGGLE_100HZ = 1'b0;
  reg        r_TOGGLE_50HZ  = 1'b0;
  reg        r_TOGGLE_10HZ  = 1'b0;
  reg        r_TOGGLE_1HZ   = 1'b0;
   
  reg        r_LED_SELECT = 1'b0;
   
  // 1. Contador para 100 Hz
  always @ (posedge i_clock)
    begin
      if (r_CNT_100HZ == c_CNT_100HZ-1)
        begin         
          r_TOGGLE_100HZ <= !r_TOGGLE_100HZ;
          r_CNT_100HZ    <= 0;
        end
      else
        r_CNT_100HZ <= r_CNT_100HZ + 1;
    end
   
  // 2. Contador para 50 Hz
  always @ (posedge i_clock)
    begin
      if (r_CNT_50HZ == c_CNT_50HZ-1)
        begin         
          r_TOGGLE_50HZ <= !r_TOGGLE_50HZ;
          r_CNT_50HZ    <= 0;
        end
      else
        r_CNT_50HZ <= r_CNT_50HZ + 1;
    end
 
  // 3. Contador para 10 Hz
  always @ (posedge i_clock)
    begin
      if (r_CNT_10HZ == c_CNT_10HZ-1)
        begin         
          r_TOGGLE_10HZ <= !r_TOGGLE_10HZ;
          r_CNT_10HZ    <= 0;
        end
      else
        r_CNT_10HZ <= r_CNT_10HZ + 1;
    end
   
  // 4. Contador para 1 Hz (¡Ahora sí, un segundo real con reloj de 25 kHz!)
  always @ (posedge i_clock)
    begin
      if (r_CNT_1HZ == c_CNT_1HZ-1)
        begin         
          r_TOGGLE_1HZ <= !r_TOGGLE_1HZ;
          r_CNT_1HZ    <= 0;
        end
      else
        r_CNT_1HZr_CNT_1HZ <= r_CNT_1HZ + 1; // Corregido abajo en el bloque limpio
    end

  // (Bloque limpio de 1 Hz)
  always @ (posedge i_clock)
    begin
      if (r_CNT_1HZ == c_CNT_1HZ-1)
        begin         
          r_TOGGLE_1HZ <= !r_TOGGLE_1HZ;
          r_CNT_1HZ    <= 0;
        end
      else
        r_CNT_1HZ <= r_CNT_1HZ + 1;
    end
 
  // Multiplexor por switches
  always @ (*)
  begin
    case ({i_switch_2, i_switch_1}) 
      2'b11 : r_LED_SELECT = r_TOGGLE_1HZ;
      2'b10 : r_LED_SELECT = r_TOGGLE_10HZ;
      2'b01 : r_LED_SELECT = r_TOGGLE_50HZ;
      2'b00 : r_LED_SELECT = r_TOGGLE_100HZ;
      default : r_LED_SELECT = r_TOGGLE_100HZ;
    endcase     
  end
 
  assign o_led_drive = r_LED_SELECT & i_enable;

endmodule
