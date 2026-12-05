import Round2uBatch2256Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2256G144 : Budget r2256Packed 2256 r2256Den 2304 16 3 := by decide +kernel
private theorem r2256G145 : Budget r2256Packed 2256 r2256Den 2320 16 4 := by decide +kernel
private theorem r2256G146 : Budget r2256Packed 2256 r2256Den 2336 16 2 := by decide +kernel
private theorem r2256G147 : Budget r2256Packed 2256 r2256Den 2352 16 1 := by decide +kernel
private theorem r2256G148 : Budget r2256Packed 2256 r2256Den 2368 16 1 := by decide +kernel
private theorem r2256G149 : Budget r2256Packed 2256 r2256Den 2384 16 1 := by decide +kernel
private theorem r2256G150 : Budget r2256Packed 2256 r2256Den 2400 16 1 := by decide +kernel
private theorem r2256G151 : Budget r2256Packed 2256 r2256Den 2416 16 1 := by decide +kernel
private theorem r2256G152 : Budget r2256Packed 2256 r2256Den 2432 16 1 := by decide +kernel
private theorem r2256G153 : Budget r2256Packed 2256 r2256Den 2448 16 1 := by decide +kernel
private theorem r2256G154 : Budget r2256Packed 2256 r2256Den 2464 16 1 := by decide +kernel
private theorem r2256G155 : Budget r2256Packed 2256 r2256Den 2480 16 1 := by decide +kernel
private theorem r2256G156 : Budget r2256Packed 2256 r2256Den 2496 16 1 := by decide +kernel
private theorem r2256G157 : Budget r2256Packed 2256 r2256Den 2512 16 1 := by decide +kernel
private theorem r2256G158 : Budget r2256Packed 2256 r2256Den 2528 16 1 := by decide +kernel
private theorem r2256G159 : Budget r2256Packed 2256 r2256Den 2544 16 1 := by decide +kernel
private theorem r2256G160 : Budget r2256Packed 2256 r2256Den 2560 16 1 := by decide +kernel
private theorem r2256G161 : Budget r2256Packed 2256 r2256Den 2576 16 1 := by decide +kernel
private theorem r2256G162 : Budget r2256Packed 2256 r2256Den 2592 16 1 := by decide +kernel
private theorem r2256G163 : Budget r2256Packed 2256 r2256Den 2608 16 2 := by decide +kernel
private theorem r2256G164 : Budget r2256Packed 2256 r2256Den 2624 16 1 := by decide +kernel
private theorem r2256G165 : Budget r2256Packed 2256 r2256Den 2640 16 2 := by decide +kernel
private theorem r2256G166 : Budget r2256Packed 2256 r2256Den 2656 16 3 := by decide +kernel
private theorem r2256G167 : Budget r2256Packed 2256 r2256Den 2672 16 2 := by decide +kernel
private theorem r2256G168 : Budget r2256Packed 2256 r2256Den 2688 16 1 := by decide +kernel
private theorem r2256G169 : Budget r2256Packed 2256 r2256Den 2704 4 0 := by decide +kernel
private theorem r2256S2304N32 : Budget r2256Packed 2256 r2256Den 2304 32 7 := @join r2256Packed 2256 r2256Den 2304 16 16 3 4 r2256G144 r2256G145
private theorem r2256S2336N32 : Budget r2256Packed 2256 r2256Den 2336 32 3 := @join r2256Packed 2256 r2256Den 2336 16 16 2 1 r2256G146 r2256G147
private theorem r2256S2368N32 : Budget r2256Packed 2256 r2256Den 2368 32 2 := @join r2256Packed 2256 r2256Den 2368 16 16 1 1 r2256G148 r2256G149
private theorem r2256S2400N32 : Budget r2256Packed 2256 r2256Den 2400 32 2 := @join r2256Packed 2256 r2256Den 2400 16 16 1 1 r2256G150 r2256G151
private theorem r2256S2432N32 : Budget r2256Packed 2256 r2256Den 2432 32 2 := @join r2256Packed 2256 r2256Den 2432 16 16 1 1 r2256G152 r2256G153
private theorem r2256S2464N32 : Budget r2256Packed 2256 r2256Den 2464 32 2 := @join r2256Packed 2256 r2256Den 2464 16 16 1 1 r2256G154 r2256G155
private theorem r2256S2496N32 : Budget r2256Packed 2256 r2256Den 2496 32 2 := @join r2256Packed 2256 r2256Den 2496 16 16 1 1 r2256G156 r2256G157
private theorem r2256S2528N32 : Budget r2256Packed 2256 r2256Den 2528 32 2 := @join r2256Packed 2256 r2256Den 2528 16 16 1 1 r2256G158 r2256G159
private theorem r2256S2560N32 : Budget r2256Packed 2256 r2256Den 2560 32 2 := @join r2256Packed 2256 r2256Den 2560 16 16 1 1 r2256G160 r2256G161
private theorem r2256S2592N32 : Budget r2256Packed 2256 r2256Den 2592 32 3 := @join r2256Packed 2256 r2256Den 2592 16 16 1 2 r2256G162 r2256G163
private theorem r2256S2624N32 : Budget r2256Packed 2256 r2256Den 2624 32 3 := @join r2256Packed 2256 r2256Den 2624 16 16 1 2 r2256G164 r2256G165
private theorem r2256S2656N32 : Budget r2256Packed 2256 r2256Den 2656 32 5 := @join r2256Packed 2256 r2256Den 2656 16 16 3 2 r2256G166 r2256G167
private theorem r2256S2688N20 : Budget r2256Packed 2256 r2256Den 2688 20 1 := @join r2256Packed 2256 r2256Den 2688 16 4 1 0 r2256G168 r2256G169
private theorem r2256S2304N64 : Budget r2256Packed 2256 r2256Den 2304 64 10 := @join r2256Packed 2256 r2256Den 2304 32 32 7 3 r2256S2304N32 r2256S2336N32
private theorem r2256S2368N64 : Budget r2256Packed 2256 r2256Den 2368 64 4 := @join r2256Packed 2256 r2256Den 2368 32 32 2 2 r2256S2368N32 r2256S2400N32
private theorem r2256S2432N64 : Budget r2256Packed 2256 r2256Den 2432 64 4 := @join r2256Packed 2256 r2256Den 2432 32 32 2 2 r2256S2432N32 r2256S2464N32
private theorem r2256S2496N64 : Budget r2256Packed 2256 r2256Den 2496 64 4 := @join r2256Packed 2256 r2256Den 2496 32 32 2 2 r2256S2496N32 r2256S2528N32
private theorem r2256S2560N64 : Budget r2256Packed 2256 r2256Den 2560 64 5 := @join r2256Packed 2256 r2256Den 2560 32 32 2 3 r2256S2560N32 r2256S2592N32
private theorem r2256S2624N64 : Budget r2256Packed 2256 r2256Den 2624 64 8 := @join r2256Packed 2256 r2256Den 2624 32 32 3 5 r2256S2624N32 r2256S2656N32
private theorem r2256S2304N128 : Budget r2256Packed 2256 r2256Den 2304 128 14 := @join r2256Packed 2256 r2256Den 2304 64 64 10 4 r2256S2304N64 r2256S2368N64
private theorem r2256S2432N128 : Budget r2256Packed 2256 r2256Den 2432 128 8 := @join r2256Packed 2256 r2256Den 2432 64 64 4 4 r2256S2432N64 r2256S2496N64
private theorem r2256S2560N128 : Budget r2256Packed 2256 r2256Den 2560 128 13 := @join r2256Packed 2256 r2256Den 2560 64 64 5 8 r2256S2560N64 r2256S2624N64
private theorem r2256S2304N256 : Budget r2256Packed 2256 r2256Den 2304 256 22 := @join r2256Packed 2256 r2256Den 2304 128 128 14 8 r2256S2304N128 r2256S2432N128
private theorem r2256S2560N148 : Budget r2256Packed 2256 r2256Den 2560 148 14 := @join r2256Packed 2256 r2256Den 2560 128 20 13 1 r2256S2560N128 r2256S2688N20
private theorem r2256S2304N404 : Budget r2256Packed 2256 r2256Den 2304 404 36 := @join r2256Packed 2256 r2256Den 2304 256 148 22 14 r2256S2304N256 r2256S2560N148
theorem r2256Part3 : Budget r2256Packed 2256 r2256Den 2304 404 36 := r2256S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
