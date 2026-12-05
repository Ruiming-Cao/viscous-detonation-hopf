import Round2uBatch2398Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2398G144 : Budget r2398Packed 2398 r2398Den 2304 16 1 := by decide +kernel
private theorem r2398G145 : Budget r2398Packed 2398 r2398Den 2320 16 1 := by decide +kernel
private theorem r2398G146 : Budget r2398Packed 2398 r2398Den 2336 16 1 := by decide +kernel
private theorem r2398G147 : Budget r2398Packed 2398 r2398Den 2352 16 2 := by decide +kernel
private theorem r2398G148 : Budget r2398Packed 2398 r2398Den 2368 16 5 := by decide +kernel
private theorem r2398G149 : Budget r2398Packed 2398 r2398Den 2384 16 86 := by decide +kernel
private theorem r2398G150 : Budget r2398Packed 2398 r2398Den 2400 16 41 := by decide +kernel
private theorem r2398G151 : Budget r2398Packed 2398 r2398Den 2416 16 46 := by decide +kernel
private theorem r2398G152 : Budget r2398Packed 2398 r2398Den 2432 16 38 := by decide +kernel
private theorem r2398G153 : Budget r2398Packed 2398 r2398Den 2448 16 22 := by decide +kernel
private theorem r2398G154 : Budget r2398Packed 2398 r2398Den 2464 16 17 := by decide +kernel
private theorem r2398G155 : Budget r2398Packed 2398 r2398Den 2480 16 18 := by decide +kernel
private theorem r2398G156 : Budget r2398Packed 2398 r2398Den 2496 16 36 := by decide +kernel
private theorem r2398G157 : Budget r2398Packed 2398 r2398Den 2512 16 40 := by decide +kernel
private theorem r2398G158 : Budget r2398Packed 2398 r2398Den 2528 16 28 := by decide +kernel
private theorem r2398G159 : Budget r2398Packed 2398 r2398Den 2544 16 56 := by decide +kernel
private theorem r2398G160 : Budget r2398Packed 2398 r2398Den 2560 16 66 := by decide +kernel
private theorem r2398G161 : Budget r2398Packed 2398 r2398Den 2576 16 80 := by decide +kernel
private theorem r2398G162 : Budget r2398Packed 2398 r2398Den 2592 16 94 := by decide +kernel
private theorem r2398G163 : Budget r2398Packed 2398 r2398Den 2608 16 159 := by decide +kernel
private theorem r2398G164 : Budget r2398Packed 2398 r2398Den 2624 16 81 := by decide +kernel
private theorem r2398G165 : Budget r2398Packed 2398 r2398Den 2640 16 119 := by decide +kernel
private theorem r2398G166 : Budget r2398Packed 2398 r2398Den 2656 16 274 := by decide +kernel
private theorem r2398G167 : Budget r2398Packed 2398 r2398Den 2672 16 248 := by decide +kernel
private theorem r2398G168 : Budget r2398Packed 2398 r2398Den 2688 16 8 := by decide +kernel
private theorem r2398G169 : Budget r2398Packed 2398 r2398Den 2704 4 0 := by decide +kernel
private theorem r2398S2304N32 : Budget r2398Packed 2398 r2398Den 2304 32 2 := @join r2398Packed 2398 r2398Den 2304 16 16 1 1 r2398G144 r2398G145
private theorem r2398S2336N32 : Budget r2398Packed 2398 r2398Den 2336 32 3 := @join r2398Packed 2398 r2398Den 2336 16 16 1 2 r2398G146 r2398G147
private theorem r2398S2368N32 : Budget r2398Packed 2398 r2398Den 2368 32 91 := @join r2398Packed 2398 r2398Den 2368 16 16 5 86 r2398G148 r2398G149
private theorem r2398S2400N32 : Budget r2398Packed 2398 r2398Den 2400 32 87 := @join r2398Packed 2398 r2398Den 2400 16 16 41 46 r2398G150 r2398G151
private theorem r2398S2432N32 : Budget r2398Packed 2398 r2398Den 2432 32 60 := @join r2398Packed 2398 r2398Den 2432 16 16 38 22 r2398G152 r2398G153
private theorem r2398S2464N32 : Budget r2398Packed 2398 r2398Den 2464 32 35 := @join r2398Packed 2398 r2398Den 2464 16 16 17 18 r2398G154 r2398G155
private theorem r2398S2496N32 : Budget r2398Packed 2398 r2398Den 2496 32 76 := @join r2398Packed 2398 r2398Den 2496 16 16 36 40 r2398G156 r2398G157
private theorem r2398S2528N32 : Budget r2398Packed 2398 r2398Den 2528 32 84 := @join r2398Packed 2398 r2398Den 2528 16 16 28 56 r2398G158 r2398G159
private theorem r2398S2560N32 : Budget r2398Packed 2398 r2398Den 2560 32 146 := @join r2398Packed 2398 r2398Den 2560 16 16 66 80 r2398G160 r2398G161
private theorem r2398S2592N32 : Budget r2398Packed 2398 r2398Den 2592 32 253 := @join r2398Packed 2398 r2398Den 2592 16 16 94 159 r2398G162 r2398G163
private theorem r2398S2624N32 : Budget r2398Packed 2398 r2398Den 2624 32 200 := @join r2398Packed 2398 r2398Den 2624 16 16 81 119 r2398G164 r2398G165
private theorem r2398S2656N32 : Budget r2398Packed 2398 r2398Den 2656 32 522 := @join r2398Packed 2398 r2398Den 2656 16 16 274 248 r2398G166 r2398G167
private theorem r2398S2688N20 : Budget r2398Packed 2398 r2398Den 2688 20 8 := @join r2398Packed 2398 r2398Den 2688 16 4 8 0 r2398G168 r2398G169
private theorem r2398S2304N64 : Budget r2398Packed 2398 r2398Den 2304 64 5 := @join r2398Packed 2398 r2398Den 2304 32 32 2 3 r2398S2304N32 r2398S2336N32
private theorem r2398S2368N64 : Budget r2398Packed 2398 r2398Den 2368 64 178 := @join r2398Packed 2398 r2398Den 2368 32 32 91 87 r2398S2368N32 r2398S2400N32
private theorem r2398S2432N64 : Budget r2398Packed 2398 r2398Den 2432 64 95 := @join r2398Packed 2398 r2398Den 2432 32 32 60 35 r2398S2432N32 r2398S2464N32
private theorem r2398S2496N64 : Budget r2398Packed 2398 r2398Den 2496 64 160 := @join r2398Packed 2398 r2398Den 2496 32 32 76 84 r2398S2496N32 r2398S2528N32
private theorem r2398S2560N64 : Budget r2398Packed 2398 r2398Den 2560 64 399 := @join r2398Packed 2398 r2398Den 2560 32 32 146 253 r2398S2560N32 r2398S2592N32
private theorem r2398S2624N64 : Budget r2398Packed 2398 r2398Den 2624 64 722 := @join r2398Packed 2398 r2398Den 2624 32 32 200 522 r2398S2624N32 r2398S2656N32
private theorem r2398S2304N128 : Budget r2398Packed 2398 r2398Den 2304 128 183 := @join r2398Packed 2398 r2398Den 2304 64 64 5 178 r2398S2304N64 r2398S2368N64
private theorem r2398S2432N128 : Budget r2398Packed 2398 r2398Den 2432 128 255 := @join r2398Packed 2398 r2398Den 2432 64 64 95 160 r2398S2432N64 r2398S2496N64
private theorem r2398S2560N128 : Budget r2398Packed 2398 r2398Den 2560 128 1121 := @join r2398Packed 2398 r2398Den 2560 64 64 399 722 r2398S2560N64 r2398S2624N64
private theorem r2398S2304N256 : Budget r2398Packed 2398 r2398Den 2304 256 438 := @join r2398Packed 2398 r2398Den 2304 128 128 183 255 r2398S2304N128 r2398S2432N128
private theorem r2398S2560N148 : Budget r2398Packed 2398 r2398Den 2560 148 1129 := @join r2398Packed 2398 r2398Den 2560 128 20 1121 8 r2398S2560N128 r2398S2688N20
private theorem r2398S2304N404 : Budget r2398Packed 2398 r2398Den 2304 404 1567 := @join r2398Packed 2398 r2398Den 2304 256 148 438 1129 r2398S2304N256 r2398S2560N148
theorem r2398Part3 : Budget r2398Packed 2398 r2398Den 2304 404 1567 := r2398S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
