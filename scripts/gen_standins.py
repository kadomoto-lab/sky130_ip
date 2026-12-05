"""gen_standins: the behavioural stand-ins of sky130_ana_ip (<cell>_beh), for top-level simulations with substitute.

    upy ~/undine-projects/sky130_ip/scripts/gen_standins.py [cell ...]     (default: every stand-in)

Each stand-in is a schematic with the real cell's pins in the real symbol's order (so `substitute` accepts it) and a
copy of the real cell's symbol (so a consumer can also place it directly, and pkg check accepts it as an export), a few instances whose values an integrator may vary
with `conditions` (a bias scale, the RC of the relaxation oscillator), and one code block with the model: ngspice
B sources and XSPICE digital models (adc_bridge / d_dff / d_osc / dac_bridge), no .control, no file paths, so a
consumer's project runs it without trusting the package. Logic inputs switch at VDD / 2 of the cell's own supply;
logic outputs are two switched conductances to the cell's VDD / VSS, so their load current comes from the supply as in
the real cell. Each model's numbers are fitted to the real cell's own specs at tt (and -40 / 27 / 125 C where the model
follows temperature); MOSFET corners are not modelled. gen_integration.py records the comparison (real vs stand-in, the
same check_specs) in the real cell's intent as the stand-in declaration's accuracy text.

The intent of each stand-in (notes, ports) is written here too.
"""
from __future__ import annotations

import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from schgen import Sch, write_cell_file  # noqa: E402

import yaml  # noqa: E402

LIB = "sky130_ana_ip"
LIBDIR = Path(__file__).resolve().parent.parent / "libs" / LIB


def sig(x: str) -> str:
    """0 .. 1, a smooth step of x (tanh)."""
    return f"(0.5+0.5*tanh({x}))"


def logic_in(pin: str, node: str) -> str:
    """A B source giving `node` = 0..1, the input pin over the cell's supply (an adc_bridge input switches at 0.5)."""
    return f"B{node} {node} 0 V = V({pin},VSS)/max(V(VDD,VSS),0.2)\n"


def drive(out: str, od: str, ron: float) -> str:
    """A CMOS-like output: `od` (0..1) above 0.5 closes a conductance to VDD (1/ron at 1), below 0.5 one to VSS
    (no crowbar current while it switches)."""
    return (f"Bh{out} VDD {out} I = V(VDD,{out})*(max(2*V({od})-1,0)/{ron}+1e-12)\n"
            f"Bl{out} {out} VSS I = V({out},VSS)*(max(1-2*V({od}),0)/{ron}+1e-12)\n")


ADC = ".model adcm adc_bridge(in_low=0.49 in_high=0.51 rise_delay=1e-12 fall_delay=1e-12)\n"


def dac(tr: str = "50e-12", tf: str = "50e-12") -> str:
    return f".model dacm dac_bridge(out_low=0 out_high=1 out_undef=0.5 input_load=1e-15 t_rise={tr} t_fall={tf})\n"


MODELS: dict[str, dict] = {}


def model(cell: str, ports: list[tuple[str, str]], text: str, notes: str, insts=()):
    MODELS[cell] = {"ports": ports, "text": text, "notes": notes, "insts": list(insts)}


# --------------------------------------------------------------------------------------------- ana_tgate
model("ana_tgate", [("VDD", "iopin"), ("A", "iopin"), ("EN", "ipin"), ("B", "iopin"), ("VSS", "iopin")],
      "* ana_tgate stand-in: a conductance between A and B switched by EN at VDD / 2\n"
      f"Bten ten 0 V = {sig('(V(EN,VSS)-0.5*V(VDD,VSS))/0.05')}\n"
      "* on: 590 Ohm (the real switch's mid-rail peak at tt 27 C; lower towards the rails)\n"
      "* off: the LVT switch's subthreshold leakage, fitted to tb_ana_tgate_off at tt -40 / 27 / 125 C\n"
      "*      (3.4 pA / 1.0 nA / 0.24 uA with 1.8 V across), saturating above ~0.1 V across\n"
      "Bsw A B I = V(A,B)*V(ten)/590 + (1-V(ten))*exp(-22.8214+0.0826445*temper-1.75954e-4*temper*temper)"
      "*tanh(V(A,B)/0.05) + 1e-12*V(A,B)\n"
      "CA A VSS 10f\nCB B VSS 10f\nCE EN VSS 2f\n",
      "Behavioural stand-in of ana_tgate (same pins, same order) for top-level transients: a conductance between A "
      "and B, 590 Ohm when EN is above VDD / 2 (the real switch's mid-rail peak at tt 27 C), and when off the LVT "
      "switch's subthreshold leakage as a function of temperature (fitted to tb_ana_tgate_off at tt: 3.4 pA at -40 C, "
      "1.0 nA at 27 C, 0.24 uA at 125 C with 1.8 V across), so a top-level run shows the 125 C off-leakage into a "
      "high-impedance node. 10 fF on A and B. Not modelled: Ron's dependence on the signal level (lower near the "
      "rails), charge injection, the fs / ff corners' larger leakage (up to ~2.5 uA at fs 125 C).")

