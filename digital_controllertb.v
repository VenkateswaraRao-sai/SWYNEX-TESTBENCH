module tb;
reg reset,enable,a,b;
wire out;

initial begin
$monitor("reset=%b,enable=%b,a=%b,b=%b,out=%b",reset,enable,a,b,out);
// T01 (expected_output=0)
reset=0;enable=0;a=0;b=0;#10;
// T02 (expected_output=0)
reset=0;enable=0;a=0;b=1;#10;
// T03 (expected_output=0)
reset=0;enable=0;a=1;b=0;#10;
// T04 (expected_output=0)
reset=0;enable=0;a=1;b=1;#10;
// T05 (expected_output=0)
reset=0;enable=1;a=0;b=0;#10;
// T06 (expected_output=0)
reset=0;enable=1;a=0;b=1;#10;
// T07 (expected_output=0)
reset=0;enable=1;a=1;b=0;#10;
// T08 (expected_output=1)
reset=0;enable=1;a=1;b=1;#10;
// T09 (expected_output=0)
reset=1;enable=0;a=0;b=0;#10;
// T10 (expected_output=0)
reset=1;enable=0;a=0;b=1;#10;
// T11 (expected_output=0)
reset=1;enable=0;a=1;b=0;#10;
// T12 (expected_output=0)
reset=1;enable=0;a=1;b=1;#10;
// T13 (expected_output=0)
reset=1;enable=1;a=0;b=0;#10;
// T14 (expected_output=0)
reset=1;enable=1;a=0;b=1;#10;
// T15 (expected_output=0)
reset=1;enable=1;a=1;b=0;#10;
// T16 (expected_output=0)
reset=1;enable=1;a=1;b=1;#10;
end


project a1(.*);
endmodule
