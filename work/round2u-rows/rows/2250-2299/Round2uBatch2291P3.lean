import Round2uBatch2291Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2291G144 : Budget r2291Packed 2291 r2291Den 2304 16 11 := by decide +kernel
private theorem r2291G145 : Budget r2291Packed 2291 r2291Den 2320 16 8 := by decide +kernel
private theorem r2291G146 : Budget r2291Packed 2291 r2291Den 2336 16 4 := by decide +kernel
private theorem r2291G147 : Budget r2291Packed 2291 r2291Den 2352 16 4 := by decide +kernel
private theorem r2291G148 : Budget r2291Packed 2291 r2291Den 2368 16 2 := by decide +kernel
private theorem r2291G149 : Budget r2291Packed 2291 r2291Den 2384 16 2 := by decide +kernel
private theorem r2291G150 : Budget r2291Packed 2291 r2291Den 2400 16 2 := by decide +kernel
private theorem r2291G151 : Budget r2291Packed 2291 r2291Den 2416 16 1 := by decide +kernel
private theorem r2291G152 : Budget r2291Packed 2291 r2291Den 2432 16 1 := by decide +kernel
private theorem r2291G153 : Budget r2291Packed 2291 r2291Den 2448 16 1 := by decide +kernel
private theorem r2291G154 : Budget r2291Packed 2291 r2291Den 2464 16 1 := by decide +kernel
private theorem r2291G155 : Budget r2291Packed 2291 r2291Den 2480 16 1 := by decide +kernel
private theorem r2291G156 : Budget r2291Packed 2291 r2291Den 2496 16 1 := by decide +kernel
private theorem r2291G157 : Budget r2291Packed 2291 r2291Den 2512 16 1 := by decide +kernel
private theorem r2291G158 : Budget r2291Packed 2291 r2291Den 2528 16 1 := by decide +kernel
private theorem r2291G159 : Budget r2291Packed 2291 r2291Den 2544 16 2 := by decide +kernel
private theorem r2291G160 : Budget r2291Packed 2291 r2291Den 2560 16 2 := by decide +kernel
private theorem r2291G161 : Budget r2291Packed 2291 r2291Den 2576 16 3 := by decide +kernel
private theorem r2291G162 : Budget r2291Packed 2291 r2291Den 2592 16 3 := by decide +kernel
private theorem r2291G163 : Budget r2291Packed 2291 r2291Den 2608 16 5 := by decide +kernel
private theorem r2291G164 : Budget r2291Packed 2291 r2291Den 2624 16 3 := by decide +kernel
private theorem r2291G165 : Budget r2291Packed 2291 r2291Den 2640 16 6 := by decide +kernel
private theorem r2291G166 : Budget r2291Packed 2291 r2291Den 2656 16 6 := by decide +kernel
private theorem r2291G167 : Budget r2291Packed 2291 r2291Den 2672 16 7 := by decide +kernel
private theorem r2291G168 : Budget r2291Packed 2291 r2291Den 2688 16 1 := by decide +kernel
private theorem r2291G169 : Budget r2291Packed 2291 r2291Den 2704 4 0 := by decide +kernel
private theorem r2291S2304N32 : Budget r2291Packed 2291 r2291Den 2304 32 19 := @join r2291Packed 2291 r2291Den 2304 16 16 11 8 r2291G144 r2291G145
private theorem r2291S2336N32 : Budget r2291Packed 2291 r2291Den 2336 32 8 := @join r2291Packed 2291 r2291Den 2336 16 16 4 4 r2291G146 r2291G147
private theorem r2291S2368N32 : Budget r2291Packed 2291 r2291Den 2368 32 4 := @join r2291Packed 2291 r2291Den 2368 16 16 2 2 r2291G148 r2291G149
private theorem r2291S2400N32 : Budget r2291Packed 2291 r2291Den 2400 32 3 := @join r2291Packed 2291 r2291Den 2400 16 16 2 1 r2291G150 r2291G151
private theorem r2291S2432N32 : Budget r2291Packed 2291 r2291Den 2432 32 2 := @join r2291Packed 2291 r2291Den 2432 16 16 1 1 r2291G152 r2291G153
private theorem r2291S2464N32 : Budget r2291Packed 2291 r2291Den 2464 32 2 := @join r2291Packed 2291 r2291Den 2464 16 16 1 1 r2291G154 r2291G155
private theorem r2291S2496N32 : Budget r2291Packed 2291 r2291Den 2496 32 2 := @join r2291Packed 2291 r2291Den 2496 16 16 1 1 r2291G156 r2291G157
private theorem r2291S2528N32 : Budget r2291Packed 2291 r2291Den 2528 32 3 := @join r2291Packed 2291 r2291Den 2528 16 16 1 2 r2291G158 r2291G159
private theorem r2291S2560N32 : Budget r2291Packed 2291 r2291Den 2560 32 5 := @join r2291Packed 2291 r2291Den 2560 16 16 2 3 r2291G160 r2291G161
private theorem r2291S2592N32 : Budget r2291Packed 2291 r2291Den 2592 32 8 := @join r2291Packed 2291 r2291Den 2592 16 16 3 5 r2291G162 r2291G163
private theorem r2291S2624N32 : Budget r2291Packed 2291 r2291Den 2624 32 9 := @join r2291Packed 2291 r2291Den 2624 16 16 3 6 r2291G164 r2291G165
private theorem r2291S2656N32 : Budget r2291Packed 2291 r2291Den 2656 32 13 := @join r2291Packed 2291 r2291Den 2656 16 16 6 7 r2291G166 r2291G167
private theorem r2291S2688N20 : Budget r2291Packed 2291 r2291Den 2688 20 1 := @join r2291Packed 2291 r2291Den 2688 16 4 1 0 r2291G168 r2291G169
private theorem r2291S2304N64 : Budget r2291Packed 2291 r2291Den 2304 64 27 := @join r2291Packed 2291 r2291Den 2304 32 32 19 8 r2291S2304N32 r2291S2336N32
private theorem r2291S2368N64 : Budget r2291Packed 2291 r2291Den 2368 64 7 := @join r2291Packed 2291 r2291Den 2368 32 32 4 3 r2291S2368N32 r2291S2400N32
private theorem r2291S2432N64 : Budget r2291Packed 2291 r2291Den 2432 64 4 := @join r2291Packed 2291 r2291Den 2432 32 32 2 2 r2291S2432N32 r2291S2464N32
private theorem r2291S2496N64 : Budget r2291Packed 2291 r2291Den 2496 64 5 := @join r2291Packed 2291 r2291Den 2496 32 32 2 3 r2291S2496N32 r2291S2528N32
private theorem r2291S2560N64 : Budget r2291Packed 2291 r2291Den 2560 64 13 := @join r2291Packed 2291 r2291Den 2560 32 32 5 8 r2291S2560N32 r2291S2592N32
private theorem r2291S2624N64 : Budget r2291Packed 2291 r2291Den 2624 64 22 := @join r2291Packed 2291 r2291Den 2624 32 32 9 13 r2291S2624N32 r2291S2656N32
private theorem r2291S2304N128 : Budget r2291Packed 2291 r2291Den 2304 128 34 := @join r2291Packed 2291 r2291Den 2304 64 64 27 7 r2291S2304N64 r2291S2368N64
private theorem r2291S2432N128 : Budget r2291Packed 2291 r2291Den 2432 128 9 := @join r2291Packed 2291 r2291Den 2432 64 64 4 5 r2291S2432N64 r2291S2496N64
private theorem r2291S2560N128 : Budget r2291Packed 2291 r2291Den 2560 128 35 := @join r2291Packed 2291 r2291Den 2560 64 64 13 22 r2291S2560N64 r2291S2624N64
private theorem r2291S2304N256 : Budget r2291Packed 2291 r2291Den 2304 256 43 := @join r2291Packed 2291 r2291Den 2304 128 128 34 9 r2291S2304N128 r2291S2432N128
private theorem r2291S2560N148 : Budget r2291Packed 2291 r2291Den 2560 148 36 := @join r2291Packed 2291 r2291Den 2560 128 20 35 1 r2291S2560N128 r2291S2688N20
private theorem r2291S2304N404 : Budget r2291Packed 2291 r2291Den 2304 404 79 := @join r2291Packed 2291 r2291Den 2304 256 148 43 36 r2291S2304N256 r2291S2560N148
theorem r2291Part3 : Budget r2291Packed 2291 r2291Den 2304 404 79 := r2291S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
