import Round2uBatch2100Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2100G144 : Budget r2100Packed 2100 r2100Den 2304 16 1 := by decide +kernel
private theorem r2100G145 : Budget r2100Packed 2100 r2100Den 2320 16 1 := by decide +kernel
private theorem r2100G146 : Budget r2100Packed 2100 r2100Den 2336 16 1 := by decide +kernel
private theorem r2100G147 : Budget r2100Packed 2100 r2100Den 2352 16 1 := by decide +kernel
private theorem r2100G148 : Budget r2100Packed 2100 r2100Den 2368 16 1 := by decide +kernel
private theorem r2100G149 : Budget r2100Packed 2100 r2100Den 2384 16 1 := by decide +kernel
private theorem r2100G150 : Budget r2100Packed 2100 r2100Den 2400 16 1 := by decide +kernel
private theorem r2100G151 : Budget r2100Packed 2100 r2100Den 2416 16 1 := by decide +kernel
private theorem r2100G152 : Budget r2100Packed 2100 r2100Den 2432 16 1 := by decide +kernel
private theorem r2100G153 : Budget r2100Packed 2100 r2100Den 2448 16 1 := by decide +kernel
private theorem r2100G154 : Budget r2100Packed 2100 r2100Den 2464 16 1 := by decide +kernel
private theorem r2100G155 : Budget r2100Packed 2100 r2100Den 2480 16 1 := by decide +kernel
private theorem r2100G156 : Budget r2100Packed 2100 r2100Den 2496 16 1 := by decide +kernel
private theorem r2100G157 : Budget r2100Packed 2100 r2100Den 2512 16 1 := by decide +kernel
private theorem r2100G158 : Budget r2100Packed 2100 r2100Den 2528 16 1 := by decide +kernel
private theorem r2100G159 : Budget r2100Packed 2100 r2100Den 2544 16 1 := by decide +kernel
private theorem r2100G160 : Budget r2100Packed 2100 r2100Den 2560 16 1 := by decide +kernel
private theorem r2100G161 : Budget r2100Packed 2100 r2100Den 2576 16 1 := by decide +kernel
private theorem r2100G162 : Budget r2100Packed 2100 r2100Den 2592 16 1 := by decide +kernel
private theorem r2100G163 : Budget r2100Packed 2100 r2100Den 2608 16 1 := by decide +kernel
private theorem r2100G164 : Budget r2100Packed 2100 r2100Den 2624 16 1 := by decide +kernel
private theorem r2100G165 : Budget r2100Packed 2100 r2100Den 2640 16 1 := by decide +kernel
private theorem r2100G166 : Budget r2100Packed 2100 r2100Den 2656 16 1 := by decide +kernel
private theorem r2100G167 : Budget r2100Packed 2100 r2100Den 2672 16 1 := by decide +kernel
private theorem r2100G168 : Budget r2100Packed 2100 r2100Den 2688 16 1 := by decide +kernel
private theorem r2100G169 : Budget r2100Packed 2100 r2100Den 2704 4 0 := by decide +kernel
private theorem r2100S2304N32 : Budget r2100Packed 2100 r2100Den 2304 32 2 := @join r2100Packed 2100 r2100Den 2304 16 16 1 1 r2100G144 r2100G145
private theorem r2100S2336N32 : Budget r2100Packed 2100 r2100Den 2336 32 2 := @join r2100Packed 2100 r2100Den 2336 16 16 1 1 r2100G146 r2100G147
private theorem r2100S2368N32 : Budget r2100Packed 2100 r2100Den 2368 32 2 := @join r2100Packed 2100 r2100Den 2368 16 16 1 1 r2100G148 r2100G149
private theorem r2100S2400N32 : Budget r2100Packed 2100 r2100Den 2400 32 2 := @join r2100Packed 2100 r2100Den 2400 16 16 1 1 r2100G150 r2100G151
private theorem r2100S2432N32 : Budget r2100Packed 2100 r2100Den 2432 32 2 := @join r2100Packed 2100 r2100Den 2432 16 16 1 1 r2100G152 r2100G153
private theorem r2100S2464N32 : Budget r2100Packed 2100 r2100Den 2464 32 2 := @join r2100Packed 2100 r2100Den 2464 16 16 1 1 r2100G154 r2100G155
private theorem r2100S2496N32 : Budget r2100Packed 2100 r2100Den 2496 32 2 := @join r2100Packed 2100 r2100Den 2496 16 16 1 1 r2100G156 r2100G157
private theorem r2100S2528N32 : Budget r2100Packed 2100 r2100Den 2528 32 2 := @join r2100Packed 2100 r2100Den 2528 16 16 1 1 r2100G158 r2100G159
private theorem r2100S2560N32 : Budget r2100Packed 2100 r2100Den 2560 32 2 := @join r2100Packed 2100 r2100Den 2560 16 16 1 1 r2100G160 r2100G161
private theorem r2100S2592N32 : Budget r2100Packed 2100 r2100Den 2592 32 2 := @join r2100Packed 2100 r2100Den 2592 16 16 1 1 r2100G162 r2100G163
private theorem r2100S2624N32 : Budget r2100Packed 2100 r2100Den 2624 32 2 := @join r2100Packed 2100 r2100Den 2624 16 16 1 1 r2100G164 r2100G165
private theorem r2100S2656N32 : Budget r2100Packed 2100 r2100Den 2656 32 2 := @join r2100Packed 2100 r2100Den 2656 16 16 1 1 r2100G166 r2100G167
private theorem r2100S2688N20 : Budget r2100Packed 2100 r2100Den 2688 20 1 := @join r2100Packed 2100 r2100Den 2688 16 4 1 0 r2100G168 r2100G169
private theorem r2100S2304N64 : Budget r2100Packed 2100 r2100Den 2304 64 4 := @join r2100Packed 2100 r2100Den 2304 32 32 2 2 r2100S2304N32 r2100S2336N32
private theorem r2100S2368N64 : Budget r2100Packed 2100 r2100Den 2368 64 4 := @join r2100Packed 2100 r2100Den 2368 32 32 2 2 r2100S2368N32 r2100S2400N32
private theorem r2100S2432N64 : Budget r2100Packed 2100 r2100Den 2432 64 4 := @join r2100Packed 2100 r2100Den 2432 32 32 2 2 r2100S2432N32 r2100S2464N32
private theorem r2100S2496N64 : Budget r2100Packed 2100 r2100Den 2496 64 4 := @join r2100Packed 2100 r2100Den 2496 32 32 2 2 r2100S2496N32 r2100S2528N32
private theorem r2100S2560N64 : Budget r2100Packed 2100 r2100Den 2560 64 4 := @join r2100Packed 2100 r2100Den 2560 32 32 2 2 r2100S2560N32 r2100S2592N32
private theorem r2100S2624N64 : Budget r2100Packed 2100 r2100Den 2624 64 4 := @join r2100Packed 2100 r2100Den 2624 32 32 2 2 r2100S2624N32 r2100S2656N32
private theorem r2100S2304N128 : Budget r2100Packed 2100 r2100Den 2304 128 8 := @join r2100Packed 2100 r2100Den 2304 64 64 4 4 r2100S2304N64 r2100S2368N64
private theorem r2100S2432N128 : Budget r2100Packed 2100 r2100Den 2432 128 8 := @join r2100Packed 2100 r2100Den 2432 64 64 4 4 r2100S2432N64 r2100S2496N64
private theorem r2100S2560N128 : Budget r2100Packed 2100 r2100Den 2560 128 8 := @join r2100Packed 2100 r2100Den 2560 64 64 4 4 r2100S2560N64 r2100S2624N64
private theorem r2100S2304N256 : Budget r2100Packed 2100 r2100Den 2304 256 16 := @join r2100Packed 2100 r2100Den 2304 128 128 8 8 r2100S2304N128 r2100S2432N128
private theorem r2100S2560N148 : Budget r2100Packed 2100 r2100Den 2560 148 9 := @join r2100Packed 2100 r2100Den 2560 128 20 8 1 r2100S2560N128 r2100S2688N20
private theorem r2100S2304N404 : Budget r2100Packed 2100 r2100Den 2304 404 25 := @join r2100Packed 2100 r2100Den 2304 256 148 16 9 r2100S2304N256 r2100S2560N148
theorem r2100Part3 : Budget r2100Packed 2100 r2100Den 2304 404 25 := r2100S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
