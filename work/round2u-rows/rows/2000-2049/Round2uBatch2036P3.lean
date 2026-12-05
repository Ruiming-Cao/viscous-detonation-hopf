import Round2uBatch2036Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2036G144 : Budget r2036Packed 2036 r2036Den 2304 16 1 := by decide +kernel
private theorem r2036G145 : Budget r2036Packed 2036 r2036Den 2320 16 1 := by decide +kernel
private theorem r2036G146 : Budget r2036Packed 2036 r2036Den 2336 16 1 := by decide +kernel
private theorem r2036G147 : Budget r2036Packed 2036 r2036Den 2352 16 1 := by decide +kernel
private theorem r2036G148 : Budget r2036Packed 2036 r2036Den 2368 16 1 := by decide +kernel
private theorem r2036G149 : Budget r2036Packed 2036 r2036Den 2384 16 1 := by decide +kernel
private theorem r2036G150 : Budget r2036Packed 2036 r2036Den 2400 16 1 := by decide +kernel
private theorem r2036G151 : Budget r2036Packed 2036 r2036Den 2416 16 1 := by decide +kernel
private theorem r2036G152 : Budget r2036Packed 2036 r2036Den 2432 16 1 := by decide +kernel
private theorem r2036G153 : Budget r2036Packed 2036 r2036Den 2448 16 1 := by decide +kernel
private theorem r2036G154 : Budget r2036Packed 2036 r2036Den 2464 16 1 := by decide +kernel
private theorem r2036G155 : Budget r2036Packed 2036 r2036Den 2480 16 1 := by decide +kernel
private theorem r2036G156 : Budget r2036Packed 2036 r2036Den 2496 16 1 := by decide +kernel
private theorem r2036G157 : Budget r2036Packed 2036 r2036Den 2512 16 1 := by decide +kernel
private theorem r2036G158 : Budget r2036Packed 2036 r2036Den 2528 16 1 := by decide +kernel
private theorem r2036G159 : Budget r2036Packed 2036 r2036Den 2544 16 1 := by decide +kernel
private theorem r2036G160 : Budget r2036Packed 2036 r2036Den 2560 16 1 := by decide +kernel
private theorem r2036G161 : Budget r2036Packed 2036 r2036Den 2576 16 1 := by decide +kernel
private theorem r2036G162 : Budget r2036Packed 2036 r2036Den 2592 16 1 := by decide +kernel
private theorem r2036G163 : Budget r2036Packed 2036 r2036Den 2608 16 1 := by decide +kernel
private theorem r2036G164 : Budget r2036Packed 2036 r2036Den 2624 16 1 := by decide +kernel
private theorem r2036G165 : Budget r2036Packed 2036 r2036Den 2640 16 1 := by decide +kernel
private theorem r2036G166 : Budget r2036Packed 2036 r2036Den 2656 16 1 := by decide +kernel
private theorem r2036G167 : Budget r2036Packed 2036 r2036Den 2672 16 1 := by decide +kernel
private theorem r2036G168 : Budget r2036Packed 2036 r2036Den 2688 16 1 := by decide +kernel
private theorem r2036G169 : Budget r2036Packed 2036 r2036Den 2704 4 0 := by decide +kernel
private theorem r2036S2304N32 : Budget r2036Packed 2036 r2036Den 2304 32 2 := @join r2036Packed 2036 r2036Den 2304 16 16 1 1 r2036G144 r2036G145
private theorem r2036S2336N32 : Budget r2036Packed 2036 r2036Den 2336 32 2 := @join r2036Packed 2036 r2036Den 2336 16 16 1 1 r2036G146 r2036G147
private theorem r2036S2368N32 : Budget r2036Packed 2036 r2036Den 2368 32 2 := @join r2036Packed 2036 r2036Den 2368 16 16 1 1 r2036G148 r2036G149
private theorem r2036S2400N32 : Budget r2036Packed 2036 r2036Den 2400 32 2 := @join r2036Packed 2036 r2036Den 2400 16 16 1 1 r2036G150 r2036G151
private theorem r2036S2432N32 : Budget r2036Packed 2036 r2036Den 2432 32 2 := @join r2036Packed 2036 r2036Den 2432 16 16 1 1 r2036G152 r2036G153
private theorem r2036S2464N32 : Budget r2036Packed 2036 r2036Den 2464 32 2 := @join r2036Packed 2036 r2036Den 2464 16 16 1 1 r2036G154 r2036G155
private theorem r2036S2496N32 : Budget r2036Packed 2036 r2036Den 2496 32 2 := @join r2036Packed 2036 r2036Den 2496 16 16 1 1 r2036G156 r2036G157
private theorem r2036S2528N32 : Budget r2036Packed 2036 r2036Den 2528 32 2 := @join r2036Packed 2036 r2036Den 2528 16 16 1 1 r2036G158 r2036G159
private theorem r2036S2560N32 : Budget r2036Packed 2036 r2036Den 2560 32 2 := @join r2036Packed 2036 r2036Den 2560 16 16 1 1 r2036G160 r2036G161
private theorem r2036S2592N32 : Budget r2036Packed 2036 r2036Den 2592 32 2 := @join r2036Packed 2036 r2036Den 2592 16 16 1 1 r2036G162 r2036G163
private theorem r2036S2624N32 : Budget r2036Packed 2036 r2036Den 2624 32 2 := @join r2036Packed 2036 r2036Den 2624 16 16 1 1 r2036G164 r2036G165
private theorem r2036S2656N32 : Budget r2036Packed 2036 r2036Den 2656 32 2 := @join r2036Packed 2036 r2036Den 2656 16 16 1 1 r2036G166 r2036G167
private theorem r2036S2688N20 : Budget r2036Packed 2036 r2036Den 2688 20 1 := @join r2036Packed 2036 r2036Den 2688 16 4 1 0 r2036G168 r2036G169
private theorem r2036S2304N64 : Budget r2036Packed 2036 r2036Den 2304 64 4 := @join r2036Packed 2036 r2036Den 2304 32 32 2 2 r2036S2304N32 r2036S2336N32
private theorem r2036S2368N64 : Budget r2036Packed 2036 r2036Den 2368 64 4 := @join r2036Packed 2036 r2036Den 2368 32 32 2 2 r2036S2368N32 r2036S2400N32
private theorem r2036S2432N64 : Budget r2036Packed 2036 r2036Den 2432 64 4 := @join r2036Packed 2036 r2036Den 2432 32 32 2 2 r2036S2432N32 r2036S2464N32
private theorem r2036S2496N64 : Budget r2036Packed 2036 r2036Den 2496 64 4 := @join r2036Packed 2036 r2036Den 2496 32 32 2 2 r2036S2496N32 r2036S2528N32
private theorem r2036S2560N64 : Budget r2036Packed 2036 r2036Den 2560 64 4 := @join r2036Packed 2036 r2036Den 2560 32 32 2 2 r2036S2560N32 r2036S2592N32
private theorem r2036S2624N64 : Budget r2036Packed 2036 r2036Den 2624 64 4 := @join r2036Packed 2036 r2036Den 2624 32 32 2 2 r2036S2624N32 r2036S2656N32
private theorem r2036S2304N128 : Budget r2036Packed 2036 r2036Den 2304 128 8 := @join r2036Packed 2036 r2036Den 2304 64 64 4 4 r2036S2304N64 r2036S2368N64
private theorem r2036S2432N128 : Budget r2036Packed 2036 r2036Den 2432 128 8 := @join r2036Packed 2036 r2036Den 2432 64 64 4 4 r2036S2432N64 r2036S2496N64
private theorem r2036S2560N128 : Budget r2036Packed 2036 r2036Den 2560 128 8 := @join r2036Packed 2036 r2036Den 2560 64 64 4 4 r2036S2560N64 r2036S2624N64
private theorem r2036S2304N256 : Budget r2036Packed 2036 r2036Den 2304 256 16 := @join r2036Packed 2036 r2036Den 2304 128 128 8 8 r2036S2304N128 r2036S2432N128
private theorem r2036S2560N148 : Budget r2036Packed 2036 r2036Den 2560 148 9 := @join r2036Packed 2036 r2036Den 2560 128 20 8 1 r2036S2560N128 r2036S2688N20
private theorem r2036S2304N404 : Budget r2036Packed 2036 r2036Den 2304 404 25 := @join r2036Packed 2036 r2036Den 2304 256 148 16 9 r2036S2304N256 r2036S2560N148
theorem r2036Part3 : Budget r2036Packed 2036 r2036Den 2304 404 25 := r2036S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
