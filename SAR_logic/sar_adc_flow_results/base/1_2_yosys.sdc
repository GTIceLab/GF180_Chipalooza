# ============================================================
# OpenROAD / GF180 Timing Constraints
# ============================================================


# ------------------------------------------------------------
# 1. DESIGN
# ------------------------------------------------------------

# Must match DESIGN_NAME in config.mk
current_design sar_adc


# ------------------------------------------------------------
# 2. PRIMARY CLOCK
# ------------------------------------------------------------

# Name used internally for the clock
set CLK_NAME core_clock

# Name of the actual RTL input port
set CLK_PORT clk

# Clock period in ns
#
# Examples:
#
#   20 ns ->  50 MHz
#   10 ns -> 100 MHz
#    5 ns -> 200 MHz
#
set CLK_PERIOD 5


# Create the clock
create_clock \
    -name $CLK_NAME \
    -period $CLK_PERIOD \
    [get_ports $CLK_PORT]


# ------------------------------------------------------------
# 3. CLOCK UNCERTAINTY
# ------------------------------------------------------------

# Models some uncertainty in clock arrival.
#
# For an initial learning design, 0.1 ns is a reasonable
# illustrative constraint. Choose this based on your actual
# design requirements for serious work.
#
set_clock_uncertainty 0.1 [get_clocks $CLK_NAME]


# ------------------------------------------------------------
# 4. INPUT DELAYS
# ------------------------------------------------------------

# Inputs other than the clock.
#
# This says external circuitry may consume 2 ns of our
# clock period before input data reaches this block.
#
set NON_CLOCK_INPUTS \
    [lsearch -inline -all -not -exact \
        [all_inputs] \
        [get_ports $CLK_PORT]]

set_input_delay \
    -clock $CLK_NAME \
    2.0 \
    $NON_CLOCK_INPUTS


# ------------------------------------------------------------
# 5. OUTPUT DELAYS
# ------------------------------------------------------------

# Reserve 2 ns for external circuitry after signals leave
# this block.
#
set_output_delay \
    -clock $CLK_NAME \
    2.0 \
    [all_outputs]


# ------------------------------------------------------------
# 6. OPTIONAL CONSTRAINTS
# ------------------------------------------------------------

# Don't add these blindly.
#
# Examples you may eventually need:
#
# set_false_path ...
# set_multicycle_path ...
# create_generated_clock ...
# set_max_delay ...
# set_min_delay ...
#
# These depend on the architecture of the particular design.