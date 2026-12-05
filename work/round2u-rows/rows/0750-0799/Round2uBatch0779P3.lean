import Round2uBatch0779Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0779G144 : Budget r0779Packed 779 r0779Den 2304 16 1 := by decide +kernel
private theorem r0779G145 : Budget r0779Packed 779 r0779Den 2320 16 1 := by decide +kernel
private theorem r0779G146 : Budget r0779Packed 779 r0779Den 2336 16 1 := by decide +kernel
private theorem r0779G147 : Budget r0779Packed 779 r0779Den 2352 16 1 := by decide +kernel
private theorem r0779G148 : Budget r0779Packed 779 r0779Den 2368 16 1 := by decide +kernel
private theorem r0779G149 : Budget r0779Packed 779 r0779Den 2384 16 1 := by decide +kernel
private theorem r0779G150 : Budget r0779Packed 779 r0779Den 2400 16 1 := by decide +kernel
private theorem r0779G151 : Budget r0779Packed 779 r0779Den 2416 16 1 := by decide +kernel
private theorem r0779G152 : Budget r0779Packed 779 r0779Den 2432 16 1 := by decide +kernel
private theorem r0779G153 : Budget r0779Packed 779 r0779Den 2448 16 1 := by decide +kernel
private theorem r0779G154 : Budget r0779Packed 779 r0779Den 2464 16 1 := by decide +kernel
private theorem r0779G155 : Budget r0779Packed 779 r0779Den 2480 16 1 := by decide +kernel
private theorem r0779G156 : Budget r0779Packed 779 r0779Den 2496 16 1 := by decide +kernel
private theorem r0779G157 : Budget r0779Packed 779 r0779Den 2512 16 1 := by decide +kernel
private theorem r0779G158 : Budget r0779Packed 779 r0779Den 2528 16 1 := by decide +kernel
private theorem r0779G159 : Budget r0779Packed 779 r0779Den 2544 16 1 := by decide +kernel
private theorem r0779G160 : Budget r0779Packed 779 r0779Den 2560 16 1 := by decide +kernel
private theorem r0779G161 : Budget r0779Packed 779 r0779Den 2576 16 1 := by decide +kernel
private theorem r0779G162 : Budget r0779Packed 779 r0779Den 2592 16 1 := by decide +kernel
private theorem r0779G163 : Budget r0779Packed 779 r0779Den 2608 16 1 := by decide +kernel
private theorem r0779G164 : Budget r0779Packed 779 r0779Den 2624 16 1 := by decide +kernel
private theorem r0779G165 : Budget r0779Packed 779 r0779Den 2640 16 1 := by decide +kernel
private theorem r0779G166 : Budget r0779Packed 779 r0779Den 2656 16 1 := by decide +kernel
private theorem r0779G167 : Budget r0779Packed 779 r0779Den 2672 16 1 := by decide +kernel
private theorem r0779G168 : Budget r0779Packed 779 r0779Den 2688 16 1 := by decide +kernel
private theorem r0779G169 : Budget r0779Packed 779 r0779Den 2704 4 0 := by decide +kernel
private theorem r0779S2304N32 : Budget r0779Packed 779 r0779Den 2304 32 2 := @join r0779Packed 779 r0779Den 2304 16 16 1 1 r0779G144 r0779G145
private theorem r0779S2336N32 : Budget r0779Packed 779 r0779Den 2336 32 2 := @join r0779Packed 779 r0779Den 2336 16 16 1 1 r0779G146 r0779G147
private theorem r0779S2368N32 : Budget r0779Packed 779 r0779Den 2368 32 2 := @join r0779Packed 779 r0779Den 2368 16 16 1 1 r0779G148 r0779G149
private theorem r0779S2400N32 : Budget r0779Packed 779 r0779Den 2400 32 2 := @join r0779Packed 779 r0779Den 2400 16 16 1 1 r0779G150 r0779G151
private theorem r0779S2432N32 : Budget r0779Packed 779 r0779Den 2432 32 2 := @join r0779Packed 779 r0779Den 2432 16 16 1 1 r0779G152 r0779G153
private theorem r0779S2464N32 : Budget r0779Packed 779 r0779Den 2464 32 2 := @join r0779Packed 779 r0779Den 2464 16 16 1 1 r0779G154 r0779G155
private theorem r0779S2496N32 : Budget r0779Packed 779 r0779Den 2496 32 2 := @join r0779Packed 779 r0779Den 2496 16 16 1 1 r0779G156 r0779G157
private theorem r0779S2528N32 : Budget r0779Packed 779 r0779Den 2528 32 2 := @join r0779Packed 779 r0779Den 2528 16 16 1 1 r0779G158 r0779G159
private theorem r0779S2560N32 : Budget r0779Packed 779 r0779Den 2560 32 2 := @join r0779Packed 779 r0779Den 2560 16 16 1 1 r0779G160 r0779G161
private theorem r0779S2592N32 : Budget r0779Packed 779 r0779Den 2592 32 2 := @join r0779Packed 779 r0779Den 2592 16 16 1 1 r0779G162 r0779G163
private theorem r0779S2624N32 : Budget r0779Packed 779 r0779Den 2624 32 2 := @join r0779Packed 779 r0779Den 2624 16 16 1 1 r0779G164 r0779G165
private theorem r0779S2656N32 : Budget r0779Packed 779 r0779Den 2656 32 2 := @join r0779Packed 779 r0779Den 2656 16 16 1 1 r0779G166 r0779G167
private theorem r0779S2688N20 : Budget r0779Packed 779 r0779Den 2688 20 1 := @join r0779Packed 779 r0779Den 2688 16 4 1 0 r0779G168 r0779G169
private theorem r0779S2304N64 : Budget r0779Packed 779 r0779Den 2304 64 4 := @join r0779Packed 779 r0779Den 2304 32 32 2 2 r0779S2304N32 r0779S2336N32
private theorem r0779S2368N64 : Budget r0779Packed 779 r0779Den 2368 64 4 := @join r0779Packed 779 r0779Den 2368 32 32 2 2 r0779S2368N32 r0779S2400N32
private theorem r0779S2432N64 : Budget r0779Packed 779 r0779Den 2432 64 4 := @join r0779Packed 779 r0779Den 2432 32 32 2 2 r0779S2432N32 r0779S2464N32
private theorem r0779S2496N64 : Budget r0779Packed 779 r0779Den 2496 64 4 := @join r0779Packed 779 r0779Den 2496 32 32 2 2 r0779S2496N32 r0779S2528N32
private theorem r0779S2560N64 : Budget r0779Packed 779 r0779Den 2560 64 4 := @join r0779Packed 779 r0779Den 2560 32 32 2 2 r0779S2560N32 r0779S2592N32
private theorem r0779S2624N64 : Budget r0779Packed 779 r0779Den 2624 64 4 := @join r0779Packed 779 r0779Den 2624 32 32 2 2 r0779S2624N32 r0779S2656N32
private theorem r0779S2304N128 : Budget r0779Packed 779 r0779Den 2304 128 8 := @join r0779Packed 779 r0779Den 2304 64 64 4 4 r0779S2304N64 r0779S2368N64
private theorem r0779S2432N128 : Budget r0779Packed 779 r0779Den 2432 128 8 := @join r0779Packed 779 r0779Den 2432 64 64 4 4 r0779S2432N64 r0779S2496N64
private theorem r0779S2560N128 : Budget r0779Packed 779 r0779Den 2560 128 8 := @join r0779Packed 779 r0779Den 2560 64 64 4 4 r0779S2560N64 r0779S2624N64
private theorem r0779S2304N256 : Budget r0779Packed 779 r0779Den 2304 256 16 := @join r0779Packed 779 r0779Den 2304 128 128 8 8 r0779S2304N128 r0779S2432N128
private theorem r0779S2560N148 : Budget r0779Packed 779 r0779Den 2560 148 9 := @join r0779Packed 779 r0779Den 2560 128 20 8 1 r0779S2560N128 r0779S2688N20
private theorem r0779S2304N404 : Budget r0779Packed 779 r0779Den 2304 404 25 := @join r0779Packed 779 r0779Den 2304 256 148 16 9 r0779S2304N256 r0779S2560N148
theorem r0779Part3 : Budget r0779Packed 779 r0779Den 2304 404 25 := r0779S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