# --------------------------------------------------------------------------------------------- ana_pfd
model("ana_pfd", [("VDD", "iopin"), ("REF", "ipin"), ("FB", "ipin"), ("UP", "opin"), ("DN", "opin"),
                  ("VSS", "iopin")],
      "* ana_pfd stand-in: tri-state PFD, two D = 1 flip-flops reset together (XSPICE)\n"
      + logic_in("REF", "rn") + logic_in("FB", "fn") +
      "aadc [rn fn] [rd fd] adcm\n"
      "apu one pum\n"
      "aup one rd NULL rst upd NULL dffm\n"
      "adn one fd NULL rst dnd NULL dffm\n"
      "* reset: UP AND DN after 150 ps, plus the flip-flops' 80 ps reset delay: ~0.23 ns pulses (tt 27 C)\n"
      "aand [upd dnd] rst andm\n"
      "adac [upd dnd] [upa dna] dacm\n"
      + drive("UP", "upa", 300) + drive("DN", "dna", 300) +
      "CU UP VSS 5f\nCD DN VSS 5f\n"
      + ADC + ".model pum d_pullup(load=1e-15)\n"
      ".model dffm d_dff(clk_delay=100e-12 set_delay=1e-12 reset_delay=80e-12 ic=0 rise_delay=1e-12 fall_delay=1e-12)\n"
      ".model andm d_and(rise_delay=150e-12 fall_delay=50e-12 input_load=1e-15)\n" + dac(),
      "Behavioural stand-in of ana_pfd (same pins, same order): XSPICE tri-state PFD, two D = 1 flip-flops clocked "
      "by the rising edges of REF and FB (switching at VDD / 2), reset together ~0.23 ns after both are set (the real "
      "reset pulse at tt 27 C), so it has the real cell's behaviour around zero phase error (both outputs pulse "
      "briefly, no dead zone) and its blind zone (an edge during the reset pulse is dropped). Like the real cell it "
      "has no reset input: after power-up or an open loop UP or DN may stay latched until a REF and an FB edge "
      "arrive together. Outputs swing to the cell's VDD / VSS through 300 Ohm with 50 ps edges. Not modelled: the "
      "corners' reset-pulse spread (0.37 .. 0.76 ns over ff .. ss 125 C in the notes), supply current.")

# --------------------------------------------------------------------------------------------- ana_cp
_ib = "(111e-6*pow(max(V(IBIAS,VSS)-0.55,0),2))"
model("ana_cp", [("VDD", "iopin"), ("UP", "ipin"), ("DN", "ipin"), ("IBIAS", "ipin"), ("OUT", "opin"),
                 ("VSS", "iopin")],
      "* ana_cp stand-in: UP sources, DN sinks 1.97 x the bias current; compliance ~0.15 V from each rail\n"
      "* IBIAS: an nMOS-diode-like input (0.85 V at 10 uA, as the real pin at tt 27 C)\n"
      f"Bib IBIAS VSS I = {_ib} + 1e-12*V(IBIAS,VSS)\n"
      f"Bsu su 0 V = {sig('(V(UP,VSS)-0.5*V(VDD,VSS))/0.05')}\n"
      f"Bsd sd 0 V = {sig('(V(DN,VSS)-0.5*V(VDD,VSS))/0.05')}\n"
      f"Bup VDD OUT I = 1.97*{_ib}*V(su)*tanh(max(V(VDD,OUT),0)/0.15)\n"
      f"Bdn OUT VSS I = 1.97*{_ib}*V(sd)*tanh(max(V(OUT,VSS),0)/0.15)\n"
      "* the always-on sources, replica buffer and bias: ~70 uA at IBIAS 10 uA\n"
      f"Bdd VDD VSS I = 5*{_ib}\n"
      "Rlk OUT VSS 1e13\nCO OUT VSS 50f\nCU UP VSS 3f\nCDN DN VSS 3f\n",
      "Behavioural stand-in of ana_cp (same pins, same order): UP = 1 sources and DN = 1 sinks 1.97 x the current "
      "taken by IBIAS (19.7 uA at the nominal 10 uA, as the real pump at tt 27 C), with the compliance of the cascoded "
      "sources (tanh(V / 0.15 V) from each rail: 99 % at 0.4 V and 1.4 V); both off: the output floats (1e13 Ohm, "
      "50 fF). IBIAS is an nMOS-diode-like input (0.85 V at 10 uA), so the pump follows a bias generator's spread. "
      "UP / DN switch at VDD / 2. Supply current ~70 uA. Not modelled: UP / DN mismatch (systematic 1.6 % at tt 27 C, "
      "5 % at 125 C; random sigma ~1.5 %), the net charge of a simultaneous UP + DN pulse (1..2 fC per pulse in "
      "0.5 .. 1.3 V, more outside), switching transients, corners.")

