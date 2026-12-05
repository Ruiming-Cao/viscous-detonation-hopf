import Round2uBatch2264Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2264G144 : Budget r2264Packed 2264 r2264Den 2304 16 2 := by decide +kernel
private theorem r2264G145 : Budget r2264Packed 2264 r2264Den 2320 16 2 := by decide +kernel
private theorem r2264G146 : Budget r2264Packed 2264 r2264Den 2336 16 2 := by decide +kernel
private theorem r2264G147 : Budget r2264Packed 2264 r2264Den 2352 16 1 := by decide +kernel
private theorem r2264G148 : Budget r2264Packed 2264 r2264Den 2368 16 2 := by decide +kernel
private theorem r2264G149 : Budget r2264Packed 2264 r2264Den 2384 16 1 := by decide +kernel
private theorem r2264G150 : Budget r2264Packed 2264 r2264Den 2400 16 1 := by decide +kernel
private theorem r2264G151 : Budget r2264Packed 2264 r2264Den 2416 16 1 := by decide +kernel
private theorem r2264G152 : Budget r2264Packed 2264 r2264Den 2432 16 1 := by decide +kernel
private theorem r2264G153 : Budget r2264Packed 2264 r2264Den 2448 16 1 := by decide +kernel
private theorem r2264G154 : Budget r2264Packed 2264 r2264Den 2464 16 1 := by decide +kernel
private theorem r2264G155 : Budget r2264Packed 2264 r2264Den 2480 16 1 := by decide +kernel
private theorem r2264G156 : Budget r2264Packed 2264 r2264Den 2496 16 1 := by decide +kernel
private theorem r2264G157 : Budget r2264Packed 2264 r2264Den 2512 16 1 := by decide +kernel
private theorem r2264G158 : Budget r2264Packed 2264 r2264Den 2528 16 1 := by decide +kernel
private theorem r2264G159 : Budget r2264Packed 2264 r2264Den 2544 16 1 := by decide +kernel
private theorem r2264G160 : Budget r2264Packed 2264 r2264Den 2560 16 1 := by decide +kernel
private theorem r2264G161 : Budget r2264Packed 2264 r2264Den 2576 16 1 := by decide +kernel
private theorem r2264G162 : Budget r2264Packed 2264 r2264Den 2592 16 1 := by decide +kernel
private theorem r2264G163 : Budget r2264Packed 2264 r2264Den 2608 16 2 := by decide +kernel
private theorem r2264G164 : Budget r2264Packed 2264 r2264Den 2624 16 2 := by decide +kernel
private theorem r2264G165 : Budget r2264Packed 2264 r2264Den 2640 16 3 := by decide +kernel
private theorem r2264G166 : Budget r2264Packed 2264 r2264Den 2656 16 3 := by decide +kernel
private theorem r2264G167 : Budget r2264Packed 2264 r2264Den 2672 16 3 := by decide +kernel
private theorem r2264G168 : Budget r2264Packed 2264 r2264Den 2688 16 1 := by decide +kernel
private theorem r2264G169 : Budget r2264Packed 2264 r2264Den 2704 4 0 := by decide +kernel
private theorem r2264S2304N32 : Budget r2264Packed 2264 r2264Den 2304 32 4 := @join r2264Packed 2264 r2264Den 2304 16 16 2 2 r2264G144 r2264G145
private theorem r2264S2336N32 : Budget r2264Packed 2264 r2264Den 2336 32 3 := @join r2264Packed 2264 r2264Den 2336 16 16 2 1 r2264G146 r2264G147
private theorem r2264S2368N32 : Budget r2264Packed 2264 r2264Den 2368 32 3 := @join r2264Packed 2264 r2264Den 2368 16 16 2 1 r2264G148 r2264G149
private theorem r2264S2400N32 : Budget r2264Packed 2264 r2264Den 2400 32 2 := @join r2264Packed 2264 r2264Den 2400 16 16 1 1 r2264G150 r2264G151
private theorem r2264S2432N32 : Budget r2264Packed 2264 r2264Den 2432 32 2 := @join r2264Packed 2264 r2264Den 2432 16 16 1 1 r2264G152 r2264G153
private theorem r2264S2464N32 : Budget r2264Packed 2264 r2264Den 2464 32 2 := @join r2264Packed 2264 r2264Den 2464 16 16 1 1 r2264G154 r2264G155
private theorem r2264S2496N32 : Budget r2264Packed 2264 r2264Den 2496 32 2 := @join r2264Packed 2264 r2264Den 2496 16 16 1 1 r2264G156 r2264G157
private theorem r2264S2528N32 : Budget r2264Packed 2264 r2264Den 2528 32 2 := @join r2264Packed 2264 r2264Den 2528 16 16 1 1 r2264G158 r2264G159
private theorem r2264S2560N32 : Budget r2264Packed 2264 r2264Den 2560 32 2 := @join r2264Packed 2264 r2264Den 2560 16 16 1 1 r2264G160 r2264G161
private theorem r2264S2592N32 : Budget r2264Packed 2264 r2264Den 2592 32 3 := @join r2264Packed 2264 r2264Den 2592 16 16 1 2 r2264G162 r2264G163
private theorem r2264S2624N32 : Budget r2264Packed 2264 r2264Den 2624 32 5 := @join r2264Packed 2264 r2264Den 2624 16 16 2 3 r2264G164 r2264G165
private theorem r2264S2656N32 : Budget r2264Packed 2264 r2264Den 2656 32 6 := @join r2264Packed 2264 r2264Den 2656 16 16 3 3 r2264G166 r2264G167
private theorem r2264S2688N20 : Budget r2264Packed 2264 r2264Den 2688 20 1 := @join r2264Packed 2264 r2264Den 2688 16 4 1 0 r2264G168 r2264G169
private theorem r2264S2304N64 : Budget r2264Packed 2264 r2264Den 2304 64 7 := @join r2264Packed 2264 r2264Den 2304 32 32 4 3 r2264S2304N32 r2264S2336N32
private theorem r2264S2368N64 : Budget r2264Packed 2264 r2264Den 2368 64 5 := @join r2264Packed 2264 r2264Den 2368 32 32 3 2 r2264S2368N32 r2264S2400N32
private theorem r2264S2432N64 : Budget r2264Packed 2264 r2264Den 2432 64 4 := @join r2264Packed 2264 r2264Den 2432 32 32 2 2 r2264S2432N32 r2264S2464N32
private theorem r2264S2496N64 : Budget r2264Packed 2264 r2264Den 2496 64 4 := @join r2264Packed 2264 r2264Den 2496 32 32 2 2 r2264S2496N32 r2264S2528N32
private theorem r2264S2560N64 : Budget r2264Packed 2264 r2264Den 2560 64 5 := @join r2264Packed 2264 r2264Den 2560 32 32 2 3 r2264S2560N32 r2264S2592N32
private theorem r2264S2624N64 : Budget r2264Packed 2264 r2264Den 2624 64 11 := @join r2264Packed 2264 r2264Den 2624 32 32 5 6 r2264S2624N32 r2264S2656N32
private theorem r2264S2304N128 : Budget r2264Packed 2264 r2264Den 2304 128 12 := @join r2264Packed 2264 r2264Den 2304 64 64 7 5 r2264S2304N64 r2264S2368N64
private theorem r2264S2432N128 : Budget r2264Packed 2264 r2264Den 2432 128 8 := @join r2264Packed 2264 r2264Den 2432 64 64 4 4 r2264S2432N64 r2264S2496N64
private theorem r2264S2560N128 : Budget r2264Packed 2264 r2264Den 2560 128 16 := @join r2264Packed 2264 r2264Den 2560 64 64 5 11 r2264S2560N64 r2264S2624N64
private theorem r2264S2304N256 : Budget r2264Packed 2264 r2264Den 2304 256 20 := @join r2264Packed 2264 r2264Den 2304 128 128 12 8 r2264S2304N128 r2264S2432N128
private theorem r2264S2560N148 : Budget r2264Packed 2264 r2264Den 2560 148 17 := @join r2264Packed 2264 r2264Den 2560 128 20 16 1 r2264S2560N128 r2264S2688N20
private theorem r2264S2304N404 : Budget r2264Packed 2264 r2264Den 2304 404 37 := @join r2264Packed 2264 r2264Den 2304 256 148 20 17 r2264S2304N256 r2264S2560N148
theorem r2264Part3 : Budget r2264Packed 2264 r2264Den 2304 404 37 := r2264S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
