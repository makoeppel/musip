const setup = "musip"; // Options available: "musip" and "pioneer"

const setups = {
    musip: {
	//Paths:
	online_dir: "/home/musip/musip/online/",   // MIDAS experiment dir, mhttpd serves userfiles/ from here
	mask_dir: "userfiles/maskfiles/",           // relative to online_dir
	analyzer_mask_dir: "/home/musip/musip/online/maskfiles_analyzer", // TODO: confirm if correct pth when analyzer is running (empty: run-mask row hidden)
	mask_sets: {                                // sub-dirs of mask_dir used by the "mask copy" buttons (unlisted: row hidden)
	    SelEdgeMask: "edge_masks",
	    SelEmptyMask: "empty_masks",
	    SelBackup: "backup_masks"
	},
	mask_script: "masking_pioneer_2.py",
        features: ["keithley", "cooling"],
	n_quads: 6,
	//Titles:
	lv_supply_0_title: "LV SUPPLY 0: FEB & MuTrig",
	lv_supply_1_title: "LV SUPPLY 1: Quads & HV Box",
	hv_supply_title: "HV Box & Keithely HV supplies",
	//Channels:
	node_hv0_def: 0,
	//node_hv1_def: 2,
	node_hv_max: 2,
	channel_hv0_def: 2,
	//channel_hv1_def: 3,
	channel_hv0_name: "MSCB382 - Layer 1,2,3,5",
        //channel_hv1_name: "MSCB382 - none",
        keithley0_title: "Keithley A",
        keithley0_desc: "Layer 0",
        keithley1_title: "Keithley B",
        keithley1_desc: "Layer 4",
        hvBox_supplyChannel: "/Equipment/LVSUPPLY1/Variables/State[3]",
        hvBox_supplyChannelSet: "/Equipment/LVSUPPLY1/Variables/Set State[3]"
    },

    pioneer: {
	//Paths:
	online_dir: "/home/pinky/online/",
	mask_dir: "userfiles/maskfiles/",
	analyzer_mask_dir: "/home/pinky/bt2026/musip/output/maskfiles_analyzer",
	mask_sets: {
	    SelEdgeMask: "edge_masks",
	    SelEmptyMask: "empty_masks",
	    SelBackup: "backup_pie5_2026",
	    SelCornerChip0: "chip0_corner"
	},
	mask_script: "masking_pioneer_2.py",
        features: ["keins"],
	n_quads: 2,
	//Titles:
	lv_supply_0_title: "LV SUPPLY 0: FEBs",
	lv_supply_1_title: "LV SUPPLY 1 Quads and HV Box",
	hv_supply_title: "HV Box",
        //Channels:
        node_hv0_def: 1,
        node_hv1_def: 1,
	node_hv_max: 1,
        channel_hv0_def: 0,
        channel_hv1_def: 1,
        channel_hv0_name: "",
        channel_hv1_name: "",
        keithley0_title: "Keithley A",
        keithley0_desc: "",
        keithley1_title: "Keithley B",
        keithley1_desc: "",
	hvBox_supplyChannel: "/Equipment/LVSUPPLY1/Variables/State[2]",   
	hvBox_supplyChannelSet: "/Equipment/LVSUPPLY1/Variables/Set State[2]"
    }
};

const cfg = setups[setup];

