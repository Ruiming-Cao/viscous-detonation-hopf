import Round2uBatch2454Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2454G144 : Budget r2454Packed 2454 r2454Den 2304 16 1 := by decide +kernel
private theorem r2454G145 : Budget r2454Packed 2454 r2454Den 2320 16 1 := by decide +kernel
private theorem r2454G146 : Budget r2454Packed 2454 r2454Den 2336 16 1 := by decide +kernel
private theorem r2454G147 : Budget r2454Packed 2454 r2454Den 2352 16 1 := by decide +kernel
private theorem r2454G148 : Budget r2454Packed 2454 r2454Den 2368 16 5 := by decide +kernel
private theorem r2454G149 : Budget r2454Packed 2454 r2454Den 2384 16 98 := by decide +kernel
private theorem r2454G150 : Budget r2454Packed 2454 r2454Den 2400 16 179 := by decide +kernel
private theorem r2454G151 : Budget r2454Packed 2454 r2454Den 2416 16 124 := by decide +kernel
private theorem r2454G152 : Budget r2454Packed 2454 r2454Den 2432 16 145 := by decide +kernel
private theorem r2454G153 : Budget r2454Packed 2454 r2454Den 2448 16 82 := by decide +kernel
private theorem r2454G154 : Budget r2454Packed 2454 r2454Den 2464 16 73 := by decide +kernel
private theorem r2454G155 : Budget r2454Packed 2454 r2454Den 2480 16 34 := by decide +kernel
private theorem r2454G156 : Budget r2454Packed 2454 r2454Den 2496 16 88 := by decide +kernel
private theorem r2454G157 : Budget r2454Packed 2454 r2454Den 2512 16 83 := by decide +kernel
private theorem r2454G158 : Budget r2454Packed 2454 r2454Den 2528 16 48 := by decide +kernel
private theorem r2454G159 : Budget r2454Packed 2454 r2454Den 2544 16 116 := by decide +kernel
private theorem r2454G160 : Budget r2454Packed 2454 r2454Den 2560 16 124 := by decide +kernel
private theorem r2454G161 : Budget r2454Packed 2454 r2454Den 2576 16 237 := by decide +kernel
private theorem r2454G162 : Budget r2454Packed 2454 r2454Den 2592 16 304 := by decide +kernel
private theorem r2454G163 : Budget r2454Packed 2454 r2454Den 2608 16 397 := by decide +kernel
private theorem r2454G164 : Budget r2454Packed 2454 r2454Den 2624 16 547 := by decide +kernel
private theorem r2454G165 : Budget r2454Packed 2454 r2454Den 2640 16 387 := by decide +kernel
private theorem r2454G166 : Budget r2454Packed 2454 r2454Den 2656 16 656 := by decide +kernel
private theorem r2454G167 : Budget r2454Packed 2454 r2454Den 2672 16 592 := by decide +kernel
private theorem r2454G168 : Budget r2454Packed 2454 r2454Den 2688 16 21 := by decide +kernel
private theorem r2454G169 : Budget r2454Packed 2454 r2454Den 2704 4 0 := by decide +kernel
private theorem r2454S2304N32 : Budget r2454Packed 2454 r2454Den 2304 32 2 := @join r2454Packed 2454 r2454Den 2304 16 16 1 1 r2454G144 r2454G145
private theorem r2454S2336N32 : Budget r2454Packed 2454 r2454Den 2336 32 2 := @join r2454Packed 2454 r2454Den 2336 16 16 1 1 r2454G146 r2454G147
private theorem r2454S2368N32 : Budget r2454Packed 2454 r2454Den 2368 32 103 := @join r2454Packed 2454 r2454Den 2368 16 16 5 98 r2454G148 r2454G149
private theorem r2454S2400N32 : Budget r2454Packed 2454 r2454Den 2400 32 303 := @join r2454Packed 2454 r2454Den 2400 16 16 179 124 r2454G150 r2454G151
private theorem r2454S2432N32 : Budget r2454Packed 2454 r2454Den 2432 32 227 := @join r2454Packed 2454 r2454Den 2432 16 16 145 82 r2454G152 r2454G153
private theorem r2454S2464N32 : Budget r2454Packed 2454 r2454Den 2464 32 107 := @join r2454Packed 2454 r2454Den 2464 16 16 73 34 r2454G154 r2454G155
private theorem r2454S2496N32 : Budget r2454Packed 2454 r2454Den 2496 32 171 := @join r2454Packed 2454 r2454Den 2496 16 16 88 83 r2454G156 r2454G157
private theorem r2454S2528N32 : Budget r2454Packed 2454 r2454Den 2528 32 164 := @join r2454Packed 2454 r2454Den 2528 16 16 48 116 r2454G158 r2454G159
private theorem r2454S2560N32 : Budget r2454Packed 2454 r2454Den 2560 32 361 := @join r2454Packed 2454 r2454Den 2560 16 16 124 237 r2454G160 r2454G161
private theorem r2454S2592N32 : Budget r2454Packed 2454 r2454Den 2592 32 701 := @join r2454Packed 2454 r2454Den 2592 16 16 304 397 r2454G162 r2454G163
private theorem r2454S2624N32 : Budget r2454Packed 2454 r2454Den 2624 32 934 := @join r2454Packed 2454 r2454Den 2624 16 16 547 387 r2454G164 r2454G165
private theorem r2454S2656N32 : Budget r2454Packed 2454 r2454Den 2656 32 1248 := @join r2454Packed 2454 r2454Den 2656 16 16 656 592 r2454G166 r2454G167
private theorem r2454S2688N20 : Budget r2454Packed 2454 r2454Den 2688 20 21 := @join r2454Packed 2454 r2454Den 2688 16 4 21 0 r2454G168 r2454G169
private theorem r2454S2304N64 : Budget r2454Packed 2454 r2454Den 2304 64 4 := @join r2454Packed 2454 r2454Den 2304 32 32 2 2 r2454S2304N32 r2454S2336N32
private theorem r2454S2368N64 : Budget r2454Packed 2454 r2454Den 2368 64 406 := @join r2454Packed 2454 r2454Den 2368 32 32 103 303 r2454S2368N32 r2454S2400N32
private theorem r2454S2432N64 : Budget r2454Packed 2454 r2454Den 2432 64 334 := @join r2454Packed 2454 r2454Den 2432 32 32 227 107 r2454S2432N32 r2454S2464N32
private theorem r2454S2496N64 : Budget r2454Packed 2454 r2454Den 2496 64 335 := @join r2454Packed 2454 r2454Den 2496 32 32 171 164 r2454S2496N32 r2454S2528N32
private theorem r2454S2560N64 : Budget r2454Packed 2454 r2454Den 2560 64 1062 := @join r2454Packed 2454 r2454Den 2560 32 32 361 701 r2454S2560N32 r2454S2592N32
private theorem r2454S2624N64 : Budget r2454Packed 2454 r2454Den 2624 64 2182 := @join r2454Packed 2454 r2454Den 2624 32 32 934 1248 r2454S2624N32 r2454S2656N32
private theorem r2454S2304N128 : Budget r2454Packed 2454 r2454Den 2304 128 410 := @join r2454Packed 2454 r2454Den 2304 64 64 4 406 r2454S2304N64 r2454S2368N64
private theorem r2454S2432N128 : Budget r2454Packed 2454 r2454Den 2432 128 669 := @join r2454Packed 2454 r2454Den 2432 64 64 334 335 r2454S2432N64 r2454S2496N64
private theorem r2454S2560N128 : Budget r2454Packed 2454 r2454Den 2560 128 3244 := @join r2454Packed 2454 r2454Den 2560 64 64 1062 2182 r2454S2560N64 r2454S2624N64
private theorem r2454S2304N256 : Budget r2454Packed 2454 r2454Den 2304 256 1079 := @join r2454Packed 2454 r2454Den 2304 128 128 410 669 r2454S2304N128 r2454S2432N128
private theorem r2454S2560N148 : Budget r2454Packed 2454 r2454Den 2560 148 3265 := @join r2454Packed 2454 r2454Den 2560 128 20 3244 21 r2454S2560N128 r2454S2688N20
private theorem r2454S2304N404 : Budget r2454Packed 2454 r2454Den 2304 404 4344 := @join r2454Packed 2454 r2454Den 2304 256 148 1079 3265 r2454S2304N256 r2454S2560N148
theorem r2454Part3 : Budget r2454Packed 2454 r2454Den 2304 404 4344 := r2454S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
