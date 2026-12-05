import Round2uBatch2121Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2121G144 : Budget r2121Packed 2121 r2121Den 2304 16 1 := by decide +kernel
private theorem r2121G145 : Budget r2121Packed 2121 r2121Den 2320 16 1 := by decide +kernel
private theorem r2121G146 : Budget r2121Packed 2121 r2121Den 2336 16 1 := by decide +kernel
private theorem r2121G147 : Budget r2121Packed 2121 r2121Den 2352 16 1 := by decide +kernel
private theorem r2121G148 : Budget r2121Packed 2121 r2121Den 2368 16 1 := by decide +kernel
private theorem r2121G149 : Budget r2121Packed 2121 r2121Den 2384 16 1 := by decide +kernel
private theorem r2121G150 : Budget r2121Packed 2121 r2121Den 2400 16 1 := by decide +kernel
private theorem r2121G151 : Budget r2121Packed 2121 r2121Den 2416 16 1 := by decide +kernel
private theorem r2121G152 : Budget r2121Packed 2121 r2121Den 2432 16 1 := by decide +kernel
private theorem r2121G153 : Budget r2121Packed 2121 r2121Den 2448 16 1 := by decide +kernel
private theorem r2121G154 : Budget r2121Packed 2121 r2121Den 2464 16 1 := by decide +kernel
private theorem r2121G155 : Budget r2121Packed 2121 r2121Den 2480 16 1 := by decide +kernel
private theorem r2121G156 : Budget r2121Packed 2121 r2121Den 2496 16 1 := by decide +kernel
private theorem r2121G157 : Budget r2121Packed 2121 r2121Den 2512 16 1 := by decide +kernel
private theorem r2121G158 : Budget r2121Packed 2121 r2121Den 2528 16 1 := by decide +kernel
private theorem r2121G159 : Budget r2121Packed 2121 r2121Den 2544 16 1 := by decide +kernel
private theorem r2121G160 : Budget r2121Packed 2121 r2121Den 2560 16 1 := by decide +kernel
private theorem r2121G161 : Budget r2121Packed 2121 r2121Den 2576 16 1 := by decide +kernel
private theorem r2121G162 : Budget r2121Packed 2121 r2121Den 2592 16 1 := by decide +kernel
private theorem r2121G163 : Budget r2121Packed 2121 r2121Den 2608 16 1 := by decide +kernel
private theorem r2121G164 : Budget r2121Packed 2121 r2121Den 2624 16 1 := by decide +kernel
private theorem r2121G165 : Budget r2121Packed 2121 r2121Den 2640 16 1 := by decide +kernel
private theorem r2121G166 : Budget r2121Packed 2121 r2121Den 2656 16 1 := by decide +kernel
private theorem r2121G167 : Budget r2121Packed 2121 r2121Den 2672 16 1 := by decide +kernel
private theorem r2121G168 : Budget r2121Packed 2121 r2121Den 2688 16 1 := by decide +kernel
private theorem r2121G169 : Budget r2121Packed 2121 r2121Den 2704 4 0 := by decide +kernel
private theorem r2121S2304N32 : Budget r2121Packed 2121 r2121Den 2304 32 2 := @join r2121Packed 2121 r2121Den 2304 16 16 1 1 r2121G144 r2121G145
private theorem r2121S2336N32 : Budget r2121Packed 2121 r2121Den 2336 32 2 := @join r2121Packed 2121 r2121Den 2336 16 16 1 1 r2121G146 r2121G147
private theorem r2121S2368N32 : Budget r2121Packed 2121 r2121Den 2368 32 2 := @join r2121Packed 2121 r2121Den 2368 16 16 1 1 r2121G148 r2121G149
private theorem r2121S2400N32 : Budget r2121Packed 2121 r2121Den 2400 32 2 := @join r2121Packed 2121 r2121Den 2400 16 16 1 1 r2121G150 r2121G151
private theorem r2121S2432N32 : Budget r2121Packed 2121 r2121Den 2432 32 2 := @join r2121Packed 2121 r2121Den 2432 16 16 1 1 r2121G152 r2121G153
private theorem r2121S2464N32 : Budget r2121Packed 2121 r2121Den 2464 32 2 := @join r2121Packed 2121 r2121Den 2464 16 16 1 1 r2121G154 r2121G155
private theorem r2121S2496N32 : Budget r2121Packed 2121 r2121Den 2496 32 2 := @join r2121Packed 2121 r2121Den 2496 16 16 1 1 r2121G156 r2121G157
private theorem r2121S2528N32 : Budget r2121Packed 2121 r2121Den 2528 32 2 := @join r2121Packed 2121 r2121Den 2528 16 16 1 1 r2121G158 r2121G159
private theorem r2121S2560N32 : Budget r2121Packed 2121 r2121Den 2560 32 2 := @join r2121Packed 2121 r2121Den 2560 16 16 1 1 r2121G160 r2121G161
private theorem r2121S2592N32 : Budget r2121Packed 2121 r2121Den 2592 32 2 := @join r2121Packed 2121 r2121Den 2592 16 16 1 1 r2121G162 r2121G163
private theorem r2121S2624N32 : Budget r2121Packed 2121 r2121Den 2624 32 2 := @join r2121Packed 2121 r2121Den 2624 16 16 1 1 r2121G164 r2121G165
private theorem r2121S2656N32 : Budget r2121Packed 2121 r2121Den 2656 32 2 := @join r2121Packed 2121 r2121Den 2656 16 16 1 1 r2121G166 r2121G167
private theorem r2121S2688N20 : Budget r2121Packed 2121 r2121Den 2688 20 1 := @join r2121Packed 2121 r2121Den 2688 16 4 1 0 r2121G168 r2121G169
private theorem r2121S2304N64 : Budget r2121Packed 2121 r2121Den 2304 64 4 := @join r2121Packed 2121 r2121Den 2304 32 32 2 2 r2121S2304N32 r2121S2336N32
private theorem r2121S2368N64 : Budget r2121Packed 2121 r2121Den 2368 64 4 := @join r2121Packed 2121 r2121Den 2368 32 32 2 2 r2121S2368N32 r2121S2400N32
private theorem r2121S2432N64 : Budget r2121Packed 2121 r2121Den 2432 64 4 := @join r2121Packed 2121 r2121Den 2432 32 32 2 2 r2121S2432N32 r2121S2464N32
private theorem r2121S2496N64 : Budget r2121Packed 2121 r2121Den 2496 64 4 := @join r2121Packed 2121 r2121Den 2496 32 32 2 2 r2121S2496N32 r2121S2528N32
private theorem r2121S2560N64 : Budget r2121Packed 2121 r2121Den 2560 64 4 := @join r2121Packed 2121 r2121Den 2560 32 32 2 2 r2121S2560N32 r2121S2592N32
private theorem r2121S2624N64 : Budget r2121Packed 2121 r2121Den 2624 64 4 := @join r2121Packed 2121 r2121Den 2624 32 32 2 2 r2121S2624N32 r2121S2656N32
private theorem r2121S2304N128 : Budget r2121Packed 2121 r2121Den 2304 128 8 := @join r2121Packed 2121 r2121Den 2304 64 64 4 4 r2121S2304N64 r2121S2368N64
private theorem r2121S2432N128 : Budget r2121Packed 2121 r2121Den 2432 128 8 := @join r2121Packed 2121 r2121Den 2432 64 64 4 4 r2121S2432N64 r2121S2496N64
private theorem r2121S2560N128 : Budget r2121Packed 2121 r2121Den 2560 128 8 := @join r2121Packed 2121 r2121Den 2560 64 64 4 4 r2121S2560N64 r2121S2624N64
private theorem r2121S2304N256 : Budget r2121Packed 2121 r2121Den 2304 256 16 := @join r2121Packed 2121 r2121Den 2304 128 128 8 8 r2121S2304N128 r2121S2432N128
private theorem r2121S2560N148 : Budget r2121Packed 2121 r2121Den 2560 148 9 := @join r2121Packed 2121 r2121Den 2560 128 20 8 1 r2121S2560N128 r2121S2688N20
private theorem r2121S2304N404 : Budget r2121Packed 2121 r2121Den 2304 404 25 := @join r2121Packed 2121 r2121Den 2304 256 148 16 9 r2121S2304N256 r2121S2560N148
theorem r2121Part3 : Budget r2121Packed 2121 r2121Den 2304 404 25 := r2121S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
