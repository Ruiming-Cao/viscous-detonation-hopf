import Round2uBatch2444Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2444G144 : Budget r2444Packed 2444 r2444Den 2304 16 1 := by decide +kernel
private theorem r2444G145 : Budget r2444Packed 2444 r2444Den 2320 16 1 := by decide +kernel
private theorem r2444G146 : Budget r2444Packed 2444 r2444Den 2336 16 1 := by decide +kernel
private theorem r2444G147 : Budget r2444Packed 2444 r2444Den 2352 16 1 := by decide +kernel
private theorem r2444G148 : Budget r2444Packed 2444 r2444Den 2368 16 1 := by decide +kernel
private theorem r2444G149 : Budget r2444Packed 2444 r2444Den 2384 16 45 := by decide +kernel
private theorem r2444G150 : Budget r2444Packed 2444 r2444Den 2400 16 21 := by decide +kernel
private theorem r2444G151 : Budget r2444Packed 2444 r2444Den 2416 16 19 := by decide +kernel
private theorem r2444G152 : Budget r2444Packed 2444 r2444Den 2432 16 16 := by decide +kernel
private theorem r2444G153 : Budget r2444Packed 2444 r2444Den 2448 16 14 := by decide +kernel
private theorem r2444G154 : Budget r2444Packed 2444 r2444Den 2464 16 11 := by decide +kernel
private theorem r2444G155 : Budget r2444Packed 2444 r2444Den 2480 16 17 := by decide +kernel
private theorem r2444G156 : Budget r2444Packed 2444 r2444Den 2496 16 17 := by decide +kernel
private theorem r2444G157 : Budget r2444Packed 2444 r2444Den 2512 16 24 := by decide +kernel
private theorem r2444G158 : Budget r2444Packed 2444 r2444Den 2528 16 16 := by decide +kernel
private theorem r2444G159 : Budget r2444Packed 2444 r2444Den 2544 16 24 := by decide +kernel
private theorem r2444G160 : Budget r2444Packed 2444 r2444Den 2560 16 53 := by decide +kernel
private theorem r2444G161 : Budget r2444Packed 2444 r2444Den 2576 16 58 := by decide +kernel
private theorem r2444G162 : Budget r2444Packed 2444 r2444Den 2592 16 50 := by decide +kernel
private theorem r2444G163 : Budget r2444Packed 2444 r2444Den 2608 16 72 := by decide +kernel
private theorem r2444G164 : Budget r2444Packed 2444 r2444Den 2624 16 102 := by decide +kernel
private theorem r2444G165 : Budget r2444Packed 2444 r2444Den 2640 16 113 := by decide +kernel
private theorem r2444G166 : Budget r2444Packed 2444 r2444Den 2656 16 79 := by decide +kernel
private theorem r2444G167 : Budget r2444Packed 2444 r2444Den 2672 16 110 := by decide +kernel
private theorem r2444G168 : Budget r2444Packed 2444 r2444Den 2688 16 6 := by decide +kernel
private theorem r2444G169 : Budget r2444Packed 2444 r2444Den 2704 4 0 := by decide +kernel
private theorem r2444S2304N32 : Budget r2444Packed 2444 r2444Den 2304 32 2 := @join r2444Packed 2444 r2444Den 2304 16 16 1 1 r2444G144 r2444G145
private theorem r2444S2336N32 : Budget r2444Packed 2444 r2444Den 2336 32 2 := @join r2444Packed 2444 r2444Den 2336 16 16 1 1 r2444G146 r2444G147
private theorem r2444S2368N32 : Budget r2444Packed 2444 r2444Den 2368 32 46 := @join r2444Packed 2444 r2444Den 2368 16 16 1 45 r2444G148 r2444G149
private theorem r2444S2400N32 : Budget r2444Packed 2444 r2444Den 2400 32 40 := @join r2444Packed 2444 r2444Den 2400 16 16 21 19 r2444G150 r2444G151
private theorem r2444S2432N32 : Budget r2444Packed 2444 r2444Den 2432 32 30 := @join r2444Packed 2444 r2444Den 2432 16 16 16 14 r2444G152 r2444G153
private theorem r2444S2464N32 : Budget r2444Packed 2444 r2444Den 2464 32 28 := @join r2444Packed 2444 r2444Den 2464 16 16 11 17 r2444G154 r2444G155
private theorem r2444S2496N32 : Budget r2444Packed 2444 r2444Den 2496 32 41 := @join r2444Packed 2444 r2444Den 2496 16 16 17 24 r2444G156 r2444G157
private theorem r2444S2528N32 : Budget r2444Packed 2444 r2444Den 2528 32 40 := @join r2444Packed 2444 r2444Den 2528 16 16 16 24 r2444G158 r2444G159
private theorem r2444S2560N32 : Budget r2444Packed 2444 r2444Den 2560 32 111 := @join r2444Packed 2444 r2444Den 2560 16 16 53 58 r2444G160 r2444G161
private theorem r2444S2592N32 : Budget r2444Packed 2444 r2444Den 2592 32 122 := @join r2444Packed 2444 r2444Den 2592 16 16 50 72 r2444G162 r2444G163
private theorem r2444S2624N32 : Budget r2444Packed 2444 r2444Den 2624 32 215 := @join r2444Packed 2444 r2444Den 2624 16 16 102 113 r2444G164 r2444G165
private theorem r2444S2656N32 : Budget r2444Packed 2444 r2444Den 2656 32 189 := @join r2444Packed 2444 r2444Den 2656 16 16 79 110 r2444G166 r2444G167
private theorem r2444S2688N20 : Budget r2444Packed 2444 r2444Den 2688 20 6 := @join r2444Packed 2444 r2444Den 2688 16 4 6 0 r2444G168 r2444G169
private theorem r2444S2304N64 : Budget r2444Packed 2444 r2444Den 2304 64 4 := @join r2444Packed 2444 r2444Den 2304 32 32 2 2 r2444S2304N32 r2444S2336N32
private theorem r2444S2368N64 : Budget r2444Packed 2444 r2444Den 2368 64 86 := @join r2444Packed 2444 r2444Den 2368 32 32 46 40 r2444S2368N32 r2444S2400N32
private theorem r2444S2432N64 : Budget r2444Packed 2444 r2444Den 2432 64 58 := @join r2444Packed 2444 r2444Den 2432 32 32 30 28 r2444S2432N32 r2444S2464N32
private theorem r2444S2496N64 : Budget r2444Packed 2444 r2444Den 2496 64 81 := @join r2444Packed 2444 r2444Den 2496 32 32 41 40 r2444S2496N32 r2444S2528N32
private theorem r2444S2560N64 : Budget r2444Packed 2444 r2444Den 2560 64 233 := @join r2444Packed 2444 r2444Den 2560 32 32 111 122 r2444S2560N32 r2444S2592N32
private theorem r2444S2624N64 : Budget r2444Packed 2444 r2444Den 2624 64 404 := @join r2444Packed 2444 r2444Den 2624 32 32 215 189 r2444S2624N32 r2444S2656N32
private theorem r2444S2304N128 : Budget r2444Packed 2444 r2444Den 2304 128 90 := @join r2444Packed 2444 r2444Den 2304 64 64 4 86 r2444S2304N64 r2444S2368N64
private theorem r2444S2432N128 : Budget r2444Packed 2444 r2444Den 2432 128 139 := @join r2444Packed 2444 r2444Den 2432 64 64 58 81 r2444S2432N64 r2444S2496N64
private theorem r2444S2560N128 : Budget r2444Packed 2444 r2444Den 2560 128 637 := @join r2444Packed 2444 r2444Den 2560 64 64 233 404 r2444S2560N64 r2444S2624N64
private theorem r2444S2304N256 : Budget r2444Packed 2444 r2444Den 2304 256 229 := @join r2444Packed 2444 r2444Den 2304 128 128 90 139 r2444S2304N128 r2444S2432N128
private theorem r2444S2560N148 : Budget r2444Packed 2444 r2444Den 2560 148 643 := @join r2444Packed 2444 r2444Den 2560 128 20 637 6 r2444S2560N128 r2444S2688N20
private theorem r2444S2304N404 : Budget r2444Packed 2444 r2444Den 2304 404 872 := @join r2444Packed 2444 r2444Den 2304 256 148 229 643 r2444S2304N256 r2444S2560N148
theorem r2444Part3 : Budget r2444Packed 2444 r2444Den 2304 404 872 := r2444S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
