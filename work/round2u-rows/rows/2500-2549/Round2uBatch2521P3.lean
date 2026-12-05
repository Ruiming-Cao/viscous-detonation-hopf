import Round2uBatch2521Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2521G144 : Budget r2521Packed 2521 r2521Den 2304 16 1 := by decide +kernel
private theorem r2521G145 : Budget r2521Packed 2521 r2521Den 2320 16 1 := by decide +kernel
private theorem r2521G146 : Budget r2521Packed 2521 r2521Den 2336 16 1 := by decide +kernel
private theorem r2521G147 : Budget r2521Packed 2521 r2521Den 2352 16 1 := by decide +kernel
private theorem r2521G148 : Budget r2521Packed 2521 r2521Den 2368 16 6 := by decide +kernel
private theorem r2521G149 : Budget r2521Packed 2521 r2521Den 2384 16 191 := by decide +kernel
private theorem r2521G150 : Budget r2521Packed 2521 r2521Den 2400 16 131 := by decide +kernel
private theorem r2521G151 : Budget r2521Packed 2521 r2521Den 2416 16 92 := by decide +kernel
private theorem r2521G152 : Budget r2521Packed 2521 r2521Den 2432 16 54 := by decide +kernel
private theorem r2521G153 : Budget r2521Packed 2521 r2521Den 2448 16 68 := by decide +kernel
private theorem r2521G154 : Budget r2521Packed 2521 r2521Den 2464 16 45 := by decide +kernel
private theorem r2521G155 : Budget r2521Packed 2521 r2521Den 2480 16 57 := by decide +kernel
private theorem r2521G156 : Budget r2521Packed 2521 r2521Den 2496 16 71 := by decide +kernel
private theorem r2521G157 : Budget r2521Packed 2521 r2521Den 2512 16 97 := by decide +kernel
private theorem r2521G158 : Budget r2521Packed 2521 r2521Den 2528 16 67 := by decide +kernel
private theorem r2521G159 : Budget r2521Packed 2521 r2521Den 2544 16 86 := by decide +kernel
private theorem r2521G160 : Budget r2521Packed 2521 r2521Den 2560 16 124 := by decide +kernel
private theorem r2521G161 : Budget r2521Packed 2521 r2521Den 2576 16 219 := by decide +kernel
private theorem r2521G162 : Budget r2521Packed 2521 r2521Den 2592 16 140 := by decide +kernel
private theorem r2521G163 : Budget r2521Packed 2521 r2521Den 2608 16 183 := by decide +kernel
private theorem r2521G164 : Budget r2521Packed 2521 r2521Den 2624 16 400 := by decide +kernel
private theorem r2521G165 : Budget r2521Packed 2521 r2521Den 2640 16 460 := by decide +kernel
private theorem r2521G166 : Budget r2521Packed 2521 r2521Den 2656 16 463 := by decide +kernel
private theorem r2521G167 : Budget r2521Packed 2521 r2521Den 2672 16 324 := by decide +kernel
private theorem r2521G168 : Budget r2521Packed 2521 r2521Den 2688 16 15 := by decide +kernel
private theorem r2521G169 : Budget r2521Packed 2521 r2521Den 2704 4 0 := by decide +kernel
private theorem r2521S2304N32 : Budget r2521Packed 2521 r2521Den 2304 32 2 := @join r2521Packed 2521 r2521Den 2304 16 16 1 1 r2521G144 r2521G145
private theorem r2521S2336N32 : Budget r2521Packed 2521 r2521Den 2336 32 2 := @join r2521Packed 2521 r2521Den 2336 16 16 1 1 r2521G146 r2521G147
private theorem r2521S2368N32 : Budget r2521Packed 2521 r2521Den 2368 32 197 := @join r2521Packed 2521 r2521Den 2368 16 16 6 191 r2521G148 r2521G149
private theorem r2521S2400N32 : Budget r2521Packed 2521 r2521Den 2400 32 223 := @join r2521Packed 2521 r2521Den 2400 16 16 131 92 r2521G150 r2521G151
private theorem r2521S2432N32 : Budget r2521Packed 2521 r2521Den 2432 32 122 := @join r2521Packed 2521 r2521Den 2432 16 16 54 68 r2521G152 r2521G153
private theorem r2521S2464N32 : Budget r2521Packed 2521 r2521Den 2464 32 102 := @join r2521Packed 2521 r2521Den 2464 16 16 45 57 r2521G154 r2521G155
private theorem r2521S2496N32 : Budget r2521Packed 2521 r2521Den 2496 32 168 := @join r2521Packed 2521 r2521Den 2496 16 16 71 97 r2521G156 r2521G157
private theorem r2521S2528N32 : Budget r2521Packed 2521 r2521Den 2528 32 153 := @join r2521Packed 2521 r2521Den 2528 16 16 67 86 r2521G158 r2521G159
private theorem r2521S2560N32 : Budget r2521Packed 2521 r2521Den 2560 32 343 := @join r2521Packed 2521 r2521Den 2560 16 16 124 219 r2521G160 r2521G161
private theorem r2521S2592N32 : Budget r2521Packed 2521 r2521Den 2592 32 323 := @join r2521Packed 2521 r2521Den 2592 16 16 140 183 r2521G162 r2521G163
private theorem r2521S2624N32 : Budget r2521Packed 2521 r2521Den 2624 32 860 := @join r2521Packed 2521 r2521Den 2624 16 16 400 460 r2521G164 r2521G165
private theorem r2521S2656N32 : Budget r2521Packed 2521 r2521Den 2656 32 787 := @join r2521Packed 2521 r2521Den 2656 16 16 463 324 r2521G166 r2521G167
private theorem r2521S2688N20 : Budget r2521Packed 2521 r2521Den 2688 20 15 := @join r2521Packed 2521 r2521Den 2688 16 4 15 0 r2521G168 r2521G169
private theorem r2521S2304N64 : Budget r2521Packed 2521 r2521Den 2304 64 4 := @join r2521Packed 2521 r2521Den 2304 32 32 2 2 r2521S2304N32 r2521S2336N32
private theorem r2521S2368N64 : Budget r2521Packed 2521 r2521Den 2368 64 420 := @join r2521Packed 2521 r2521Den 2368 32 32 197 223 r2521S2368N32 r2521S2400N32
private theorem r2521S2432N64 : Budget r2521Packed 2521 r2521Den 2432 64 224 := @join r2521Packed 2521 r2521Den 2432 32 32 122 102 r2521S2432N32 r2521S2464N32
private theorem r2521S2496N64 : Budget r2521Packed 2521 r2521Den 2496 64 321 := @join r2521Packed 2521 r2521Den 2496 32 32 168 153 r2521S2496N32 r2521S2528N32
private theorem r2521S2560N64 : Budget r2521Packed 2521 r2521Den 2560 64 666 := @join r2521Packed 2521 r2521Den 2560 32 32 343 323 r2521S2560N32 r2521S2592N32
private theorem r2521S2624N64 : Budget r2521Packed 2521 r2521Den 2624 64 1647 := @join r2521Packed 2521 r2521Den 2624 32 32 860 787 r2521S2624N32 r2521S2656N32
private theorem r2521S2304N128 : Budget r2521Packed 2521 r2521Den 2304 128 424 := @join r2521Packed 2521 r2521Den 2304 64 64 4 420 r2521S2304N64 r2521S2368N64
private theorem r2521S2432N128 : Budget r2521Packed 2521 r2521Den 2432 128 545 := @join r2521Packed 2521 r2521Den 2432 64 64 224 321 r2521S2432N64 r2521S2496N64
private theorem r2521S2560N128 : Budget r2521Packed 2521 r2521Den 2560 128 2313 := @join r2521Packed 2521 r2521Den 2560 64 64 666 1647 r2521S2560N64 r2521S2624N64
private theorem r2521S2304N256 : Budget r2521Packed 2521 r2521Den 2304 256 969 := @join r2521Packed 2521 r2521Den 2304 128 128 424 545 r2521S2304N128 r2521S2432N128
private theorem r2521S2560N148 : Budget r2521Packed 2521 r2521Den 2560 148 2328 := @join r2521Packed 2521 r2521Den 2560 128 20 2313 15 r2521S2560N128 r2521S2688N20
private theorem r2521S2304N404 : Budget r2521Packed 2521 r2521Den 2304 404 3297 := @join r2521Packed 2521 r2521Den 2304 256 148 969 2328 r2521S2304N256 r2521S2560N148
theorem r2521Part3 : Budget r2521Packed 2521 r2521Den 2304 404 3297 := r2521S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
