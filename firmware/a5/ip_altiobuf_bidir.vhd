-- megafunction wizard: %ALTIOBUF%
-- GENERATION: STANDARD
-- VERSION: WM1.0
-- MODULE: altiobuf_bidir

-- [AK] TODO: generate from ip_altiobuf_bidir.vhd.qmegawiz (use xvfb)

LIBRARY arriav;
USE arriav.all;

--synthesis_resources = arriav_io_ibuf 1 arriav_io_obuf 1
LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY ip_altiobuf_bidir_iobuf_bidir_nho IS
PORT (
	datain	:	IN STD_LOGIC_VECTOR (0 DOWNTO 0);
	dataio	:	INOUT STD_LOGIC_VECTOR (0 DOWNTO 0);
	dataout	:	OUT STD_LOGIC_VECTOR (0 DOWNTO 0);
	oe	:	IN STD_LOGIC_VECTOR (0 DOWNTO 0)
);
END ip_altiobuf_bidir_iobuf_bidir_nho;

ARCHITECTURE RTL OF ip_altiobuf_bidir_iobuf_bidir_nho IS

	SIGNAL wire_ibufa_o	:	STD_LOGIC;
	SIGNAL wire_obufa_o	:	STD_LOGIC;

	COMPONENT arriav_io_ibuf
	GENERIC (
		bus_hold	:	STRING := "false";
		differential_mode	:	STRING := "false";
		simulate_z_as	:	STRING := "z";
		lpm_type	:	STRING := "arriav_io_ibuf"
	);
	PORT (
	dynamicterminationcontrol	:	IN STD_LOGIC := '0';
		i	:	IN STD_LOGIC := '0';
		ibar	:	IN STD_LOGIC := '0';
		o	:	OUT STD_LOGIC
	);
	END COMPONENT;

	COMPONENT arriav_io_obuf
	GENERIC (
		bus_hold	:	STRING := "false";
		open_drain_output	:	STRING := "false";
		shift_series_termination_control	:	STRING := "false";
		lpm_type	:	STRING := "arriav_io_obuf"
	);
	PORT (
		dynamicterminationcontrol	:	IN STD_LOGIC := '0';
		i	:	IN STD_LOGIC := '0';
		o	:	OUT STD_LOGIC;
		obar	:	OUT STD_LOGIC;
		oe	:	IN STD_LOGIC := '1';
		parallelterminationcontrol	:	IN STD_LOGIC_VECTOR(15 DOWNTO 0) := (OTHERS => '0');
		seriesterminationcontrol	:	IN STD_LOGIC_VECTOR(15 DOWNTO 0) := (OTHERS => '0')
	);
	END COMPONENT;

BEGIN

	dataio(0) <= wire_obufa_o;
	dataout(0) <= wire_ibufa_o;

	ibufa : arriav_io_ibuf
	GENERIC MAP (
		bus_hold => "false",
		differential_mode => "false"
	)
	PORT MAP (
		i => dataio(0),
		o => wire_ibufa_o
	);

	obufa : arriav_io_obuf
	GENERIC MAP (
		bus_hold => "false",
		open_drain_output => "false"
	)
	PORT MAP (
		i => datain(0),
		o => wire_obufa_o,
		oe => oe(0)
	);

END RTL; --ip_altiobuf_bidir_iobuf_bidir_nho
--VALID FILE

LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY ip_altiobuf_bidir IS
PORT (
	datain		: IN STD_LOGIC_VECTOR (0 DOWNTO 0);
	oe		: IN STD_LOGIC_VECTOR (0 DOWNTO 0);
	dataio		: INOUT STD_LOGIC_VECTOR (0 DOWNTO 0);
	dataout		: OUT STD_LOGIC_VECTOR (0 DOWNTO 0)
);
END ip_altiobuf_bidir;

ARCHITECTURE RTL OF ip_altiobuf_bidir IS

	SIGNAL sub_wire0	: STD_LOGIC_VECTOR (0 DOWNTO 0);

	COMPONENT ip_altiobuf_bidir_iobuf_bidir_nho
	PORT (
			datain	: IN STD_LOGIC_VECTOR (0 DOWNTO 0);
			oe	: IN STD_LOGIC_VECTOR (0 DOWNTO 0);
			dataout	: OUT STD_LOGIC_VECTOR (0 DOWNTO 0);
			dataio	: INOUT STD_LOGIC_VECTOR (0 DOWNTO 0)
	);
	END COMPONENT;

BEGIN

	dataout <= sub_wire0(0 DOWNTO 0);

	ip_altiobuf_bidir_iobuf_bidir_nho_component : ip_altiobuf_bidir_iobuf_bidir_nho
	PORT MAP (
		datain => datain,
		oe => oe,
		dataout => sub_wire0,
		dataio => dataio
	);

END RTL;

-- ============================================================
-- CNX file retrieval info
-- ============================================================
-- Retrieval info: PRIVATE: INTENDED_DEVICE_FAMILY STRING "Arria V"
-- Retrieval info: CONSTANT: number_of_channels NUMERIC "1"
-- Retrieval info: USED_PORT: datain
-- Retrieval info: USED_PORT: dataio
-- Retrieval info: USED_PORT: dataout
-- Retrieval info: USED_PORT: oe
-- Retrieval info: GEN_FILE: TYPE_NORMAL ip_altiobuf_bidir.vhd TRUE
