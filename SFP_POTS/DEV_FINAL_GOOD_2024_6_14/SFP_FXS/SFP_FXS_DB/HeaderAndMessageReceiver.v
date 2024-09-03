module HeaderAndMessageReceiver (
    input wire clk,
    input wire reset,
    input wire data_in,
    output wire [63:0] message_data,
    output wire message_received,
	output reg tp
);

    // States for the state machine
 localparam
        IDLE             = 4'b0000,
        HEADER_START     = 4'b0001,
        HEADER_RECEIVED  = 4'b0010,
        MESSAGE_RECEIVING= 4'b0011,
        MESSAGE_RECEIVED = 4'b0100;
    

   reg [3:0] state, next_state;

    // Register to hold received data
    reg [99:0] received_data;

    // Counter to keep track of header bits received
    reg [4:0] header_counter;

    // Counter to keep track of message bits received
    reg [6:0] message_counter;

    // Header constant
    `define HEADER_VALUE = 32'h7cd215d8;

    // Message length constant
    `define MESSAGE_LENGTH = 100;

    // Output signals
    //wire [63:0] message_data;
    //wire message_received;

    // Default assignments
    assign message_received = (state == MESSAGE_RECEIVED);
    assign message_data = received_data[99:32];

    // State machine
    always @(posedge clk or negedge reset) begin
        if (!reset)
            state <= IDLE;
        else
            state <= next_state;
    end

    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            header_counter <= 4'b0;
            message_counter <= 7'b0;
        end 
		else if (state == HEADER_START || state == HEADER_RECEIVED)
            header_counter <= header_counter + 1'b1;
        else if (state == MESSAGE_RECEIVING || state == MESSAGE_RECEIVED)
            message_counter <= message_counter + 1'b1;
    end

    always @(posedge clk or negedge reset) begin
        if (!reset)
            received_data <= 100'b0;
        else if (state == HEADER_RECEIVED || state == MESSAGE_RECEIVING || state == MESSAGE_RECEIVED)
            received_data <= {received_data[98:0], data_in};
    end

    // Next state logic
    always @(*) begin
        case (state)
            IDLE:
                next_state = HEADER_START;
            HEADER_START:
                if (header_counter == 5'b00000)
                    next_state = HEADER_RECEIVED;
                else if (received_data[31:0] == 32'h7cd215d8) begin
                    next_state = HEADER_RECEIVED;
					tp = 1'b1;
				end
                else if (!data_in) begin
                    next_state = IDLE;
				end
                else
                    next_state = HEADER_START;
            HEADER_RECEIVED: begin
                if (header_counter == 5'b11111) begin
                    next_state = MESSAGE_RECEIVING;
					tp = 1'b0;	
				end
                else
                    next_state = HEADER_RECEIVED;
				
			end
            MESSAGE_RECEIVING: begin
                if (message_counter == 56)
                    next_state = MESSAGE_RECEIVED;
                else if (!data_in)
                    next_state = IDLE;
                else
                    next_state = MESSAGE_RECEIVING;
			end
            MESSAGE_RECEIVED:
                next_state = IDLE;
            default:
                next_state = IDLE;
        endcase
    end

endmodule