# --------------------------------------------------------------------------------------------- ana_vco_cs
# f(VCTRL) at tt 27 C (MHz), from check_specs of tb_ana_vco_cs with Vc0 swept (filled by fit below)
VCO_V = [0.0, 0.2, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9, 1.0, 1.1, 1.2, 1.3, 1.4, 1.5, 1.6, 1.7, 1.8]
VCO_F = None   # set from the characterisation (see the bottom)


def vco_text(vs, fs):
    pts = ", ".join(f"{v:g}, {f / 1e3:.6g}" for v, f in zip(vs, fs))       # MHz -> GHz
    return ("* ana_vco_cs stand-in: XSPICE controlled oscillator, f(VCTRL) table of the real VCO at tt 27 C\n"
            "* temperature: the curve turns about ~0.95 V as the real one (f(0.6 V) -0.151 MHz/C, f(1.6 V) +0.285 MHz/C)\n"
            f"Bf fc 0 V = max(pwl(V(VCTRL,VSS), {pts}) + 1e-3*(temper-27)*(-0.151+0.436*(max(V(VCTRL,VSS),0.6)-0.6)), 0.001)"
            f"*{sig('(V(VDD,VSS)-0.9)/0.05')}+1e-4\n"
            "aosc fc od oscm\n"
            "adac [od] [oa] dacm\n"
            + drive("OUT", "oa", 300) +
            "* supply current ~ f (0.655 uA/MHz: 100 uA at 145 MHz with the 20 fF test load, as the real VCO)\n"
            "Bdd VDD VSS I = 0.655e-3*V(fc)*min(V(VDD,VSS)/1.8,1.2)\n"
            "* r0: the node the testbenches set with .ic in the real ring\n"
            "Rr0 r0 VSS 1e6\nCO OUT VSS 2f\nCC VCTRL VSS 5f\n"
            ".model oscm d_osc(cntl_array=[0 1] freq_array=[0 1e9] duty_cycle=0.51 init_phase=0 "
            "rise_delay=1e-12 fall_delay=1e-12)\n" + dac("40e-12", "40e-12"))


VCO_NOTES = ("Behavioural stand-in of ana_vco_cs (same pins, same order): an XSPICE controlled oscillator whose "
             "frequency is the real VCO's f(VCTRL) at tt 27 C (a table at 0 .. 1.8 V from check_specs of "
             "tb_ana_vco_cs), turned with temperature as the real curve (f(0.6 V) -0.151 MHz/C, f(1.6 V) "
             "+0.285 MHz/C; below 0.6 V the shift of f(0.6 V)), 51 % duty, full-swing output through 300 Ohm with 40 ps "
             "edges, supply current 0.655 uA per MHz. It starts at once (no start-up delay). VCTRL is a 5 fF gate. Not modelled: supply "
             "pushing (the real VCO moves 2 % per 100 mV at 27 C, up to 5 % at -40 / 125 C), MOSFET corners "
             "(Kvco spread), phase noise.")

# --------------------------------------------------------------------------------------------- ana_ibias_bmr
_iref = ("1e-6*(7.81909714+0.0244720756*temper-1.07588218e-5*temper*temper)*V(k,VSS)"
         f"*(1+0.081*(V(VDD,VSS)-1.8))*{sig('(V(VDD,VSS)-1.34)/0.03')}")
