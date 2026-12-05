import Round2uBatch2416Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2416G144 : Budget r2416Packed 2416 r2416Den 2304 16 1 := by decide +kernel
private theorem r2416G145 : Budget r2416Packed 2416 r2416Den 2320 16 1 := by decide +kernel
private theorem r2416G146 : Budget r2416Packed 2416 r2416Den 2336 16 1 := by decide +kernel
private theorem r2416G147 : Budget r2416Packed 2416 r2416Den 2352 16 1 := by decide +kernel
private theorem r2416G148 : Budget r2416Packed 2416 r2416Den 2368 16 1 := by decide +kernel
private theorem r2416G149 : Budget r2416Packed 2416 r2416Den 2384 16 19 := by decide +kernel
private theorem r2416G150 : Budget r2416Packed 2416 r2416Den 2400 16 10 := by decide +kernel
private theorem r2416G151 : Budget r2416Packed 2416 r2416Den 2416 16 16 := by decide +kernel
private theorem r2416G152 : Budget r2416Packed 2416 r2416Den 2432 16 18 := by decide +kernel
private theorem r2416G153 : Budget r2416Packed 2416 r2416Den 2448 16 12 := by decide +kernel
private theorem r2416G154 : Budget r2416Packed 2416 r2416Den 2464 16 4 := by decide +kernel
private theorem r2416G155 : Budget r2416Packed 2416 r2416Den 2480 16 9 := by decide +kernel
private theorem r2416G156 : Budget r2416Packed 2416 r2416Den 2496 16 10 := by decide +kernel
private theorem r2416G157 : Budget r2416Packed 2416 r2416Den 2512 16 12 := by decide +kernel
private theorem r2416G158 : Budget r2416Packed 2416 r2416Den 2528 16 10 := by decide +kernel
private theorem r2416G159 : Budget r2416Packed 2416 r2416Den 2544 16 25 := by decide +kernel
private theorem r2416G160 : Budget r2416Packed 2416 r2416Den 2560 16 20 := by decide +kernel
private theorem r2416G161 : Budget r2416Packed 2416 r2416Den 2576 16 31 := by decide +kernel
private theorem r2416G162 : Budget r2416Packed 2416 r2416Den 2592 16 30 := by decide +kernel
private theorem r2416G163 : Budget r2416Packed 2416 r2416Den 2608 16 79 := by decide +kernel
private theorem r2416G164 : Budget r2416Packed 2416 r2416Den 2624 16 54 := by decide +kernel
private theorem r2416G165 : Budget r2416Packed 2416 r2416Den 2640 16 89 := by decide +kernel
private theorem r2416G166 : Budget r2416Packed 2416 r2416Den 2656 16 78 := by decide +kernel
private theorem r2416G167 : Budget r2416Packed 2416 r2416Den 2672 16 113 := by decide +kernel
private theorem r2416G168 : Budget r2416Packed 2416 r2416Den 2688 16 3 := by decide +kernel
private theorem r2416G169 : Budget r2416Packed 2416 r2416Den 2704 4 0 := by decide +kernel
private theorem r2416S2304N32 : Budget r2416Packed 2416 r2416Den 2304 32 2 := @join r2416Packed 2416 r2416Den 2304 16 16 1 1 r2416G144 r2416G145
private theorem r2416S2336N32 : Budget r2416Packed 2416 r2416Den 2336 32 2 := @join r2416Packed 2416 r2416Den 2336 16 16 1 1 r2416G146 r2416G147
private theorem r2416S2368N32 : Budget r2416Packed 2416 r2416Den 2368 32 20 := @join r2416Packed 2416 r2416Den 2368 16 16 1 19 r2416G148 r2416G149
private theorem r2416S2400N32 : Budget r2416Packed 2416 r2416Den 2400 32 26 := @join r2416Packed 2416 r2416Den 2400 16 16 10 16 r2416G150 r2416G151
private theorem r2416S2432N32 : Budget r2416Packed 2416 r2416Den 2432 32 30 := @join r2416Packed 2416 r2416Den 2432 16 16 18 12 r2416G152 r2416G153
private theorem r2416S2464N32 : Budget r2416Packed 2416 r2416Den 2464 32 13 := @join r2416Packed 2416 r2416Den 2464 16 16 4 9 r2416G154 r2416G155
private theorem r2416S2496N32 : Budget r2416Packed 2416 r2416Den 2496 32 22 := @join r2416Packed 2416 r2416Den 2496 16 16 10 12 r2416G156 r2416G157
private theorem r2416S2528N32 : Budget r2416Packed 2416 r2416Den 2528 32 35 := @join r2416Packed 2416 r2416Den 2528 16 16 10 25 r2416G158 r2416G159
private theorem r2416S2560N32 : Budget r2416Packed 2416 r2416Den 2560 32 51 := @join r2416Packed 2416 r2416Den 2560 16 16 20 31 r2416G160 r2416G161
private theorem r2416S2592N32 : Budget r2416Packed 2416 r2416Den 2592 32 109 := @join r2416Packed 2416 r2416Den 2592 16 16 30 79 r2416G162 r2416G163
private theorem r2416S2624N32 : Budget r2416Packed 2416 r2416Den 2624 32 143 := @join r2416Packed 2416 r2416Den 2624 16 16 54 89 r2416G164 r2416G165
private theorem r2416S2656N32 : Budget r2416Packed 2416 r2416Den 2656 32 191 := @join r2416Packed 2416 r2416Den 2656 16 16 78 113 r2416G166 r2416G167
private theorem r2416S2688N20 : Budget r2416Packed 2416 r2416Den 2688 20 3 := @join r2416Packed 2416 r2416Den 2688 16 4 3 0 r2416G168 r2416G169
private theorem r2416S2304N64 : Budget r2416Packed 2416 r2416Den 2304 64 4 := @join r2416Packed 2416 r2416Den 2304 32 32 2 2 r2416S2304N32 r2416S2336N32
private theorem r2416S2368N64 : Budget r2416Packed 2416 r2416Den 2368 64 46 := @join r2416Packed 2416 r2416Den 2368 32 32 20 26 r2416S2368N32 r2416S2400N32
private theorem r2416S2432N64 : Budget r2416Packed 2416 r2416Den 2432 64 43 := @join r2416Packed 2416 r2416Den 2432 32 32 30 13 r2416S2432N32 r2416S2464N32
private theorem r2416S2496N64 : Budget r2416Packed 2416 r2416Den 2496 64 57 := @join r2416Packed 2416 r2416Den 2496 32 32 22 35 r2416S2496N32 r2416S2528N32
private theorem r2416S2560N64 : Budget r2416Packed 2416 r2416Den 2560 64 160 := @join r2416Packed 2416 r2416Den 2560 32 32 51 109 r2416S2560N32 r2416S2592N32
private theorem r2416S2624N64 : Budget r2416Packed 2416 r2416Den 2624 64 334 := @join r2416Packed 2416 r2416Den 2624 32 32 143 191 r2416S2624N32 r2416S2656N32
private theorem r2416S2304N128 : Budget r2416Packed 2416 r2416Den 2304 128 50 := @join r2416Packed 2416 r2416Den 2304 64 64 4 46 r2416S2304N64 r2416S2368N64
private theorem r2416S2432N128 : Budget r2416Packed 2416 r2416Den 2432 128 100 := @join r2416Packed 2416 r2416Den 2432 64 64 43 57 r2416S2432N64 r2416S2496N64
private theorem r2416S2560N128 : Budget r2416Packed 2416 r2416Den 2560 128 494 := @join r2416Packed 2416 r2416Den 2560 64 64 160 334 r2416S2560N64 r2416S2624N64
private theorem r2416S2304N256 : Budget r2416Packed 2416 r2416Den 2304 256 150 := @join r2416Packed 2416 r2416Den 2304 128 128 50 100 r2416S2304N128 r2416S2432N128
private theorem r2416S2560N148 : Budget r2416Packed 2416 r2416Den 2560 148 497 := @join r2416Packed 2416 r2416Den 2560 128 20 494 3 r2416S2560N128 r2416S2688N20
private theorem r2416S2304N404 : Budget r2416Packed 2416 r2416Den 2304 404 647 := @join r2416Packed 2416 r2416Den 2304 256 148 150 497 r2416S2304N256 r2416S2560N148
theorem r2416Part3 : Budget r2416Packed 2416 r2416Den 2304 404 647 := r2416S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
