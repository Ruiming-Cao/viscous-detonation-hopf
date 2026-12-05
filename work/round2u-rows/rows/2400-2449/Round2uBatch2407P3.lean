import Round2uBatch2407Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2407G144 : Budget r2407Packed 2407 r2407Den 2304 16 1 := by decide +kernel
private theorem r2407G145 : Budget r2407Packed 2407 r2407Den 2320 16 1 := by decide +kernel
private theorem r2407G146 : Budget r2407Packed 2407 r2407Den 2336 16 1 := by decide +kernel
private theorem r2407G147 : Budget r2407Packed 2407 r2407Den 2352 16 2 := by decide +kernel
private theorem r2407G148 : Budget r2407Packed 2407 r2407Den 2368 16 3 := by decide +kernel
private theorem r2407G149 : Budget r2407Packed 2407 r2407Den 2384 16 50 := by decide +kernel
private theorem r2407G150 : Budget r2407Packed 2407 r2407Den 2400 16 37 := by decide +kernel
private theorem r2407G151 : Budget r2407Packed 2407 r2407Den 2416 16 11 := by decide +kernel
private theorem r2407G152 : Budget r2407Packed 2407 r2407Den 2432 16 19 := by decide +kernel
private theorem r2407G153 : Budget r2407Packed 2407 r2407Den 2448 16 17 := by decide +kernel
private theorem r2407G154 : Budget r2407Packed 2407 r2407Den 2464 16 9 := by decide +kernel
private theorem r2407G155 : Budget r2407Packed 2407 r2407Den 2480 16 8 := by decide +kernel
private theorem r2407G156 : Budget r2407Packed 2407 r2407Den 2496 16 11 := by decide +kernel
private theorem r2407G157 : Budget r2407Packed 2407 r2407Den 2512 16 13 := by decide +kernel
private theorem r2407G158 : Budget r2407Packed 2407 r2407Den 2528 16 20 := by decide +kernel
private theorem r2407G159 : Budget r2407Packed 2407 r2407Den 2544 16 23 := by decide +kernel
private theorem r2407G160 : Budget r2407Packed 2407 r2407Den 2560 16 26 := by decide +kernel
private theorem r2407G161 : Budget r2407Packed 2407 r2407Den 2576 16 25 := by decide +kernel
private theorem r2407G162 : Budget r2407Packed 2407 r2407Den 2592 16 41 := by decide +kernel
private theorem r2407G163 : Budget r2407Packed 2407 r2407Den 2608 16 35 := by decide +kernel
private theorem r2407G164 : Budget r2407Packed 2407 r2407Den 2624 16 68 := by decide +kernel
private theorem r2407G165 : Budget r2407Packed 2407 r2407Den 2640 16 129 := by decide +kernel
private theorem r2407G166 : Budget r2407Packed 2407 r2407Den 2656 16 92 := by decide +kernel
private theorem r2407G167 : Budget r2407Packed 2407 r2407Den 2672 16 95 := by decide +kernel
private theorem r2407G168 : Budget r2407Packed 2407 r2407Den 2688 16 3 := by decide +kernel
private theorem r2407G169 : Budget r2407Packed 2407 r2407Den 2704 4 0 := by decide +kernel
private theorem r2407S2304N32 : Budget r2407Packed 2407 r2407Den 2304 32 2 := @join r2407Packed 2407 r2407Den 2304 16 16 1 1 r2407G144 r2407G145
private theorem r2407S2336N32 : Budget r2407Packed 2407 r2407Den 2336 32 3 := @join r2407Packed 2407 r2407Den 2336 16 16 1 2 r2407G146 r2407G147
private theorem r2407S2368N32 : Budget r2407Packed 2407 r2407Den 2368 32 53 := @join r2407Packed 2407 r2407Den 2368 16 16 3 50 r2407G148 r2407G149
private theorem r2407S2400N32 : Budget r2407Packed 2407 r2407Den 2400 32 48 := @join r2407Packed 2407 r2407Den 2400 16 16 37 11 r2407G150 r2407G151
private theorem r2407S2432N32 : Budget r2407Packed 2407 r2407Den 2432 32 36 := @join r2407Packed 2407 r2407Den 2432 16 16 19 17 r2407G152 r2407G153
private theorem r2407S2464N32 : Budget r2407Packed 2407 r2407Den 2464 32 17 := @join r2407Packed 2407 r2407Den 2464 16 16 9 8 r2407G154 r2407G155
private theorem r2407S2496N32 : Budget r2407Packed 2407 r2407Den 2496 32 24 := @join r2407Packed 2407 r2407Den 2496 16 16 11 13 r2407G156 r2407G157
private theorem r2407S2528N32 : Budget r2407Packed 2407 r2407Den 2528 32 43 := @join r2407Packed 2407 r2407Den 2528 16 16 20 23 r2407G158 r2407G159
private theorem r2407S2560N32 : Budget r2407Packed 2407 r2407Den 2560 32 51 := @join r2407Packed 2407 r2407Den 2560 16 16 26 25 r2407G160 r2407G161
private theorem r2407S2592N32 : Budget r2407Packed 2407 r2407Den 2592 32 76 := @join r2407Packed 2407 r2407Den 2592 16 16 41 35 r2407G162 r2407G163
private theorem r2407S2624N32 : Budget r2407Packed 2407 r2407Den 2624 32 197 := @join r2407Packed 2407 r2407Den 2624 16 16 68 129 r2407G164 r2407G165
private theorem r2407S2656N32 : Budget r2407Packed 2407 r2407Den 2656 32 187 := @join r2407Packed 2407 r2407Den 2656 16 16 92 95 r2407G166 r2407G167
private theorem r2407S2688N20 : Budget r2407Packed 2407 r2407Den 2688 20 3 := @join r2407Packed 2407 r2407Den 2688 16 4 3 0 r2407G168 r2407G169
private theorem r2407S2304N64 : Budget r2407Packed 2407 r2407Den 2304 64 5 := @join r2407Packed 2407 r2407Den 2304 32 32 2 3 r2407S2304N32 r2407S2336N32
private theorem r2407S2368N64 : Budget r2407Packed 2407 r2407Den 2368 64 101 := @join r2407Packed 2407 r2407Den 2368 32 32 53 48 r2407S2368N32 r2407S2400N32
private theorem r2407S2432N64 : Budget r2407Packed 2407 r2407Den 2432 64 53 := @join r2407Packed 2407 r2407Den 2432 32 32 36 17 r2407S2432N32 r2407S2464N32
private theorem r2407S2496N64 : Budget r2407Packed 2407 r2407Den 2496 64 67 := @join r2407Packed 2407 r2407Den 2496 32 32 24 43 r2407S2496N32 r2407S2528N32
private theorem r2407S2560N64 : Budget r2407Packed 2407 r2407Den 2560 64 127 := @join r2407Packed 2407 r2407Den 2560 32 32 51 76 r2407S2560N32 r2407S2592N32
private theorem r2407S2624N64 : Budget r2407Packed 2407 r2407Den 2624 64 384 := @join r2407Packed 2407 r2407Den 2624 32 32 197 187 r2407S2624N32 r2407S2656N32
private theorem r2407S2304N128 : Budget r2407Packed 2407 r2407Den 2304 128 106 := @join r2407Packed 2407 r2407Den 2304 64 64 5 101 r2407S2304N64 r2407S2368N64
private theorem r2407S2432N128 : Budget r2407Packed 2407 r2407Den 2432 128 120 := @join r2407Packed 2407 r2407Den 2432 64 64 53 67 r2407S2432N64 r2407S2496N64
private theorem r2407S2560N128 : Budget r2407Packed 2407 r2407Den 2560 128 511 := @join r2407Packed 2407 r2407Den 2560 64 64 127 384 r2407S2560N64 r2407S2624N64
private theorem r2407S2304N256 : Budget r2407Packed 2407 r2407Den 2304 256 226 := @join r2407Packed 2407 r2407Den 2304 128 128 106 120 r2407S2304N128 r2407S2432N128
private theorem r2407S2560N148 : Budget r2407Packed 2407 r2407Den 2560 148 514 := @join r2407Packed 2407 r2407Den 2560 128 20 511 3 r2407S2560N128 r2407S2688N20
private theorem r2407S2304N404 : Budget r2407Packed 2407 r2407Den 2304 404 740 := @join r2407Packed 2407 r2407Den 2304 256 148 226 514 r2407S2304N256 r2407S2560N148
theorem r2407Part3 : Budget r2407Packed 2407 r2407Den 2304 404 740 := r2407S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