model("ana_ibias_bmr", [("VDD", "iopin"), ("VSS", "iopin"), ("VBN", "opin"), ("VBP", "opin"),
                        ("IOUT_N0", "opin"), ("IOUT_N1", "opin"), ("IOUT_P0", "opin"), ("IOUT_P1", "opin")],
      "* ana_ibias_bmr stand-in: the reference current as a function of temperature, supply and start-up\n"
      "* (tt: 6.82 / 8.47 / 10.71 uA at -40 / 27 / 125 C, +3.3 % from VDD 1.6 to 2.0 V, starts at VDD ~1.35 V),\n"
      "* times V(k) (instance Vk, value 1: vary it with conditions for the resistor spread, 0.65 .. 1.75)\n"
      f"Bir iref 0 V = {_iref}\n"
      "* VBN / VBP: the reference current through diodes of the real mirror sizes (nfet 8/4, pfet 8/4 x 2)\n"
      "Bvn VDD VBN I = V(iref)\n"
      "Bvp VBP VSS I = V(iref)\n"
      "Bn0 IOUT_N0 VSS I = 1.0065*V(iref)*tanh(max(V(IOUT_N0,VSS),0)/0.1)*(1+0.01*(V(IOUT_N0,VSS)-0.9))\n"
      "Bn1 IOUT_N1 VSS I = 1.0065*V(iref)*tanh(max(V(IOUT_N1,VSS),0)/0.1)*(1+0.01*(V(IOUT_N1,VSS)-0.9))\n"
      "Bp0 VDD IOUT_P0 I = 0.9987*V(iref)*tanh(max(V(VDD,IOUT_P0),0)/0.1)*(1+0.01*(V(VDD,IOUT_P0)-0.9))\n"
      "Bp1 VDD IOUT_P1 I = 0.9987*V(iref)*tanh(max(V(VDD,IOUT_P1),0)/0.1)*(1+0.01*(V(VDD,IOUT_P1)-0.9))\n"
      "Rk k VSS 1e9\n",
      "Behavioural stand-in of ana_ibias_bmr (same pins, same order): the reference current as a function of "
      "temperature (fitted to tt: 6.82 / 8.47 / 10.71 uA at -40 / 27 / 125 C), supply (+3.3 % from 1.6 to 2.0 V) and "
      "start-up (the core starts at VDD ~1.35 V, as the real cell on a 10 us ramp), times a scale V(k): instance Vk "
      "(value 1) can be varied with conditions, e.g. {'ana_ibias_bmr_beh/Vk.value': ['0.65', '1', '1.75']}, for the "
      "resistor spread that Undine's corners do not cover (the real range is ~0.65 .. 1.75 x nominal over the "
      "resistor sections and temperature). IOUT_N0/1 sink and IOUT_P0/1 source it with ~0.1 V of compliance; VBN "
      "and VBP are the same current through real diodes of the documented mirror sizes (nfet_01v8 8/4, pfet_01v8 8/4 "
      "x 2), so a block that mirrors VBN / VBP gets the same current across corners. Supply current: the two diodes "
      "plus the P outputs (~34 uA). Not modelled: MOSFET-corner dependence of the reference current (6.8 .. 11.3 uA "
      "over tt / ss / ff and temperature), mismatch, start-up dynamics beyond the threshold.",
      insts=[("devices/vsource.sym", "Vk", {"p": "k", "m": "VSS"}, {"value": "1", "savecurrent": "false"}),
             ("nfet", "MVBN", dict(d="VBN", g="VBN", s="VSS", b="VSS", W=8, L=4)),
             ("pfet", "MVBP", dict(d="VBP", g="VBP", s="VDD", b="VDD", W=8, L=4, mult=2))])

# --------------------------------------------------------------------------------------------- ana_comp_strongarm
model("ana_comp_strongarm", [("VDD", "iopin"), ("CLK", "ipin"), ("INP", "ipin"), ("INN", "ipin"), ("OUTP", "opin"),
                             ("OUTN", "opin"), ("VSS", "iopin")],
      "* ana_comp_strongarm stand-in: the sign of INP - INN (static offset +0.08 mV) latched at the rising CLK edge\n"
      "Bdv dv 0 V = V(INP,INN)-80e-6\n"
      + logic_in("CLK", "cn") +
      "aadd [dv] [dd] adcd\n"
      "aadc [cn] [cd] adcm\n"
      "aff dd cd NULL NULL q qb dffc\n"
      "adac [q qb] [qa qba] dacm\n"
      + drive("OUTP", "qa", 300) + drive("OUTN", "qba", 300) +
      "* supply: 78 fF switched per clock cycle (25 uW at 100 MHz, as the real latch)\n"
      "Bpw VDD VSS I = 39e-15*abs(ddt(V(CLK,VSS)))\n"
      "CIP INP VSS 5f\nCIN INN VSS 5f\nCCK CLK VSS 5f\n"
      ".model adcd adc_bridge(in_low=-1e-7 in_high=1e-7 rise_delay=1e-12 fall_delay=1e-12)\n"
      + ADC + ".model dffc d_dff(clk_delay=240e-12 set_delay=1e-12 reset_delay=1e-12 ic=0 rise_delay=1e-12 fall_delay=1e-12)\n" + dac("190e-12", "30e-12"),
      "Behavioural stand-in of ana_comp_strongarm (same pins, same order): XSPICE, the sign of INP - INN (+0.08 mV "
      "static offset, as the real latch) is latched at each rising CLK edge (VDD / 2) and held until the next one "
      "(the real SR latch holds its decision while CLK is low); OUTP rises ~0.34 ns and falls ~0.26 ns after the "
      "CLK edge (the real decision times at 1 .. 10 mV at tt 27 C are 0.32 .. 0.37 ns rising, 0.23 .. 0.28 ns "
      "falling), OUTN is the complement; outputs through 300 Ohm. Supply: 78 fF switched per clock cycle (25 uW at "
      "100 MHz). |INP - INN| under 0.1 uV gives an undefined decision (outputs at mid-rail). Not modelled: the "
      "overdrive dependence of the decision time and metastability, the common-mode range (the real latch slows "
      "below 0.85 V and may not resolve at 0.6 V), kickback onto the inputs and the history-dependent dynamic "
      "offset a floating top plate sees (+1 .. +3.8 mV in the SAR tile), mismatch offset (sigma ~4.5 mV).")

