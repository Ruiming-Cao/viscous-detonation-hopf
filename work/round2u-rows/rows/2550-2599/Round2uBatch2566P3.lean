import Round2uBatch2566Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2566G144 : Budget r2566Packed 2566 r2566Den 2304 16 1 := by decide +kernel
private theorem r2566G145 : Budget r2566Packed 2566 r2566Den 2320 16 1 := by decide +kernel
private theorem r2566G146 : Budget r2566Packed 2566 r2566Den 2336 16 1 := by decide +kernel
private theorem r2566G147 : Budget r2566Packed 2566 r2566Den 2352 16 1 := by decide +kernel
private theorem r2566G148 : Budget r2566Packed 2566 r2566Den 2368 16 6 := by decide +kernel
private theorem r2566G149 : Budget r2566Packed 2566 r2566Den 2384 16 240 := by decide +kernel
private theorem r2566G150 : Budget r2566Packed 2566 r2566Den 2400 16 103 := by decide +kernel
private theorem r2566G151 : Budget r2566Packed 2566 r2566Den 2416 16 96 := by decide +kernel
private theorem r2566G152 : Budget r2566Packed 2566 r2566Den 2432 16 55 := by decide +kernel
private theorem r2566G153 : Budget r2566Packed 2566 r2566Den 2448 16 49 := by decide +kernel
private theorem r2566G154 : Budget r2566Packed 2566 r2566Den 2464 16 50 := by decide +kernel
private theorem r2566G155 : Budget r2566Packed 2566 r2566Den 2480 16 74 := by decide +kernel
private theorem r2566G156 : Budget r2566Packed 2566 r2566Den 2496 16 36 := by decide +kernel
private theorem r2566G157 : Budget r2566Packed 2566 r2566Den 2512 16 110 := by decide +kernel
private theorem r2566G158 : Budget r2566Packed 2566 r2566Den 2528 16 135 := by decide +kernel
private theorem r2566G159 : Budget r2566Packed 2566 r2566Den 2544 16 206 := by decide +kernel
private theorem r2566G160 : Budget r2566Packed 2566 r2566Den 2560 16 253 := by decide +kernel
private theorem r2566G161 : Budget r2566Packed 2566 r2566Den 2576 16 136 := by decide +kernel
private theorem r2566G162 : Budget r2566Packed 2566 r2566Den 2592 16 279 := by decide +kernel
private theorem r2566G163 : Budget r2566Packed 2566 r2566Den 2608 16 512 := by decide +kernel
private theorem r2566G164 : Budget r2566Packed 2566 r2566Den 2624 16 296 := by decide +kernel
private theorem r2566G165 : Budget r2566Packed 2566 r2566Den 2640 16 642 := by decide +kernel
private theorem r2566G166 : Budget r2566Packed 2566 r2566Den 2656 16 903 := by decide +kernel
private theorem r2566G167 : Budget r2566Packed 2566 r2566Den 2672 16 608 := by decide +kernel
private theorem r2566G168 : Budget r2566Packed 2566 r2566Den 2688 16 17 := by decide +kernel
private theorem r2566G169 : Budget r2566Packed 2566 r2566Den 2704 4 0 := by decide +kernel
private theorem r2566S2304N32 : Budget r2566Packed 2566 r2566Den 2304 32 2 := @join r2566Packed 2566 r2566Den 2304 16 16 1 1 r2566G144 r2566G145
private theorem r2566S2336N32 : Budget r2566Packed 2566 r2566Den 2336 32 2 := @join r2566Packed 2566 r2566Den 2336 16 16 1 1 r2566G146 r2566G147
private theorem r2566S2368N32 : Budget r2566Packed 2566 r2566Den 2368 32 246 := @join r2566Packed 2566 r2566Den 2368 16 16 6 240 r2566G148 r2566G149
private theorem r2566S2400N32 : Budget r2566Packed 2566 r2566Den 2400 32 199 := @join r2566Packed 2566 r2566Den 2400 16 16 103 96 r2566G150 r2566G151
private theorem r2566S2432N32 : Budget r2566Packed 2566 r2566Den 2432 32 104 := @join r2566Packed 2566 r2566Den 2432 16 16 55 49 r2566G152 r2566G153
private theorem r2566S2464N32 : Budget r2566Packed 2566 r2566Den 2464 32 124 := @join r2566Packed 2566 r2566Den 2464 16 16 50 74 r2566G154 r2566G155
private theorem r2566S2496N32 : Budget r2566Packed 2566 r2566Den 2496 32 146 := @join r2566Packed 2566 r2566Den 2496 16 16 36 110 r2566G156 r2566G157
private theorem r2566S2528N32 : Budget r2566Packed 2566 r2566Den 2528 32 341 := @join r2566Packed 2566 r2566Den 2528 16 16 135 206 r2566G158 r2566G159
private theorem r2566S2560N32 : Budget r2566Packed 2566 r2566Den 2560 32 389 := @join r2566Packed 2566 r2566Den 2560 16 16 253 136 r2566G160 r2566G161
private theorem r2566S2592N32 : Budget r2566Packed 2566 r2566Den 2592 32 791 := @join r2566Packed 2566 r2566Den 2592 16 16 279 512 r2566G162 r2566G163
private theorem r2566S2624N32 : Budget r2566Packed 2566 r2566Den 2624 32 938 := @join r2566Packed 2566 r2566Den 2624 16 16 296 642 r2566G164 r2566G165
private theorem r2566S2656N32 : Budget r2566Packed 2566 r2566Den 2656 32 1511 := @join r2566Packed 2566 r2566Den 2656 16 16 903 608 r2566G166 r2566G167
private theorem r2566S2688N20 : Budget r2566Packed 2566 r2566Den 2688 20 17 := @join r2566Packed 2566 r2566Den 2688 16 4 17 0 r2566G168 r2566G169
private theorem r2566S2304N64 : Budget r2566Packed 2566 r2566Den 2304 64 4 := @join r2566Packed 2566 r2566Den 2304 32 32 2 2 r2566S2304N32 r2566S2336N32
private theorem r2566S2368N64 : Budget r2566Packed 2566 r2566Den 2368 64 445 := @join r2566Packed 2566 r2566Den 2368 32 32 246 199 r2566S2368N32 r2566S2400N32
private theorem r2566S2432N64 : Budget r2566Packed 2566 r2566Den 2432 64 228 := @join r2566Packed 2566 r2566Den 2432 32 32 104 124 r2566S2432N32 r2566S2464N32
private theorem r2566S2496N64 : Budget r2566Packed 2566 r2566Den 2496 64 487 := @join r2566Packed 2566 r2566Den 2496 32 32 146 341 r2566S2496N32 r2566S2528N32
private theorem r2566S2560N64 : Budget r2566Packed 2566 r2566Den 2560 64 1180 := @join r2566Packed 2566 r2566Den 2560 32 32 389 791 r2566S2560N32 r2566S2592N32
private theorem r2566S2624N64 : Budget r2566Packed 2566 r2566Den 2624 64 2449 := @join r2566Packed 2566 r2566Den 2624 32 32 938 1511 r2566S2624N32 r2566S2656N32
private theorem r2566S2304N128 : Budget r2566Packed 2566 r2566Den 2304 128 449 := @join r2566Packed 2566 r2566Den 2304 64 64 4 445 r2566S2304N64 r2566S2368N64
private theorem r2566S2432N128 : Budget r2566Packed 2566 r2566Den 2432 128 715 := @join r2566Packed 2566 r2566Den 2432 64 64 228 487 r2566S2432N64 r2566S2496N64
private theorem r2566S2560N128 : Budget r2566Packed 2566 r2566Den 2560 128 3629 := @join r2566Packed 2566 r2566Den 2560 64 64 1180 2449 r2566S2560N64 r2566S2624N64
private theorem r2566S2304N256 : Budget r2566Packed 2566 r2566Den 2304 256 1164 := @join r2566Packed 2566 r2566Den 2304 128 128 449 715 r2566S2304N128 r2566S2432N128
private theorem r2566S2560N148 : Budget r2566Packed 2566 r2566Den 2560 148 3646 := @join r2566Packed 2566 r2566Den 2560 128 20 3629 17 r2566S2560N128 r2566S2688N20
private theorem r2566S2304N404 : Budget r2566Packed 2566 r2566Den 2304 404 4810 := @join r2566Packed 2566 r2566Den 2304 256 148 1164 3646 r2566S2304N256 r2566S2560N148
theorem r2566Part3 : Budget r2566Packed 2566 r2566Den 2304 404 4810 := r2566S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
