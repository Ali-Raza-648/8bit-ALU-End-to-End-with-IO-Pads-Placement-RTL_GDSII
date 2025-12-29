if {![namespace exists ::IMEX]} { namespace eval ::IMEX {} }
set ::IMEX::dataVar [file dirname [file normalize [info script]]]
set ::IMEX::libVar ${::IMEX::dataVar}/libs

create_library_set -name WC_LIBSET\
   -timing\
    [list ${::IMEX::libVar}/mmmc/tcbn65lpwc.lib\
    ${::IMEX::libVar}/mmmc/tpzn65lpgv2od3wc.lib]
create_library_set -name TC_LIBSET\
   -timing\
    [list ${::IMEX::libVar}/mmmc/tcbn65lptc.lib\
    ${::IMEX::libVar}/mmmc/tpzn65lpgv2od3tc.lib]
create_library_set -name BC_LIBSET\
   -timing\
    [list ${::IMEX::libVar}/mmmc/tcbn65lpbc.lib\
    ${::IMEX::libVar}/mmmc/tpzn65lpgv2od3bc.lib]
create_timing_condition -name WC\
   -library_sets [list WC_LIBSET]
create_timing_condition -name TC\
   -library_sets [list TC_LIBSET]
create_timing_condition -name BC\
   -library_sets [list BC_LIBSET]
create_rc_corner -name RC_WC\
   -cap_table ${::IMEX::libVar}/mmmc/cln65lp_1p09m+alrdl_top2_rcworst.captable\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0
create_rc_corner -name RC_TC\
   -cap_table ${::IMEX::libVar}/mmmc/cln65lp_1p09m+alrdl_top2_typical.captable\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0
create_rc_corner -name RC_BC\
   -cap_table ${::IMEX::libVar}/mmmc/cln65lp_1p09m+alrdl_top2_rcbest.captable\
   -pre_route_res 1\
   -post_route_res 1\
   -pre_route_cap 1\
   -post_route_cap 1\
   -post_route_cross_cap 1\
   -pre_route_clock_res 0\
   -pre_route_clock_cap 0
create_delay_corner -name DC_BC\
   -timing_condition {BC}\
   -rc_corner RC_BC
create_delay_corner -name DC_WC\
   -timing_condition {WC}\
   -rc_corner RC_WC
create_delay_corner -name DC_TC\
   -timing_condition {TC}\
   -rc_corner RC_TC
create_constraint_mode -name constraints\
   -sdc_files\
    [list ${::IMEX::dataVar}/mmmc/modes/constraints/constraints.sdc]
create_analysis_view -name fast -constraint_mode constraints -delay_corner DC_BC -latency_file ${::IMEX::dataVar}/mmmc/views/fast/latency.sdc
create_analysis_view -name slow -constraint_mode constraints -delay_corner DC_WC -latency_file ${::IMEX::dataVar}/mmmc/views/slow/latency.sdc
set_analysis_view -setup [list slow] -hold [list fast]
