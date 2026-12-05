import Round2uBatch2258Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2258G144 : Budget r2258Packed 2258 r2258Den 2304 16 17 := by decide +kernel
private theorem r2258G145 : Budget r2258Packed 2258 r2258Den 2320 16 13 := by decide +kernel
private theorem r2258G146 : Budget r2258Packed 2258 r2258Den 2336 16 7 := by decide +kernel
private theorem r2258G147 : Budget r2258Packed 2258 r2258Den 2352 16 3 := by decide +kernel
private theorem r2258G148 : Budget r2258Packed 2258 r2258Den 2368 16 3 := by decide +kernel
private theorem r2258G149 : Budget r2258Packed 2258 r2258Den 2384 16 2 := by decide +kernel
private theorem r2258G150 : Budget r2258Packed 2258 r2258Den 2400 16 2 := by decide +kernel
private theorem r2258G151 : Budget r2258Packed 2258 r2258Den 2416 16 1 := by decide +kernel
private theorem r2258G152 : Budget r2258Packed 2258 r2258Den 2432 16 1 := by decide +kernel
private theorem r2258G153 : Budget r2258Packed 2258 r2258Den 2448 16 1 := by decide +kernel
private theorem r2258G154 : Budget r2258Packed 2258 r2258Den 2464 16 1 := by decide +kernel
private theorem r2258G155 : Budget r2258Packed 2258 r2258Den 2480 16 2 := by decide +kernel
private theorem r2258G156 : Budget r2258Packed 2258 r2258Den 2496 16 2 := by decide +kernel
private theorem r2258G157 : Budget r2258Packed 2258 r2258Den 2512 16 2 := by decide +kernel
private theorem r2258G158 : Budget r2258Packed 2258 r2258Den 2528 16 1 := by decide +kernel
private theorem r2258G159 : Budget r2258Packed 2258 r2258Den 2544 16 2 := by decide +kernel
private theorem r2258G160 : Budget r2258Packed 2258 r2258Den 2560 16 2 := by decide +kernel
private theorem r2258G161 : Budget r2258Packed 2258 r2258Den 2576 16 3 := by decide +kernel
private theorem r2258G162 : Budget r2258Packed 2258 r2258Den 2592 16 5 := by decide +kernel
private theorem r2258G163 : Budget r2258Packed 2258 r2258Den 2608 16 4 := by decide +kernel
private theorem r2258G164 : Budget r2258Packed 2258 r2258Den 2624 16 5 := by decide +kernel
private theorem r2258G165 : Budget r2258Packed 2258 r2258Den 2640 16 7 := by decide +kernel
private theorem r2258G166 : Budget r2258Packed 2258 r2258Den 2656 16 6 := by decide +kernel
private theorem r2258G167 : Budget r2258Packed 2258 r2258Den 2672 16 6 := by decide +kernel
private theorem r2258G168 : Budget r2258Packed 2258 r2258Den 2688 16 1 := by decide +kernel
private theorem r2258G169 : Budget r2258Packed 2258 r2258Den 2704 4 0 := by decide +kernel
private theorem r2258S2304N32 : Budget r2258Packed 2258 r2258Den 2304 32 30 := @join r2258Packed 2258 r2258Den 2304 16 16 17 13 r2258G144 r2258G145
private theorem r2258S2336N32 : Budget r2258Packed 2258 r2258Den 2336 32 10 := @join r2258Packed 2258 r2258Den 2336 16 16 7 3 r2258G146 r2258G147
private theorem r2258S2368N32 : Budget r2258Packed 2258 r2258Den 2368 32 5 := @join r2258Packed 2258 r2258Den 2368 16 16 3 2 r2258G148 r2258G149
private theorem r2258S2400N32 : Budget r2258Packed 2258 r2258Den 2400 32 3 := @join r2258Packed 2258 r2258Den 2400 16 16 2 1 r2258G150 r2258G151
private theorem r2258S2432N32 : Budget r2258Packed 2258 r2258Den 2432 32 2 := @join r2258Packed 2258 r2258Den 2432 16 16 1 1 r2258G152 r2258G153
private theorem r2258S2464N32 : Budget r2258Packed 2258 r2258Den 2464 32 3 := @join r2258Packed 2258 r2258Den 2464 16 16 1 2 r2258G154 r2258G155
private theorem r2258S2496N32 : Budget r2258Packed 2258 r2258Den 2496 32 4 := @join r2258Packed 2258 r2258Den 2496 16 16 2 2 r2258G156 r2258G157
private theorem r2258S2528N32 : Budget r2258Packed 2258 r2258Den 2528 32 3 := @join r2258Packed 2258 r2258Den 2528 16 16 1 2 r2258G158 r2258G159
private theorem r2258S2560N32 : Budget r2258Packed 2258 r2258Den 2560 32 5 := @join r2258Packed 2258 r2258Den 2560 16 16 2 3 r2258G160 r2258G161
private theorem r2258S2592N32 : Budget r2258Packed 2258 r2258Den 2592 32 9 := @join r2258Packed 2258 r2258Den 2592 16 16 5 4 r2258G162 r2258G163
private theorem r2258S2624N32 : Budget r2258Packed 2258 r2258Den 2624 32 12 := @join r2258Packed 2258 r2258Den 2624 16 16 5 7 r2258G164 r2258G165
private theorem r2258S2656N32 : Budget r2258Packed 2258 r2258Den 2656 32 12 := @join r2258Packed 2258 r2258Den 2656 16 16 6 6 r2258G166 r2258G167
private theorem r2258S2688N20 : Budget r2258Packed 2258 r2258Den 2688 20 1 := @join r2258Packed 2258 r2258Den 2688 16 4 1 0 r2258G168 r2258G169
private theorem r2258S2304N64 : Budget r2258Packed 2258 r2258Den 2304 64 40 := @join r2258Packed 2258 r2258Den 2304 32 32 30 10 r2258S2304N32 r2258S2336N32
private theorem r2258S2368N64 : Budget r2258Packed 2258 r2258Den 2368 64 8 := @join r2258Packed 2258 r2258Den 2368 32 32 5 3 r2258S2368N32 r2258S2400N32
private theorem r2258S2432N64 : Budget r2258Packed 2258 r2258Den 2432 64 5 := @join r2258Packed 2258 r2258Den 2432 32 32 2 3 r2258S2432N32 r2258S2464N32
private theorem r2258S2496N64 : Budget r2258Packed 2258 r2258Den 2496 64 7 := @join r2258Packed 2258 r2258Den 2496 32 32 4 3 r2258S2496N32 r2258S2528N32
private theorem r2258S2560N64 : Budget r2258Packed 2258 r2258Den 2560 64 14 := @join r2258Packed 2258 r2258Den 2560 32 32 5 9 r2258S2560N32 r2258S2592N32
private theorem r2258S2624N64 : Budget r2258Packed 2258 r2258Den 2624 64 24 := @join r2258Packed 2258 r2258Den 2624 32 32 12 12 r2258S2624N32 r2258S2656N32
private theorem r2258S2304N128 : Budget r2258Packed 2258 r2258Den 2304 128 48 := @join r2258Packed 2258 r2258Den 2304 64 64 40 8 r2258S2304N64 r2258S2368N64
private theorem r2258S2432N128 : Budget r2258Packed 2258 r2258Den 2432 128 12 := @join r2258Packed 2258 r2258Den 2432 64 64 5 7 r2258S2432N64 r2258S2496N64
private theorem r2258S2560N128 : Budget r2258Packed 2258 r2258Den 2560 128 38 := @join r2258Packed 2258 r2258Den 2560 64 64 14 24 r2258S2560N64 r2258S2624N64
private theorem r2258S2304N256 : Budget r2258Packed 2258 r2258Den 2304 256 60 := @join r2258Packed 2258 r2258Den 2304 128 128 48 12 r2258S2304N128 r2258S2432N128
private theorem r2258S2560N148 : Budget r2258Packed 2258 r2258Den 2560 148 39 := @join r2258Packed 2258 r2258Den 2560 128 20 38 1 r2258S2560N128 r2258S2688N20
private theorem r2258S2304N404 : Budget r2258Packed 2258 r2258Den 2304 404 99 := @join r2258Packed 2258 r2258Den 2304 256 148 60 39 r2258S2304N256 r2258S2560N148
theorem r2258Part3 : Budget r2258Packed 2258 r2258Den 2304 404 99 := r2258S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
