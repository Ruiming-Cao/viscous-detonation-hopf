import Round2uBatch2246Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2246G144 : Budget r2246Packed 2246 r2246Den 2304 16 9 := by decide +kernel
private theorem r2246G145 : Budget r2246Packed 2246 r2246Den 2320 16 8 := by decide +kernel
private theorem r2246G146 : Budget r2246Packed 2246 r2246Den 2336 16 3 := by decide +kernel
private theorem r2246G147 : Budget r2246Packed 2246 r2246Den 2352 16 4 := by decide +kernel
private theorem r2246G148 : Budget r2246Packed 2246 r2246Den 2368 16 2 := by decide +kernel
private theorem r2246G149 : Budget r2246Packed 2246 r2246Den 2384 16 2 := by decide +kernel
private theorem r2246G150 : Budget r2246Packed 2246 r2246Den 2400 16 2 := by decide +kernel
private theorem r2246G151 : Budget r2246Packed 2246 r2246Den 2416 16 1 := by decide +kernel
private theorem r2246G152 : Budget r2246Packed 2246 r2246Den 2432 16 1 := by decide +kernel
private theorem r2246G153 : Budget r2246Packed 2246 r2246Den 2448 16 1 := by decide +kernel
private theorem r2246G154 : Budget r2246Packed 2246 r2246Den 2464 16 1 := by decide +kernel
private theorem r2246G155 : Budget r2246Packed 2246 r2246Den 2480 16 1 := by decide +kernel
private theorem r2246G156 : Budget r2246Packed 2246 r2246Den 2496 16 1 := by decide +kernel
private theorem r2246G157 : Budget r2246Packed 2246 r2246Den 2512 16 1 := by decide +kernel
private theorem r2246G158 : Budget r2246Packed 2246 r2246Den 2528 16 1 := by decide +kernel
private theorem r2246G159 : Budget r2246Packed 2246 r2246Den 2544 16 1 := by decide +kernel
private theorem r2246G160 : Budget r2246Packed 2246 r2246Den 2560 16 2 := by decide +kernel
private theorem r2246G161 : Budget r2246Packed 2246 r2246Den 2576 16 2 := by decide +kernel
private theorem r2246G162 : Budget r2246Packed 2246 r2246Den 2592 16 2 := by decide +kernel
private theorem r2246G163 : Budget r2246Packed 2246 r2246Den 2608 16 3 := by decide +kernel
private theorem r2246G164 : Budget r2246Packed 2246 r2246Den 2624 16 4 := by decide +kernel
private theorem r2246G165 : Budget r2246Packed 2246 r2246Den 2640 16 8 := by decide +kernel
private theorem r2246G166 : Budget r2246Packed 2246 r2246Den 2656 16 7 := by decide +kernel
private theorem r2246G167 : Budget r2246Packed 2246 r2246Den 2672 16 7 := by decide +kernel
private theorem r2246G168 : Budget r2246Packed 2246 r2246Den 2688 16 1 := by decide +kernel
private theorem r2246G169 : Budget r2246Packed 2246 r2246Den 2704 4 0 := by decide +kernel
private theorem r2246S2304N32 : Budget r2246Packed 2246 r2246Den 2304 32 17 := @join r2246Packed 2246 r2246Den 2304 16 16 9 8 r2246G144 r2246G145
private theorem r2246S2336N32 : Budget r2246Packed 2246 r2246Den 2336 32 7 := @join r2246Packed 2246 r2246Den 2336 16 16 3 4 r2246G146 r2246G147
private theorem r2246S2368N32 : Budget r2246Packed 2246 r2246Den 2368 32 4 := @join r2246Packed 2246 r2246Den 2368 16 16 2 2 r2246G148 r2246G149
private theorem r2246S2400N32 : Budget r2246Packed 2246 r2246Den 2400 32 3 := @join r2246Packed 2246 r2246Den 2400 16 16 2 1 r2246G150 r2246G151
private theorem r2246S2432N32 : Budget r2246Packed 2246 r2246Den 2432 32 2 := @join r2246Packed 2246 r2246Den 2432 16 16 1 1 r2246G152 r2246G153
private theorem r2246S2464N32 : Budget r2246Packed 2246 r2246Den 2464 32 2 := @join r2246Packed 2246 r2246Den 2464 16 16 1 1 r2246G154 r2246G155
private theorem r2246S2496N32 : Budget r2246Packed 2246 r2246Den 2496 32 2 := @join r2246Packed 2246 r2246Den 2496 16 16 1 1 r2246G156 r2246G157
private theorem r2246S2528N32 : Budget r2246Packed 2246 r2246Den 2528 32 2 := @join r2246Packed 2246 r2246Den 2528 16 16 1 1 r2246G158 r2246G159
private theorem r2246S2560N32 : Budget r2246Packed 2246 r2246Den 2560 32 4 := @join r2246Packed 2246 r2246Den 2560 16 16 2 2 r2246G160 r2246G161
private theorem r2246S2592N32 : Budget r2246Packed 2246 r2246Den 2592 32 5 := @join r2246Packed 2246 r2246Den 2592 16 16 2 3 r2246G162 r2246G163
private theorem r2246S2624N32 : Budget r2246Packed 2246 r2246Den 2624 32 12 := @join r2246Packed 2246 r2246Den 2624 16 16 4 8 r2246G164 r2246G165
private theorem r2246S2656N32 : Budget r2246Packed 2246 r2246Den 2656 32 14 := @join r2246Packed 2246 r2246Den 2656 16 16 7 7 r2246G166 r2246G167
private theorem r2246S2688N20 : Budget r2246Packed 2246 r2246Den 2688 20 1 := @join r2246Packed 2246 r2246Den 2688 16 4 1 0 r2246G168 r2246G169
private theorem r2246S2304N64 : Budget r2246Packed 2246 r2246Den 2304 64 24 := @join r2246Packed 2246 r2246Den 2304 32 32 17 7 r2246S2304N32 r2246S2336N32
private theorem r2246S2368N64 : Budget r2246Packed 2246 r2246Den 2368 64 7 := @join r2246Packed 2246 r2246Den 2368 32 32 4 3 r2246S2368N32 r2246S2400N32
private theorem r2246S2432N64 : Budget r2246Packed 2246 r2246Den 2432 64 4 := @join r2246Packed 2246 r2246Den 2432 32 32 2 2 r2246S2432N32 r2246S2464N32
private theorem r2246S2496N64 : Budget r2246Packed 2246 r2246Den 2496 64 4 := @join r2246Packed 2246 r2246Den 2496 32 32 2 2 r2246S2496N32 r2246S2528N32
private theorem r2246S2560N64 : Budget r2246Packed 2246 r2246Den 2560 64 9 := @join r2246Packed 2246 r2246Den 2560 32 32 4 5 r2246S2560N32 r2246S2592N32
private theorem r2246S2624N64 : Budget r2246Packed 2246 r2246Den 2624 64 26 := @join r2246Packed 2246 r2246Den 2624 32 32 12 14 r2246S2624N32 r2246S2656N32
private theorem r2246S2304N128 : Budget r2246Packed 2246 r2246Den 2304 128 31 := @join r2246Packed 2246 r2246Den 2304 64 64 24 7 r2246S2304N64 r2246S2368N64
private theorem r2246S2432N128 : Budget r2246Packed 2246 r2246Den 2432 128 8 := @join r2246Packed 2246 r2246Den 2432 64 64 4 4 r2246S2432N64 r2246S2496N64
private theorem r2246S2560N128 : Budget r2246Packed 2246 r2246Den 2560 128 35 := @join r2246Packed 2246 r2246Den 2560 64 64 9 26 r2246S2560N64 r2246S2624N64
private theorem r2246S2304N256 : Budget r2246Packed 2246 r2246Den 2304 256 39 := @join r2246Packed 2246 r2246Den 2304 128 128 31 8 r2246S2304N128 r2246S2432N128
private theorem r2246S2560N148 : Budget r2246Packed 2246 r2246Den 2560 148 36 := @join r2246Packed 2246 r2246Den 2560 128 20 35 1 r2246S2560N128 r2246S2688N20
private theorem r2246S2304N404 : Budget r2246Packed 2246 r2246Den 2304 404 75 := @join r2246Packed 2246 r2246Den 2304 256 148 39 36 r2246S2304N256 r2246S2560N148
theorem r2246Part3 : Budget r2246Packed 2246 r2246Den 2304 404 75 := r2246S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
