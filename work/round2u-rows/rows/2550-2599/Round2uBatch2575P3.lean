import Round2uBatch2575Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2575G144 : Budget r2575Packed 2575 r2575Den 2304 16 1 := by decide +kernel
private theorem r2575G145 : Budget r2575Packed 2575 r2575Den 2320 16 1 := by decide +kernel
private theorem r2575G146 : Budget r2575Packed 2575 r2575Den 2336 16 1 := by decide +kernel
private theorem r2575G147 : Budget r2575Packed 2575 r2575Den 2352 16 1 := by decide +kernel
private theorem r2575G148 : Budget r2575Packed 2575 r2575Den 2368 16 1 := by decide +kernel
private theorem r2575G149 : Budget r2575Packed 2575 r2575Den 2384 16 1 := by decide +kernel
private theorem r2575G150 : Budget r2575Packed 2575 r2575Den 2400 16 1 := by decide +kernel
private theorem r2575G151 : Budget r2575Packed 2575 r2575Den 2416 16 1 := by decide +kernel
private theorem r2575G152 : Budget r2575Packed 2575 r2575Den 2432 16 1 := by decide +kernel
private theorem r2575G153 : Budget r2575Packed 2575 r2575Den 2448 16 1 := by decide +kernel
private theorem r2575G154 : Budget r2575Packed 2575 r2575Den 2464 16 2 := by decide +kernel
private theorem r2575G155 : Budget r2575Packed 2575 r2575Den 2480 16 4 := by decide +kernel
private theorem r2575G156 : Budget r2575Packed 2575 r2575Den 2496 16 9 := by decide +kernel
private theorem r2575G157 : Budget r2575Packed 2575 r2575Den 2512 16 12 := by decide +kernel
private theorem r2575G158 : Budget r2575Packed 2575 r2575Den 2528 16 37 := by decide +kernel
private theorem r2575G159 : Budget r2575Packed 2575 r2575Den 2544 16 142 := by decide +kernel
private theorem r2575G160 : Budget r2575Packed 2575 r2575Den 2560 16 280 := by decide +kernel
private theorem r2575G161 : Budget r2575Packed 2575 r2575Den 2576 16 1 := by decide +kernel
private theorem r2575G162 : Budget r2575Packed 2575 r2575Den 2592 16 1 := by decide +kernel
private theorem r2575G163 : Budget r2575Packed 2575 r2575Den 2608 16 1 := by decide +kernel
private theorem r2575G164 : Budget r2575Packed 2575 r2575Den 2624 16 1 := by decide +kernel
private theorem r2575G165 : Budget r2575Packed 2575 r2575Den 2640 16 2 := by decide +kernel
private theorem r2575G166 : Budget r2575Packed 2575 r2575Den 2656 16 3 := by decide +kernel
private theorem r2575G167 : Budget r2575Packed 2575 r2575Den 2672 16 3 := by decide +kernel
private theorem r2575G168 : Budget r2575Packed 2575 r2575Den 2688 16 1 := by decide +kernel
private theorem r2575G169 : Budget r2575Packed 2575 r2575Den 2704 4 0 := by decide +kernel
private theorem r2575S2304N32 : Budget r2575Packed 2575 r2575Den 2304 32 2 := @join r2575Packed 2575 r2575Den 2304 16 16 1 1 r2575G144 r2575G145
private theorem r2575S2336N32 : Budget r2575Packed 2575 r2575Den 2336 32 2 := @join r2575Packed 2575 r2575Den 2336 16 16 1 1 r2575G146 r2575G147
private theorem r2575S2368N32 : Budget r2575Packed 2575 r2575Den 2368 32 2 := @join r2575Packed 2575 r2575Den 2368 16 16 1 1 r2575G148 r2575G149
private theorem r2575S2400N32 : Budget r2575Packed 2575 r2575Den 2400 32 2 := @join r2575Packed 2575 r2575Den 2400 16 16 1 1 r2575G150 r2575G151
private theorem r2575S2432N32 : Budget r2575Packed 2575 r2575Den 2432 32 2 := @join r2575Packed 2575 r2575Den 2432 16 16 1 1 r2575G152 r2575G153
private theorem r2575S2464N32 : Budget r2575Packed 2575 r2575Den 2464 32 6 := @join r2575Packed 2575 r2575Den 2464 16 16 2 4 r2575G154 r2575G155
private theorem r2575S2496N32 : Budget r2575Packed 2575 r2575Den 2496 32 21 := @join r2575Packed 2575 r2575Den 2496 16 16 9 12 r2575G156 r2575G157
private theorem r2575S2528N32 : Budget r2575Packed 2575 r2575Den 2528 32 179 := @join r2575Packed 2575 r2575Den 2528 16 16 37 142 r2575G158 r2575G159
private theorem r2575S2560N32 : Budget r2575Packed 2575 r2575Den 2560 32 281 := @join r2575Packed 2575 r2575Den 2560 16 16 280 1 r2575G160 r2575G161
private theorem r2575S2592N32 : Budget r2575Packed 2575 r2575Den 2592 32 2 := @join r2575Packed 2575 r2575Den 2592 16 16 1 1 r2575G162 r2575G163
private theorem r2575S2624N32 : Budget r2575Packed 2575 r2575Den 2624 32 3 := @join r2575Packed 2575 r2575Den 2624 16 16 1 2 r2575G164 r2575G165
private theorem r2575S2656N32 : Budget r2575Packed 2575 r2575Den 2656 32 6 := @join r2575Packed 2575 r2575Den 2656 16 16 3 3 r2575G166 r2575G167
private theorem r2575S2688N20 : Budget r2575Packed 2575 r2575Den 2688 20 1 := @join r2575Packed 2575 r2575Den 2688 16 4 1 0 r2575G168 r2575G169
private theorem r2575S2304N64 : Budget r2575Packed 2575 r2575Den 2304 64 4 := @join r2575Packed 2575 r2575Den 2304 32 32 2 2 r2575S2304N32 r2575S2336N32
private theorem r2575S2368N64 : Budget r2575Packed 2575 r2575Den 2368 64 4 := @join r2575Packed 2575 r2575Den 2368 32 32 2 2 r2575S2368N32 r2575S2400N32
private theorem r2575S2432N64 : Budget r2575Packed 2575 r2575Den 2432 64 8 := @join r2575Packed 2575 r2575Den 2432 32 32 2 6 r2575S2432N32 r2575S2464N32
private theorem r2575S2496N64 : Budget r2575Packed 2575 r2575Den 2496 64 200 := @join r2575Packed 2575 r2575Den 2496 32 32 21 179 r2575S2496N32 r2575S2528N32
private theorem r2575S2560N64 : Budget r2575Packed 2575 r2575Den 2560 64 283 := @join r2575Packed 2575 r2575Den 2560 32 32 281 2 r2575S2560N32 r2575S2592N32
private theorem r2575S2624N64 : Budget r2575Packed 2575 r2575Den 2624 64 9 := @join r2575Packed 2575 r2575Den 2624 32 32 3 6 r2575S2624N32 r2575S2656N32
private theorem r2575S2304N128 : Budget r2575Packed 2575 r2575Den 2304 128 8 := @join r2575Packed 2575 r2575Den 2304 64 64 4 4 r2575S2304N64 r2575S2368N64
private theorem r2575S2432N128 : Budget r2575Packed 2575 r2575Den 2432 128 208 := @join r2575Packed 2575 r2575Den 2432 64 64 8 200 r2575S2432N64 r2575S2496N64
private theorem r2575S2560N128 : Budget r2575Packed 2575 r2575Den 2560 128 292 := @join r2575Packed 2575 r2575Den 2560 64 64 283 9 r2575S2560N64 r2575S2624N64
private theorem r2575S2304N256 : Budget r2575Packed 2575 r2575Den 2304 256 216 := @join r2575Packed 2575 r2575Den 2304 128 128 8 208 r2575S2304N128 r2575S2432N128
private theorem r2575S2560N148 : Budget r2575Packed 2575 r2575Den 2560 148 293 := @join r2575Packed 2575 r2575Den 2560 128 20 292 1 r2575S2560N128 r2575S2688N20
private theorem r2575S2304N404 : Budget r2575Packed 2575 r2575Den 2304 404 509 := @join r2575Packed 2575 r2575Den 2304 256 148 216 293 r2575S2304N256 r2575S2560N148
theorem r2575Part3 : Budget r2575Packed 2575 r2575Den 2304 404 509 := r2575S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