# --------------------------------------------------------------------------------------------- ana_cdac8
_cd = ["* ana_cdac8 stand-in: the same charge redistribution with ideal switches (no transistors)",
       f"Bss ss 0 V = {sig('(V(SAMPLE,VSS)-0.5*V(VDD,VSS))/0.03')}",
       "* bootstrapped sample switch: 150 Ohm at 27 C (114 .. 195 Ohm over -40 .. 125 C, as the real switch)",
       "Bsw VIN TOP I = V(VIN,TOP)*(V(ss)/(150*(1+0.0028*(temper-27)))+1e-12)",
       "* hold pedestal: 4 fF from a node that falls after the switch opened (-1.4 mV, as the real switch)",
       f"Bgi gi VSS V = V(VDD,VSS)*{sig('(V(SAMPLE,VSS)-0.35*V(VDD,VSS))/0.03')}",
       "Cinj gi TOP 4f",
       "* top-plate parasitic (0.5 unit): 1 LSB = 7.04 mV at VREF 1.8 V, as the real DAC",
       "Cpar TOP VSS 10f"]
for k in range(8):
    n = 2 ** k
    _cd += [f"Bs{k} s{k} 0 V = {sig(f'(V(D{k},VSS)-0.5*V(VDD,VSS))/0.03')}",
            f"Bp{k} VREFP b{k} I = V(VREFP,b{k})*((1-V(s{k}))*{n * 1e-4:g}+1e-12)",
            f"Bn{k} VREFN b{k} I = V(VREFN,b{k})*(V(s{k})*{n * 1e-4:g}+1e-12)",
            f"C{k} b{k} TOP {n * 20}f",
            f"CD{k} D{k} VSS 3f"]
model("ana_cdac8", [("VDD", "iopin"), ("VREFP", "iopin"), ("VIN", "ipin"), ("SAMPLE", "ipin")]
      + [(f"D{k}", "ipin") for k in range(8)] + [("TOP", "iopin"), ("VREFN", "iopin"), ("VSS", "iopin")],
      "\n".join(_cd) + "\n",
      "Behavioural stand-in of ana_cdac8 (same pins, same order): the same binary-weighted capacitor array (20 fF "
      "units, 255 of them, 0.5 unit of top-plate parasitic: 1 LSB = 7.04 mV at VREF 1.8 V, as the real DAC) with "
      "ideal switches: each bottom plate is switched to VREFN (D = 1) or VREFP (D = 0) through a conductance "
      "of C_bit / 0.2 ns (the real R_sw C_bit), so the reference currents come from VREFP / VREFN as in the real cell; "
      "the sample switch is 150 Ohm at 27 C (114 .. 195 Ohm over -40 .. 125 C) between VIN and TOP while SAMPLE is "
      "high; the hold pedestal is a fixed -1.4 mV (4 fF injection after the switch opens). Digital inputs switch at "
      "VDD / 2 and load 3 fF. Not modelled: the bootstrap (no need for a hold phase before the first sample, no "
      "VIN-dependent pedestal: the real spread is ~0.4 mV), the junctions of the sample switch (the real VIN pin is "
      "kicked below ground at the first sample with a 500 Ohm source; the stand-in has no junction to clamp it), "
      "capacitor mismatch.")

# --------------------------------------------------------------------------------------------- ana_bgr
model("ana_bgr", [("VDD", "iopin"), ("VSS", "iopin"), ("VREF", "opin")],
      "* ana_bgr stand-in: 1.149 V at 27 C (tt), parabolic TC (-2.3 mV at -40 / 125 C), 1.1 mV/V line\n"
      "Bvg vg VSS V = 1.1492-3.4e-7*(temper-42)*(temper-42)+0.0011*(V(VDD,VSS)-1.8)\n"
      "* on a supply ramp it follows VDD - 0.115 V until the reference is reached; nothing below ~1 V\n"
      "Bvr vr VSS V = 0.5*(V(vg,VSS)+V(VDD,VSS)-0.115-sqrt((V(vg,VSS)-V(VDD,VSS)+0.115)*(V(vg,VSS)-V(VDD,VSS)+0.115)"
      f"+1e-4))*{sig('(V(VDD,VSS)-1.0)/0.04')}\n"
      "* output resistance ~100 kOhm (R2), supply coupling for the PSRR at 100 kHz (-51 dB)\n"
      "Rout vr VREF 100k\nCps VDD VREF 0.045p\n"
      f"Bdd VDD VSS I = 16.7e-6*(1+0.05*(V(VDD,VSS)-1.8))*{sig('(V(VDD,VSS)-1.0)/0.05')}\n",
      "Behavioural stand-in of ana_bgr (same pins, same order): VREF = 1.149 V at 27 C (the real tt value) with a "
      "parabolic temperature curve (-2.3 mV at -40 and 125 C, ~12 ppm/C box), 1.1 mV/V line regulation, ~100 kOhm "
      "output resistance (as the real R2: drive only high-impedance inputs), supply coupling for -51 dB PSRR at "
      "100 kHz; on a supply ramp VREF follows VDD - 0.115 V until it reaches the reference (passes 1.10 V at VDD "
      "~1.22 V, as the real cell on a 1 ms ramp) and is 0 below ~1 V; supply current 16.7 uA. Not modelled: the real "
      "start-up overshoot towards VDD on a fast ramp (2 .. 9 us; ana_ldo's soft start hides it), the resistor / BJT "
      "process spread and mismatch (sigma 7.5 mV: vary VDD or substitute a shifted copy), noise, the internal "
      "amplifier nodes (specs s10, s13, s14 measure them: no value with the stand-in).")

