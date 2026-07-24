

class udp_sequence extends uvm_sequence #(udp_tx);
udp_tx   req;
`uvm_object_utils(udp_sequence)
//------------------------FUNCTION CONSTRUCT---------------------
function new(string name="udp_sequence");
super.new(name);
endfunction
//---------------
virtual task body();
req=udp_tx::type_id::create("req");
`uvm_do_with(req,{req.hdr_valid==1;
				req.hdr_src_ip==10;
				req.hdr_src_mac==15;
				req.hdr_dst_mac==20;
				req.hdr_srv_udp_port==25;
				req.hdr_dst_udp_port==30;
				req.hdr_dst_ip==20;
				req.hdr_pl_len==40;
				req.hdr_pl_chksm==45;
				req.hdr_pl_chksm_bp==50;
				req.hdr_ipv6_ipv4_sel==55;})
`uvm_do_with(req,{req.hdr_valid==0;
				req.hdr_src_ip==12;
				req.hdr_src_mac==17;
				req.hdr_dst_mac==22;
				req.hdr_srv_udp_port==27;
				req.hdr_dst_udp_port==32;
				req.hdr_dst_ip==22;
				req.hdr_pl_len==42;
				req.hdr_pl_chksm==47;
				req.hdr_pl_chksm_bp==52;
				req.hdr_ipv6_ipv4_sel==5;})
endtask
endclass
