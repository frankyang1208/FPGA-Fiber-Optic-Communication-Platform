module HeaderAndMessageReceiver (
    input wire clk,
    input wire reset,
    input wire data_in,
    output wire [63:0] message_data,
    output wire message_received
);

    // States for the state machine
localparam
        IDLE              =  3'b000,
        HEADER_START      =  3'b001,
        HEADER_RECEIVED   =  3'b010,
        MESSAGE_RECEIVING = 3'b011,
        MESSAGE_RECEIVED  =  3'b100;

   reg [2:0] state;
   reg [2:0] next_state; 

    // Register to hold received data
    reg [99:0] received_data;

    // Counter to keep track of header bits received
    reg [3:0] header_counter;

    // Counter to keep track of message bits received
    reg [6:0] message_counter;

    // Header constant
    parameter HEADER_VALUE = 32'h7cd215d8;

    // Message length constant
    parameter MESSAGE_LENGTH = 100;

    // Output signals
    //wire [63:0] message_data;
    //wire message_received;

    // Default assignments
    assign message_received = (state == MESSAGE_RECEIVED);
    assign message_data = received_data[MESSAGE_LENGTH - 1:32];

    // State machine
    always_ff @(posedge clk or posedge reset) begin
        if (reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @(posedge clk) begin
        if (reset) begin
            header_counter <= 4'b0;
            message_counter <= 7'b0;
        end else if (state == HEADER_START || state == HEADER_RECEIVED)
            header_counter <= header_counter + 1'b1;
        else if (state == MESSAGE_RECEIVING || state == MESSAGE_RECEIVED)
            message_counter <= message_counter + 1'b1;
    end

    always @(posedge clk) begin
        if (reset)
            received_data <= 100'b0;
        else if (state == HEADER_RECEIVED || state == MESSAGE_RECEIVING || state == MESSAGE_RECEIVED)
            received_data <= {received_data[98:0], data_in};
    end

    // Next state logic
    always(*) begin
        case (state)
            IDLE:
                if (data_in)
                    next_state = HEADER_START;
                else
                    next_state = IDLE;
            HEADER_START:
                if (header_counter == 4'b0000)
                    next_state = HEADER_RECEIVED;
                else if (received_data[31:0] == HEADER_VALUE)
                    next_state = HEADER_RECEIVED;
                else if (!data_in)
                    next_state = IDLE;
                else
                    next_state = HEADER_START;
            HEADER_RECEIVED:
                if (header_counter == 4'b1111)
                    next_state = MESSAGE_RECEIVING;
                else if (!data_in)
                    next_state = IDLE;
                else
                    next_state = HEADER_RECEIVED;
            MESSAGE_RECEIVING:
                if (message_counter == MESSAGE_LENGTH - 32)
                    next_state = MESSAGE_RECEIVED;
                else if (!data_in)
                    next_state = IDLE;
                else
                    next_state = MESSAGE_RECEIVING;
            MESSAGE_RECEIVED:
                next_state = IDLE;
            default:
                next_state = IDLE;
        endcase
    end

endmodule