# --------------------------------------------------------------------------------------------- ana_por
model("ana_por", [("VDD", "iopin"), ("VSS", "iopin"), ("RST_N", "opin")],
      "* ana_por stand-in: detector with hysteresis (release at VDD 1.446 V, brown-out at 1.273 V, tt 27 C)\n"
      f"Bdet det 0 V = {sig('(V(VDD,VSS)-1.446+0.173*V(h))/0.004')}\n"
      "Ch h 0 1p\nBh 0 h I = 1p*(V(det)-V(h))/10n\n"
      "* delay: c charges with tau while detected (release 11.4 us at 27 C, 12.7 / 10.0 us at -40 / 125 C)\n"
      "* and discharges in ~50 ns otherwise (a brown-out or an outage gives a full delay again)\n"
      "Cc c 0 1p\nBc 0 c I = 1p*(V(h)*(1-V(c))/((11.72e-6-0.01667e-6*(temper-27))/0.6931)-(1-V(h))*V(c)/50n)\n"
      f"Bq q 0 V = {sig('(V(c)-0.5)/0.03')}\n"
      + drive("RST_N", "q", 1000) +
      "Bdd VDD VSS I = 3.1e-6*V(VDD,VSS)/1.8\n",
      "Behavioural stand-in of ana_por (same pins, same order): RST_N is released 11.4 us (12.7 / 10.0 us at -40 / "
      "125 C) after VDD rises above 1.446 V and pulled low within ~50 ns when VDD falls below 1.273 V (the real "
      "thresholds and delays at tt), with a full delay again after any brown-out or outage; RST_N swings to VDD "
      "through 1 kOhm; supply current 3.1 uA (4 uA with the 2 MOhm test load on RST_N). Not modelled: the MOSFET-corner spread of the thresholds (1.38 .. "
      "1.54 V release over corners and temperature) and of the delay (9.5 .. 13 us), RST_N following VDD part way "
      "below ~0.5 V.")

# --------------------------------------------------------------------------------------------- ana_ring_osc
model("ana_ring_osc", [("VDD", "iopin"), ("VSS", "iopin"), ("EN", "ipin"), ("OUT", "opin")],
      "* ana_ring_osc stand-in: 417 MHz at 1.8 V 27 C (447 / 385 MHz at -40 / 125 C, tt), 55 % duty\n"
      "Bf fc 0 V = 1e-3*(428.284418-0.433843676*temper+7.26146632e-4*temper*temper)*max(V(VDD,VSS)-0.5,0)/1.3+1e-4\n"
      "aosc fc od oscm\n"
      + logic_in("EN", "enn") +
      "aadc [enn] [ed] adcm\n"
      "aand [od ed] q andm\n"
      "adac [q] [qa] dacm\n"
      + drive("OUT", "qa", 400) +
      f"Bea ea 0 V = {sig('(V(EN,VSS)-0.5*V(VDD,VSS))/0.05')}\n"
      "* internal supply current ~ f (107 uA at 417 MHz; the load current comes through the output)\n"
      "Bdd VDD VSS I = 107e-6*V(ea)*V(fc)/0.417*pow(V(VDD,VSS)/1.8,2)+1.3e-9\n"
      ".model oscm d_osc(cntl_array=[0 1] freq_array=[0 1e9] duty_cycle=0.553 init_phase=0 rise_delay=1e-12 "
      "fall_delay=1e-12)\n"
      + ADC + ".model andm d_and(rise_delay=1e-12 fall_delay=1e-12)\n" + dac("40e-12", "40e-12"),
      "Behavioural stand-in of ana_ring_osc (same pins, same order): an XSPICE oscillator at the real ring's "
      "frequency at tt 1.8 V (417 MHz at 27 C; 447 / 385 MHz at -40 / 125 C), 55 % duty, gated by EN (OUT = 0 when "
      "disabled), output through 400 Ohm with 40 ps edges; the frequency is scaled by (VDD - 0.5 V) / 1.3 V (an "
      "assumption, not fitted). Supply current 107 uA internal plus the load's C V f (145 uA with the 50 fF test "
      "load), 1.3 nA disabled. Not modelled: MOSFET corners (324 .. 455 MHz over ss .. ff), the start-up phase "
      "after EN rises (the stand-in's oscillator runs on while disabled and is gated), jitter.")

