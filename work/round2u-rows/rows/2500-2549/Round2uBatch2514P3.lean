import Round2uBatch2514Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2514G144 : Budget r2514Packed 2514 r2514Den 2304 16 1 := by decide +kernel
private theorem r2514G145 : Budget r2514Packed 2514 r2514Den 2320 16 1 := by decide +kernel
private theorem r2514G146 : Budget r2514Packed 2514 r2514Den 2336 16 1 := by decide +kernel
private theorem r2514G147 : Budget r2514Packed 2514 r2514Den 2352 16 1 := by decide +kernel
private theorem r2514G148 : Budget r2514Packed 2514 r2514Den 2368 16 4 := by decide +kernel
private theorem r2514G149 : Budget r2514Packed 2514 r2514Den 2384 16 407 := by decide +kernel
private theorem r2514G150 : Budget r2514Packed 2514 r2514Den 2400 16 278 := by decide +kernel
private theorem r2514G151 : Budget r2514Packed 2514 r2514Den 2416 16 159 := by decide +kernel
private theorem r2514G152 : Budget r2514Packed 2514 r2514Den 2432 16 173 := by decide +kernel
private theorem r2514G153 : Budget r2514Packed 2514 r2514Den 2448 16 108 := by decide +kernel
private theorem r2514G154 : Budget r2514Packed 2514 r2514Den 2464 16 84 := by decide +kernel
private theorem r2514G155 : Budget r2514Packed 2514 r2514Den 2480 16 130 := by decide +kernel
private theorem r2514G156 : Budget r2514Packed 2514 r2514Den 2496 16 179 := by decide +kernel
private theorem r2514G157 : Budget r2514Packed 2514 r2514Den 2512 16 116 := by decide +kernel
private theorem r2514G158 : Budget r2514Packed 2514 r2514Den 2528 16 142 := by decide +kernel
private theorem r2514G159 : Budget r2514Packed 2514 r2514Den 2544 16 177 := by decide +kernel
private theorem r2514G160 : Budget r2514Packed 2514 r2514Den 2560 16 166 := by decide +kernel
private theorem r2514G161 : Budget r2514Packed 2514 r2514Den 2576 16 337 := by decide +kernel
private theorem r2514G162 : Budget r2514Packed 2514 r2514Den 2592 16 414 := by decide +kernel
private theorem r2514G163 : Budget r2514Packed 2514 r2514Den 2608 16 517 := by decide +kernel
private theorem r2514G164 : Budget r2514Packed 2514 r2514Den 2624 16 446 := by decide +kernel
private theorem r2514G165 : Budget r2514Packed 2514 r2514Den 2640 16 1122 := by decide +kernel
private theorem r2514G166 : Budget r2514Packed 2514 r2514Den 2656 16 858 := by decide +kernel
private theorem r2514G167 : Budget r2514Packed 2514 r2514Den 2672 16 926 := by decide +kernel
private theorem r2514G168 : Budget r2514Packed 2514 r2514Den 2688 16 24 := by decide +kernel
private theorem r2514G169 : Budget r2514Packed 2514 r2514Den 2704 4 0 := by decide +kernel
private theorem r2514S2304N32 : Budget r2514Packed 2514 r2514Den 2304 32 2 := @join r2514Packed 2514 r2514Den 2304 16 16 1 1 r2514G144 r2514G145
private theorem r2514S2336N32 : Budget r2514Packed 2514 r2514Den 2336 32 2 := @join r2514Packed 2514 r2514Den 2336 16 16 1 1 r2514G146 r2514G147
private theorem r2514S2368N32 : Budget r2514Packed 2514 r2514Den 2368 32 411 := @join r2514Packed 2514 r2514Den 2368 16 16 4 407 r2514G148 r2514G149
private theorem r2514S2400N32 : Budget r2514Packed 2514 r2514Den 2400 32 437 := @join r2514Packed 2514 r2514Den 2400 16 16 278 159 r2514G150 r2514G151
private theorem r2514S2432N32 : Budget r2514Packed 2514 r2514Den 2432 32 281 := @join r2514Packed 2514 r2514Den 2432 16 16 173 108 r2514G152 r2514G153
private theorem r2514S2464N32 : Budget r2514Packed 2514 r2514Den 2464 32 214 := @join r2514Packed 2514 r2514Den 2464 16 16 84 130 r2514G154 r2514G155
private theorem r2514S2496N32 : Budget r2514Packed 2514 r2514Den 2496 32 295 := @join r2514Packed 2514 r2514Den 2496 16 16 179 116 r2514G156 r2514G157
private theorem r2514S2528N32 : Budget r2514Packed 2514 r2514Den 2528 32 319 := @join r2514Packed 2514 r2514Den 2528 16 16 142 177 r2514G158 r2514G159
private theorem r2514S2560N32 : Budget r2514Packed 2514 r2514Den 2560 32 503 := @join r2514Packed 2514 r2514Den 2560 16 16 166 337 r2514G160 r2514G161
private theorem r2514S2592N32 : Budget r2514Packed 2514 r2514Den 2592 32 931 := @join r2514Packed 2514 r2514Den 2592 16 16 414 517 r2514G162 r2514G163
private theorem r2514S2624N32 : Budget r2514Packed 2514 r2514Den 2624 32 1568 := @join r2514Packed 2514 r2514Den 2624 16 16 446 1122 r2514G164 r2514G165
private theorem r2514S2656N32 : Budget r2514Packed 2514 r2514Den 2656 32 1784 := @join r2514Packed 2514 r2514Den 2656 16 16 858 926 r2514G166 r2514G167
private theorem r2514S2688N20 : Budget r2514Packed 2514 r2514Den 2688 20 24 := @join r2514Packed 2514 r2514Den 2688 16 4 24 0 r2514G168 r2514G169
private theorem r2514S2304N64 : Budget r2514Packed 2514 r2514Den 2304 64 4 := @join r2514Packed 2514 r2514Den 2304 32 32 2 2 r2514S2304N32 r2514S2336N32
private theorem r2514S2368N64 : Budget r2514Packed 2514 r2514Den 2368 64 848 := @join r2514Packed 2514 r2514Den 2368 32 32 411 437 r2514S2368N32 r2514S2400N32
private theorem r2514S2432N64 : Budget r2514Packed 2514 r2514Den 2432 64 495 := @join r2514Packed 2514 r2514Den 2432 32 32 281 214 r2514S2432N32 r2514S2464N32
private theorem r2514S2496N64 : Budget r2514Packed 2514 r2514Den 2496 64 614 := @join r2514Packed 2514 r2514Den 2496 32 32 295 319 r2514S2496N32 r2514S2528N32
private theorem r2514S2560N64 : Budget r2514Packed 2514 r2514Den 2560 64 1434 := @join r2514Packed 2514 r2514Den 2560 32 32 503 931 r2514S2560N32 r2514S2592N32
private theorem r2514S2624N64 : Budget r2514Packed 2514 r2514Den 2624 64 3352 := @join r2514Packed 2514 r2514Den 2624 32 32 1568 1784 r2514S2624N32 r2514S2656N32
private theorem r2514S2304N128 : Budget r2514Packed 2514 r2514Den 2304 128 852 := @join r2514Packed 2514 r2514Den 2304 64 64 4 848 r2514S2304N64 r2514S2368N64
private theorem r2514S2432N128 : Budget r2514Packed 2514 r2514Den 2432 128 1109 := @join r2514Packed 2514 r2514Den 2432 64 64 495 614 r2514S2432N64 r2514S2496N64
private theorem r2514S2560N128 : Budget r2514Packed 2514 r2514Den 2560 128 4786 := @join r2514Packed 2514 r2514Den 2560 64 64 1434 3352 r2514S2560N64 r2514S2624N64
private theorem r2514S2304N256 : Budget r2514Packed 2514 r2514Den 2304 256 1961 := @join r2514Packed 2514 r2514Den 2304 128 128 852 1109 r2514S2304N128 r2514S2432N128
private theorem r2514S2560N148 : Budget r2514Packed 2514 r2514Den 2560 148 4810 := @join r2514Packed 2514 r2514Den 2560 128 20 4786 24 r2514S2560N128 r2514S2688N20
private theorem r2514S2304N404 : Budget r2514Packed 2514 r2514Den 2304 404 6771 := @join r2514Packed 2514 r2514Den 2304 256 148 1961 4810 r2514S2304N256 r2514S2560N148
theorem r2514Part3 : Budget r2514Packed 2514 r2514Den 2304 404 6771 := r2514S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
