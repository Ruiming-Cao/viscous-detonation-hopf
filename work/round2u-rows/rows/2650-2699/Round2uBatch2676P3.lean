import Round2uBatch2676Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2676G144 : Budget r2676Packed 2676 r2676Den 2304 16 1 := by decide +kernel
private theorem r2676G145 : Budget r2676Packed 2676 r2676Den 2320 16 1 := by decide +kernel
private theorem r2676G146 : Budget r2676Packed 2676 r2676Den 2336 16 1 := by decide +kernel
private theorem r2676G147 : Budget r2676Packed 2676 r2676Den 2352 16 1 := by decide +kernel
private theorem r2676G148 : Budget r2676Packed 2676 r2676Den 2368 16 1 := by decide +kernel
private theorem r2676G149 : Budget r2676Packed 2676 r2676Den 2384 16 8 := by decide +kernel
private theorem r2676G150 : Budget r2676Packed 2676 r2676Den 2400 16 9 := by decide +kernel
private theorem r2676G151 : Budget r2676Packed 2676 r2676Den 2416 16 6 := by decide +kernel
private theorem r2676G152 : Budget r2676Packed 2676 r2676Den 2432 16 6 := by decide +kernel
private theorem r2676G153 : Budget r2676Packed 2676 r2676Den 2448 16 5 := by decide +kernel
private theorem r2676G154 : Budget r2676Packed 2676 r2676Den 2464 16 4 := by decide +kernel
private theorem r2676G155 : Budget r2676Packed 2676 r2676Den 2480 16 4 := by decide +kernel
private theorem r2676G156 : Budget r2676Packed 2676 r2676Den 2496 16 4 := by decide +kernel
private theorem r2676G157 : Budget r2676Packed 2676 r2676Den 2512 16 6 := by decide +kernel
private theorem r2676G158 : Budget r2676Packed 2676 r2676Den 2528 16 8 := by decide +kernel
private theorem r2676G159 : Budget r2676Packed 2676 r2676Den 2544 16 12 := by decide +kernel
private theorem r2676G160 : Budget r2676Packed 2676 r2676Den 2560 16 12 := by decide +kernel
private theorem r2676G161 : Budget r2676Packed 2676 r2676Den 2576 16 13 := by decide +kernel
private theorem r2676G162 : Budget r2676Packed 2676 r2676Den 2592 16 14 := by decide +kernel
private theorem r2676G163 : Budget r2676Packed 2676 r2676Den 2608 16 19 := by decide +kernel
private theorem r2676G164 : Budget r2676Packed 2676 r2676Den 2624 16 28 := by decide +kernel
private theorem r2676G165 : Budget r2676Packed 2676 r2676Den 2640 16 24 := by decide +kernel
private theorem r2676G166 : Budget r2676Packed 2676 r2676Den 2656 16 67 := by decide +kernel
private theorem r2676G167 : Budget r2676Packed 2676 r2676Den 2672 16 43 := by decide +kernel
private theorem r2676G168 : Budget r2676Packed 2676 r2676Den 2688 16 2 := by decide +kernel
private theorem r2676G169 : Budget r2676Packed 2676 r2676Den 2704 4 0 := by decide +kernel
private theorem r2676S2304N32 : Budget r2676Packed 2676 r2676Den 2304 32 2 := @join r2676Packed 2676 r2676Den 2304 16 16 1 1 r2676G144 r2676G145
private theorem r2676S2336N32 : Budget r2676Packed 2676 r2676Den 2336 32 2 := @join r2676Packed 2676 r2676Den 2336 16 16 1 1 r2676G146 r2676G147
private theorem r2676S2368N32 : Budget r2676Packed 2676 r2676Den 2368 32 9 := @join r2676Packed 2676 r2676Den 2368 16 16 1 8 r2676G148 r2676G149
private theorem r2676S2400N32 : Budget r2676Packed 2676 r2676Den 2400 32 15 := @join r2676Packed 2676 r2676Den 2400 16 16 9 6 r2676G150 r2676G151
private theorem r2676S2432N32 : Budget r2676Packed 2676 r2676Den 2432 32 11 := @join r2676Packed 2676 r2676Den 2432 16 16 6 5 r2676G152 r2676G153
private theorem r2676S2464N32 : Budget r2676Packed 2676 r2676Den 2464 32 8 := @join r2676Packed 2676 r2676Den 2464 16 16 4 4 r2676G154 r2676G155
private theorem r2676S2496N32 : Budget r2676Packed 2676 r2676Den 2496 32 10 := @join r2676Packed 2676 r2676Den 2496 16 16 4 6 r2676G156 r2676G157
private theorem r2676S2528N32 : Budget r2676Packed 2676 r2676Den 2528 32 20 := @join r2676Packed 2676 r2676Den 2528 16 16 8 12 r2676G158 r2676G159
private theorem r2676S2560N32 : Budget r2676Packed 2676 r2676Den 2560 32 25 := @join r2676Packed 2676 r2676Den 2560 16 16 12 13 r2676G160 r2676G161
private theorem r2676S2592N32 : Budget r2676Packed 2676 r2676Den 2592 32 33 := @join r2676Packed 2676 r2676Den 2592 16 16 14 19 r2676G162 r2676G163
private theorem r2676S2624N32 : Budget r2676Packed 2676 r2676Den 2624 32 52 := @join r2676Packed 2676 r2676Den 2624 16 16 28 24 r2676G164 r2676G165
private theorem r2676S2656N32 : Budget r2676Packed 2676 r2676Den 2656 32 110 := @join r2676Packed 2676 r2676Den 2656 16 16 67 43 r2676G166 r2676G167
private theorem r2676S2688N20 : Budget r2676Packed 2676 r2676Den 2688 20 2 := @join r2676Packed 2676 r2676Den 2688 16 4 2 0 r2676G168 r2676G169
private theorem r2676S2304N64 : Budget r2676Packed 2676 r2676Den 2304 64 4 := @join r2676Packed 2676 r2676Den 2304 32 32 2 2 r2676S2304N32 r2676S2336N32
private theorem r2676S2368N64 : Budget r2676Packed 2676 r2676Den 2368 64 24 := @join r2676Packed 2676 r2676Den 2368 32 32 9 15 r2676S2368N32 r2676S2400N32
private theorem r2676S2432N64 : Budget r2676Packed 2676 r2676Den 2432 64 19 := @join r2676Packed 2676 r2676Den 2432 32 32 11 8 r2676S2432N32 r2676S2464N32
private theorem r2676S2496N64 : Budget r2676Packed 2676 r2676Den 2496 64 30 := @join r2676Packed 2676 r2676Den 2496 32 32 10 20 r2676S2496N32 r2676S2528N32
private theorem r2676S2560N64 : Budget r2676Packed 2676 r2676Den 2560 64 58 := @join r2676Packed 2676 r2676Den 2560 32 32 25 33 r2676S2560N32 r2676S2592N32
private theorem r2676S2624N64 : Budget r2676Packed 2676 r2676Den 2624 64 162 := @join r2676Packed 2676 r2676Den 2624 32 32 52 110 r2676S2624N32 r2676S2656N32
private theorem r2676S2304N128 : Budget r2676Packed 2676 r2676Den 2304 128 28 := @join r2676Packed 2676 r2676Den 2304 64 64 4 24 r2676S2304N64 r2676S2368N64
private theorem r2676S2432N128 : Budget r2676Packed 2676 r2676Den 2432 128 49 := @join r2676Packed 2676 r2676Den 2432 64 64 19 30 r2676S2432N64 r2676S2496N64
private theorem r2676S2560N128 : Budget r2676Packed 2676 r2676Den 2560 128 220 := @join r2676Packed 2676 r2676Den 2560 64 64 58 162 r2676S2560N64 r2676S2624N64
private theorem r2676S2304N256 : Budget r2676Packed 2676 r2676Den 2304 256 77 := @join r2676Packed 2676 r2676Den 2304 128 128 28 49 r2676S2304N128 r2676S2432N128
private theorem r2676S2560N148 : Budget r2676Packed 2676 r2676Den 2560 148 222 := @join r2676Packed 2676 r2676Den 2560 128 20 220 2 r2676S2560N128 r2676S2688N20
private theorem r2676S2304N404 : Budget r2676Packed 2676 r2676Den 2304 404 299 := @join r2676Packed 2676 r2676Den 2304 256 148 77 222 r2676S2304N256 r2676S2560N148
theorem r2676Part3 : Budget r2676Packed 2676 r2676Den 2304 404 299 := r2676S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