# --------------------------------------------------------------------------------------------- ana_relax_osc
model("ana_relax_osc", [("VDD", "iopin"), ("VSS", "iopin"), ("EN", "ipin"), ("CLK", "opin")],
      "* ana_relax_osc stand-in: the same RC relaxation with ideal comparator / thresholds 0.6 / 0.4 VDD\n"
      "* RT (instance) charges CT (instance) from rm = VDD (q = 1) or 0; vc is the RC node of the real cell\n"
      f"Bea ea 0 V = {sig('(V(EN,VSS)-0.5*V(VDD,VSS))/0.05')}\n"
      "* the thresholds follow VDD through a 0.5 us low-pass, as the real ladder's filter\n"
      "Cvf vf 0 1p\nBvf 0 vf I = 1p*(V(VDD,VSS)-V(vf))/0.5u\n"
      f"Btq tq 0 V = V(ea)*{sig('((0.4+0.2*V(q))*V(vf)-V(vc,VSS))/0.002')}\n"
      "Cq q 0 1p\nBq 0 q I = 1p*(V(tq)-V(q))/3n\n"
      "Brm rm VSS V = V(VDD,VSS)*V(q)\n"
      + drive("CLK", "q", 500) +
      "Bdd VDD VSS I = 19.2e-6*V(ea)*V(VDD,VSS)/1.8+1.5e-9\n",
      "Behavioural stand-in of ana_relax_osc (same pins, same order): the same RC relaxation oscillator with an "
      "ideal comparator: RT (instance, 311 kOhm) charges CT (instance, 2 pF) towards VDD or 0 and the thresholds "
      "switch between 0.6 VDD and 0.4 VDD, so f = 1 / (2 RT CT ln 1.5) ~2.0 MHz independent of VDD (as the real "
      "cell at tt), 50 % duty, the first CLK high phase longer after EN rises (vc starts at 0); EN = 0 stops it with "
      "CLK = 0 and vc discharged; CLK through 500 Ohm; supply current 19.2 uA running. RT and CT can be varied with "
      "conditions for the untrimmed R / C spread (-22 .. +30 % in frequency), e.g. "
      "{'ana_relax_osc_beh/RT.value': ['240k', '311k', '400k']}. The thresholds follow VDD through a 0.5 us low-pass (the real ladder filter). Not modelled: the "
      "comparator delay, temperature (the real cell moves < 1 %), noise.",
      insts=[("devices/res.sym", "RT", {"P": "rm", "M": "vc"}, {"value": "311k", "m": "1"}),
             ("devices/capa.sym", "CT", {"p": "vc", "m": "VSS"}, {"value": "2p", "m": "1"})])

