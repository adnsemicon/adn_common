# ADN Common Modules

This Repo is a collection of common modules used in ADN designs. The modules are written in SystemVerilog and are intended to be used as building blocks for larger designs.

<span style="font-size: 1.3em; font-weight: bold;">
  <a href="document/pmi/PMI_Protocol_Specification.md">PMI Protocol Specification</a>
</span>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@900&display=swap" rel="stylesheet">

<div style="display: flex; gap: 16px; font-family: Roboto, monospace; font-size: 1.5em; font-weight: 900; text-decoration: none;">
  <a href="./.github/SV_CODING_STD.md" style="color: #5eb624;"><u>Coding & Commenting Guidelines</u></a>
  <a href="./.github/testbench.md" style="color: #00ccff;"><u>Testbench Guideline</u></a>
</div>

## SOURCE
[`adn_common_address_decoder`](document/source/adn_common_address_decoder.md)
[`adn_common_bin_to_gray`](document/source/adn_common_bin_to_gray.md)
[`adn_common_cdc_fifo`](document/source/adn_common_cdc_fifo.md)
[`adn_common_decoder`](document/source/adn_common_decoder.md)
[`adn_common_dual_port_bram`](document/source/adn_common_dual_port_bram.md)
[`adn_common_dual_port_ram`](document/source/adn_common_dual_port_ram.md)
[`adn_common_edge_detect`](document/source/adn_common_edge_detect.md)
[`adn_common_encoder`](document/source/adn_common_encoder.md)
[`adn_common_fifo`](document/source/adn_common_fifo.md)
[`adn_common_fixed_priority_arbiter`](document/source/adn_common_fixed_priority_arbiter.md)
[`adn_common_gray_to_bin`](document/source/adn_common_gray_to_bin.md)
[`adn_common_hs_combiner`](document/source/adn_common_hs_combiner.md)
[`adn_common_hs_counter`](document/source/adn_common_hs_counter.md)
[`adn_common_jk_ff`](document/source/adn_common_jk_ff.md)
[`adn_common_parity_generator`](document/source/adn_common_parity_generator.md)
[`adn_common_pipeline_join`](document/source/adn_common_pipeline_join.md)
[`adn_common_pipeline`](document/source/adn_common_pipeline.md)
[`adn_common_pipeline_multi_stage`](document/source/adn_common_pipeline_multi_stage.md)
[`adn_common_pipeline_split`](document/source/adn_common_pipeline_split.md)
[`adn_common_pmi_mem`](document/source/adn_common_pmi_mem.md)
[`adn_common_pmi_width_converter_down`](document/source/adn_common_pmi_width_converter_down.md)
[`adn_common_pmi_width_converter_top`](document/source/adn_common_pmi_width_converter_top.md)
[`adn_common_pmi_width_converter_up`](document/source/adn_common_pmi_width_converter_up.md)
[`adn_common_priority_encoder`](document/source/adn_common_priority_encoder.md)
[`adn_common_range_checker`](document/source/adn_common_range_checker.md)
[`adn_common_ring_counter`](document/source/adn_common_ring_counter.md)
[`adn_common_rotating_xbar`](document/source/adn_common_rotating_xbar.md)
[`adn_common_round_robin_arbiter`](document/source/adn_common_round_robin_arbiter.md)
[`adn_common_synchronizer`](document/source/adn_common_synchronizer.md)
[`adn_common_xbar`](document/source/adn_common_xbar.md)


## ASSERTION
[`adn_common_pipeline_assertion`](document/assertion/adn_common_pipeline_assertion.md)
[`adn_common_pipeline_join_assertion`](document/assertion/adn_common_pipeline_join_assertion.md)
[`adn_common_pipeline_split_assertion`](document/assertion/adn_common_pipeline_split_assertion.md)
[`adn_common_valid_ready_checker`](document/assertion/adn_common_valid_ready_checker.md)


## INTERFACE
[`adn_common_clock_reset_if`](document/interface/adn_common_clock_reset_if.md)
[`adn_common_pmi_if`](document/interface/adn_common_pmi_if.md)


## INCLUDE
[`adn_common_pmi/assign.svh`](document/include/adn_common_pmi/assign.md)
[`adn_common_pmi/typedef.svh`](document/include/adn_common_pmi/typedef.md)
[`adn_common_synth_directives.svh`](document/include/adn_common_synth_directives.md)


