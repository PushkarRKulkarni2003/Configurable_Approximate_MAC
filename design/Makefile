sim:
	verilator --trace --binary conf_app_mac.v conf_app_mac_tb.v
	./obj_dir/Vconf_app_mac +trace
	gtkwave conf_app_mac.vcd

clean:
	rm -rf *.out *.vcd