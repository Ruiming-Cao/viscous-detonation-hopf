import Round2uBatch2445Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2445G144 : Budget r2445Packed 2445 r2445Den 2304 16 1 := by decide +kernel
private theorem r2445G145 : Budget r2445Packed 2445 r2445Den 2320 16 1 := by decide +kernel
private theorem r2445G146 : Budget r2445Packed 2445 r2445Den 2336 16 1 := by decide +kernel
private theorem r2445G147 : Budget r2445Packed 2445 r2445Den 2352 16 1 := by decide +kernel
private theorem r2445G148 : Budget r2445Packed 2445 r2445Den 2368 16 3 := by decide +kernel
private theorem r2445G149 : Budget r2445Packed 2445 r2445Den 2384 16 88 := by decide +kernel
private theorem r2445G150 : Budget r2445Packed 2445 r2445Den 2400 16 63 := by decide +kernel
private theorem r2445G151 : Budget r2445Packed 2445 r2445Den 2416 16 53 := by decide +kernel
private theorem r2445G152 : Budget r2445Packed 2445 r2445Den 2432 16 77 := by decide +kernel
private theorem r2445G153 : Budget r2445Packed 2445 r2445Den 2448 16 45 := by decide +kernel
private theorem r2445G154 : Budget r2445Packed 2445 r2445Den 2464 16 43 := by decide +kernel
private theorem r2445G155 : Budget r2445Packed 2445 r2445Den 2480 16 37 := by decide +kernel
private theorem r2445G156 : Budget r2445Packed 2445 r2445Den 2496 16 34 := by decide +kernel
private theorem r2445G157 : Budget r2445Packed 2445 r2445Den 2512 16 31 := by decide +kernel
private theorem r2445G158 : Budget r2445Packed 2445 r2445Den 2528 16 70 := by decide +kernel
private theorem r2445G159 : Budget r2445Packed 2445 r2445Den 2544 16 65 := by decide +kernel
private theorem r2445G160 : Budget r2445Packed 2445 r2445Den 2560 16 83 := by decide +kernel
private theorem r2445G161 : Budget r2445Packed 2445 r2445Den 2576 16 98 := by decide +kernel
private theorem r2445G162 : Budget r2445Packed 2445 r2445Den 2592 16 147 := by decide +kernel
private theorem r2445G163 : Budget r2445Packed 2445 r2445Den 2608 16 220 := by decide +kernel
private theorem r2445G164 : Budget r2445Packed 2445 r2445Den 2624 16 116 := by decide +kernel
private theorem r2445G165 : Budget r2445Packed 2445 r2445Den 2640 16 220 := by decide +kernel
private theorem r2445G166 : Budget r2445Packed 2445 r2445Den 2656 16 618 := by decide +kernel
private theorem r2445G167 : Budget r2445Packed 2445 r2445Den 2672 16 346 := by decide +kernel
private theorem r2445G168 : Budget r2445Packed 2445 r2445Den 2688 16 8 := by decide +kernel
private theorem r2445G169 : Budget r2445Packed 2445 r2445Den 2704 4 0 := by decide +kernel
private theorem r2445S2304N32 : Budget r2445Packed 2445 r2445Den 2304 32 2 := @join r2445Packed 2445 r2445Den 2304 16 16 1 1 r2445G144 r2445G145
private theorem r2445S2336N32 : Budget r2445Packed 2445 r2445Den 2336 32 2 := @join r2445Packed 2445 r2445Den 2336 16 16 1 1 r2445G146 r2445G147
private theorem r2445S2368N32 : Budget r2445Packed 2445 r2445Den 2368 32 91 := @join r2445Packed 2445 r2445Den 2368 16 16 3 88 r2445G148 r2445G149
private theorem r2445S2400N32 : Budget r2445Packed 2445 r2445Den 2400 32 116 := @join r2445Packed 2445 r2445Den 2400 16 16 63 53 r2445G150 r2445G151
private theorem r2445S2432N32 : Budget r2445Packed 2445 r2445Den 2432 32 122 := @join r2445Packed 2445 r2445Den 2432 16 16 77 45 r2445G152 r2445G153
private theorem r2445S2464N32 : Budget r2445Packed 2445 r2445Den 2464 32 80 := @join r2445Packed 2445 r2445Den 2464 16 16 43 37 r2445G154 r2445G155
private theorem r2445S2496N32 : Budget r2445Packed 2445 r2445Den 2496 32 65 := @join r2445Packed 2445 r2445Den 2496 16 16 34 31 r2445G156 r2445G157
private theorem r2445S2528N32 : Budget r2445Packed 2445 r2445Den 2528 32 135 := @join r2445Packed 2445 r2445Den 2528 16 16 70 65 r2445G158 r2445G159
private theorem r2445S2560N32 : Budget r2445Packed 2445 r2445Den 2560 32 181 := @join r2445Packed 2445 r2445Den 2560 16 16 83 98 r2445G160 r2445G161
private theorem r2445S2592N32 : Budget r2445Packed 2445 r2445Den 2592 32 367 := @join r2445Packed 2445 r2445Den 2592 16 16 147 220 r2445G162 r2445G163
private theorem r2445S2624N32 : Budget r2445Packed 2445 r2445Den 2624 32 336 := @join r2445Packed 2445 r2445Den 2624 16 16 116 220 r2445G164 r2445G165
private theorem r2445S2656N32 : Budget r2445Packed 2445 r2445Den 2656 32 964 := @join r2445Packed 2445 r2445Den 2656 16 16 618 346 r2445G166 r2445G167
private theorem r2445S2688N20 : Budget r2445Packed 2445 r2445Den 2688 20 8 := @join r2445Packed 2445 r2445Den 2688 16 4 8 0 r2445G168 r2445G169
private theorem r2445S2304N64 : Budget r2445Packed 2445 r2445Den 2304 64 4 := @join r2445Packed 2445 r2445Den 2304 32 32 2 2 r2445S2304N32 r2445S2336N32
private theorem r2445S2368N64 : Budget r2445Packed 2445 r2445Den 2368 64 207 := @join r2445Packed 2445 r2445Den 2368 32 32 91 116 r2445S2368N32 r2445S2400N32
private theorem r2445S2432N64 : Budget r2445Packed 2445 r2445Den 2432 64 202 := @join r2445Packed 2445 r2445Den 2432 32 32 122 80 r2445S2432N32 r2445S2464N32
private theorem r2445S2496N64 : Budget r2445Packed 2445 r2445Den 2496 64 200 := @join r2445Packed 2445 r2445Den 2496 32 32 65 135 r2445S2496N32 r2445S2528N32
private theorem r2445S2560N64 : Budget r2445Packed 2445 r2445Den 2560 64 548 := @join r2445Packed 2445 r2445Den 2560 32 32 181 367 r2445S2560N32 r2445S2592N32
private theorem r2445S2624N64 : Budget r2445Packed 2445 r2445Den 2624 64 1300 := @join r2445Packed 2445 r2445Den 2624 32 32 336 964 r2445S2624N32 r2445S2656N32
private theorem r2445S2304N128 : Budget r2445Packed 2445 r2445Den 2304 128 211 := @join r2445Packed 2445 r2445Den 2304 64 64 4 207 r2445S2304N64 r2445S2368N64
private theorem r2445S2432N128 : Budget r2445Packed 2445 r2445Den 2432 128 402 := @join r2445Packed 2445 r2445Den 2432 64 64 202 200 r2445S2432N64 r2445S2496N64
private theorem r2445S2560N128 : Budget r2445Packed 2445 r2445Den 2560 128 1848 := @join r2445Packed 2445 r2445Den 2560 64 64 548 1300 r2445S2560N64 r2445S2624N64
private theorem r2445S2304N256 : Budget r2445Packed 2445 r2445Den 2304 256 613 := @join r2445Packed 2445 r2445Den 2304 128 128 211 402 r2445S2304N128 r2445S2432N128
private theorem r2445S2560N148 : Budget r2445Packed 2445 r2445Den 2560 148 1856 := @join r2445Packed 2445 r2445Den 2560 128 20 1848 8 r2445S2560N128 r2445S2688N20
private theorem r2445S2304N404 : Budget r2445Packed 2445 r2445Den 2304 404 2469 := @join r2445Packed 2445 r2445Den 2304 256 148 613 1856 r2445S2304N256 r2445S2560N148
theorem r2445Part3 : Budget r2445Packed 2445 r2445Den 2304 404 2469 := r2445S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