# --------------------------------------------------------------------------------------------- ana_ldo
model("ana_ldo", [("VIN", "iopin"), ("VSS", "iopin"), ("VREF", "ipin"), ("IBIAS", "ipin"), ("VSENSE", "ipin"),
                  ("VOUT", "opin")],
      "* ana_ldo stand-in: a three-pole loop macro-model with the real cell's protection behaviour (tt 27 C)\n"
      "* IBIAS: an nMOS-diode-like input (~1.0 V at 5 uA); bias OK above ~2.5 uA (and VIN above ~1.5 V)\n"
      "Bib IBIAS VSS I = 31.25e-6*pow(max(V(IBIAS,VSS)-0.6,0),2)+1e-12*V(IBIAS,VSS)\n"
      "Bibv ibv 0 V = 31.25e-6*pow(max(V(IBIAS,VSS)-0.6,0),2)\n"
      f"Ben en 0 V = {sig('(V(ibv)-2.5e-6)/0.4e-6')}*{sig('(V(VIN,VSS)-1.5)/0.1')}\n"
      "* feedback divider (11 x 40 kOhm from VSENSE, tap fb at 7/11, as the real cell)\n"
      "Rd1 VSENSE fb 160k\nRd2 fb VSS 280k\n"
      "* soft start: 1.2 uA into 10 pF once biased (VOUT ramps in ~10 us), emptied without bias\n"
      "Css ss VSS 10p\n"
      "Bssc VIN ss I = 1.2e-6*V(en)*tanh(max(V(VIN,ss),0)/0.1)\n"
      "Bssd ss VSS I = (1-V(en))*V(ss,VSS)/100k\n"
      "* the loop follows min(VREF, ss); 2.2 mV/V of VIN on the reference (3.5 mV/V line regulation, PSRR ~-49 dB)\n"
      "Bre re 0 V = 0.5*(V(VREF,VSS)+V(ss,VSS)-sqrt(pow(V(VREF,ss),2)+1e-6))+0.0022*(V(VIN,VSS)-3.3)\n"
      "* error amplifier: 10 uS into 1.48 GOhm || 1 pF (79.5 dB loop gain, ~1 MHz unity gain), clamped to 0 .. VIN\n"
      "Bea VSS ea I = 2e-6*tanh(5*(V(re)-V(fb,VSS)))\n"
      "Rea ea VSS 1.48e9\nCea ea VSS 1p\n"
      "Bcl ea VSS I = 1e-3*(max(V(ea,VIN),0)-max(-V(ea,VSS),0))+(1-V(en))*V(ea,VSS)*1e-4\n"
      "* follower pole (~8 MHz)\n"
      "Ref ea ef 10k\nCef ef VSS 2p\n"
      "* pass device: 0.04 S from ef to VOUT (25 Ohm open-loop: the load-step undershoot), sources only, current limit 52.6 mA at VOUT = 0 (45 mA at 1.8 V),\n"
      "* scaled with IBIAS; nothing without bias\n"
      "Bps VIN VOUT I = V(en)*tanh(max(V(VIN,VOUT),0)/0.2)*0.5*(max(0.04*V(ef,VOUT),0)+(0.0526-0.0039*V(VOUT,VSS))"
      "*V(ibv)/5e-6-sqrt(pow(max(0.04*V(ef,VOUT),0)-(0.0526-0.0039*V(VOUT,VSS))*V(ibv)/5e-6,2)+1e-8))\n"
      "* the internal minimum load (bleed, 160 uA) and the quiescent current of the amplifiers and bias (VIN)\n"
      "Bbl VOUT VSS I = 160e-6*V(en)*tanh(max(V(VOUT,VSS),0)/0.1)\n"
      "Bq VIN VSS I = 73e-6*V(en)+5e-9*V(VIN,VSS)\n",
      "Behavioural stand-in of ana_ldo (same pins, same order): a three-pole loop macro-model (error amplifier "
      "79.5 dB / ~1 MHz unity gain, follower pole ~8 MHz, pass transconductance 0.04 S into the output capacitor) "
      "with the real cell's feedback divider (VSENSE, 11 x 40 kOhm, tap at 7/11: VOUT = 11/7 VREF), 160 uA internal "
      "bleed, quiescent current ~242 uA, soft start (VOUT follows min(VREF, ss), ss ramps at 0.12 V/us once biased), "
      "bias-OK detection (no IBIAS or VIN below ~1.5 V: pass off, soft start emptied, nothing sourced into VOUT), "
      "a current limit scaled with IBIAS (52.6 mA at VOUT = 0), 3.5 mV/V line regulation and a dropout of ~0.2 V. "
      "IBIAS is an nMOS-diode-like input (~1.0 V at 5 uA). Not modelled: the load dependence of the real loop "
      "(phase margin rises from ~85 to ~115 deg with load; the stand-in's is fixed), the bleed's AC-coupled boost, "
      "load regulation (0.1 mV/mA real, ~0.01 here), the supply rejection above ~100 kHz (the real supply gain rises to -2 dB; the stand-in's stays near -49 dB), corners, noise.")


def real_ports(cell: str) -> list[str]:
    """The real cell's symbol pins, in order."""
    import re
    text = (LIBDIR / cell / f"{cell}.sym").read_text()
    return re.findall(r"^B 5 [^{]*\{name=(\S+) dir=", text, re.M)


def write(cell: str) -> None:
    m = MODELS[cell]
    beh = f"{cell}_beh"
    want = real_ports(cell)
    have = [p for p, _ in m["ports"]]
    if want != have:
        raise SystemExit(f"{beh}: ports {have} are not {cell}'s symbol pins {want}")
    s = Sch(beh, LIBDIR)
    for p, k in m["ports"]:
        s.port(p, k)
    for ins in m["insts"]:
        if ins[0] == "nfet":
            s.nfet(ins[1], **ins[2])
        elif ins[0] == "pfet":
            s.pfet(ins[1], **ins[2])
        else:
            s.inst(ins[0], ins[1], ins[2], **ins[3])
    s.code("beh", m["text"].rstrip("\n"))
    s.write()
    write_cell_file(LIBDIR, beh, ".sym", (LIBDIR / cell / f"{cell}.sym").read_text())
    real = yaml.safe_load((LIBDIR / cell / f"{cell}.intent.yaml").read_text())
    ports = {p: dict(real.get("ports", {}).get(p, {})) for p in have}
    intent = {"version": 1, "notes": m["notes"], "ports": ports, "supplies": dict(real.get("supplies") or {}),
              "items": []}
    write_cell_file(LIBDIR, beh, ".intent.yaml", yaml.safe_dump(intent, sort_keys=False, width=118))
    print("wrote", beh)


def load_vco():
    """The VCO table: VCO_V / VCO_F from libs/../scripts/standin_data/vco_tt27.yaml when present."""
    global VCO_F
    p = Path(__file__).resolve().parent / "standin_data" / "vco_tt27.yaml"
    if p.exists():
        d = yaml.safe_load(p.read_text())
        vs, fs = d["vctrl"], d["f_mhz"]
        model("ana_vco_cs", [("VDD", "iopin"), ("VCTRL", "ipin"), ("OUT", "opin"), ("VSS", "iopin")],
              vco_text(vs, fs), VCO_NOTES)


if __name__ == "__main__":
    load_vco()
    cells = sys.argv[1:] or sorted(MODELS)
    for c in cells:
        write(c)
