# InfiniBand OpenSM Lab

A simulated InfiniBand fat-tree (3 spines, 9 leaves, 16 HCAs) driven by a real
subnet manager: upstream **OpenSM 3.3.24** built from source, with **ibsim**
providing the fabric. Used to study discovery, lid assignment, routing engines,
SM behaviour and fault handling, with every result backed by captured output.

## What's here

| Path | Contents |
|---|---|
| `lab/fat-tree.net` | ibsim topology (28 nodes) |
| `lab/ibsim-env.sh` | Wrapper: preloads the umad2sim shim, sets SIM_HOST (default H1) and the ibsim port |
| `lab/opensm-generated.conf` | OpenSM config loaded with `-F` (dumps to `./`, log flushing on) |
| `lab/partitions.conf` | Lab partition definitions (not yet wired into the config) |
| `build/build-opensm-3.3.24.sh` | Reproducible, checksum-verified build of OpenSM 3.3.24 into /opt |
| `evidence/2026-12-13/` | Leaf-1 forwarding tables under 3.3.23 and 3.3.24 (minhop, updn, ftree) |

## Start the lab (three terminals, in the lab folder)

T1 - simulator, foreground only (backgrounded with & it is stopped by SIGTTIN):

    ibsim -r -l 12345 -s ./fat-tree.net

T2 - subnet manager:

    SIM_HOST=H1 ./ibsim-env.sh opensm -g 0 -R updn -F ./opensm-generated.conf -f ./osm.log -V

T3 - pass test, expect "sm lid 18 ... SMINFO_MASTER":

    SIM_HOST=H1 ./ibsim-env.sh sminfo

## Findings so far

- 3.3.23 to 3.3.24 changed nothing on this fabric: same master lid, identical Leaf-1 LFT. The only functional addition in 3.3.24 is NDR link-speed support.
- minhop and updn produce identical tables on a clean two-tier fat tree; ftree produces a different, equally balanced set.
- Under ftree the SM's path-count summary reads 0 although routes are programmed: verify with ibroute, not the summary.
- An OpenSM hang at osm_vendor_init with no error was a stopped ibsim (STAT T) still holding UDP 12345.

## Limits

ibsim has no data plane: no bandwidth, latency, loss or congestion. Data-plane work is done separately with Soft-RoCE (rdma_rxe).
