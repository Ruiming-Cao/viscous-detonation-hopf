import Round2uBatch2182Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2182G144 : Budget r2182Packed 2182 r2182Den 2304 16 2 := by decide +kernel
private theorem r2182G145 : Budget r2182Packed 2182 r2182Den 2320 16 2 := by decide +kernel
private theorem r2182G146 : Budget r2182Packed 2182 r2182Den 2336 16 1 := by decide +kernel
private theorem r2182G147 : Budget r2182Packed 2182 r2182Den 2352 16 1 := by decide +kernel
private theorem r2182G148 : Budget r2182Packed 2182 r2182Den 2368 16 1 := by decide +kernel
private theorem r2182G149 : Budget r2182Packed 2182 r2182Den 2384 16 1 := by decide +kernel
private theorem r2182G150 : Budget r2182Packed 2182 r2182Den 2400 16 1 := by decide +kernel
private theorem r2182G151 : Budget r2182Packed 2182 r2182Den 2416 16 1 := by decide +kernel
private theorem r2182G152 : Budget r2182Packed 2182 r2182Den 2432 16 1 := by decide +kernel
private theorem r2182G153 : Budget r2182Packed 2182 r2182Den 2448 16 1 := by decide +kernel
private theorem r2182G154 : Budget r2182Packed 2182 r2182Den 2464 16 1 := by decide +kernel
private theorem r2182G155 : Budget r2182Packed 2182 r2182Den 2480 16 1 := by decide +kernel
private theorem r2182G156 : Budget r2182Packed 2182 r2182Den 2496 16 1 := by decide +kernel
private theorem r2182G157 : Budget r2182Packed 2182 r2182Den 2512 16 1 := by decide +kernel
private theorem r2182G158 : Budget r2182Packed 2182 r2182Den 2528 16 1 := by decide +kernel
private theorem r2182G159 : Budget r2182Packed 2182 r2182Den 2544 16 1 := by decide +kernel
private theorem r2182G160 : Budget r2182Packed 2182 r2182Den 2560 16 1 := by decide +kernel
private theorem r2182G161 : Budget r2182Packed 2182 r2182Den 2576 16 1 := by decide +kernel
private theorem r2182G162 : Budget r2182Packed 2182 r2182Den 2592 16 1 := by decide +kernel
private theorem r2182G163 : Budget r2182Packed 2182 r2182Den 2608 16 1 := by decide +kernel
private theorem r2182G164 : Budget r2182Packed 2182 r2182Den 2624 16 1 := by decide +kernel
private theorem r2182G165 : Budget r2182Packed 2182 r2182Den 2640 16 1 := by decide +kernel
private theorem r2182G166 : Budget r2182Packed 2182 r2182Den 2656 16 1 := by decide +kernel
private theorem r2182G167 : Budget r2182Packed 2182 r2182Den 2672 16 2 := by decide +kernel
private theorem r2182G168 : Budget r2182Packed 2182 r2182Den 2688 16 1 := by decide +kernel
private theorem r2182G169 : Budget r2182Packed 2182 r2182Den 2704 4 0 := by decide +kernel
private theorem r2182S2304N32 : Budget r2182Packed 2182 r2182Den 2304 32 4 := @join r2182Packed 2182 r2182Den 2304 16 16 2 2 r2182G144 r2182G145
private theorem r2182S2336N32 : Budget r2182Packed 2182 r2182Den 2336 32 2 := @join r2182Packed 2182 r2182Den 2336 16 16 1 1 r2182G146 r2182G147
private theorem r2182S2368N32 : Budget r2182Packed 2182 r2182Den 2368 32 2 := @join r2182Packed 2182 r2182Den 2368 16 16 1 1 r2182G148 r2182G149
private theorem r2182S2400N32 : Budget r2182Packed 2182 r2182Den 2400 32 2 := @join r2182Packed 2182 r2182Den 2400 16 16 1 1 r2182G150 r2182G151
private theorem r2182S2432N32 : Budget r2182Packed 2182 r2182Den 2432 32 2 := @join r2182Packed 2182 r2182Den 2432 16 16 1 1 r2182G152 r2182G153
private theorem r2182S2464N32 : Budget r2182Packed 2182 r2182Den 2464 32 2 := @join r2182Packed 2182 r2182Den 2464 16 16 1 1 r2182G154 r2182G155
private theorem r2182S2496N32 : Budget r2182Packed 2182 r2182Den 2496 32 2 := @join r2182Packed 2182 r2182Den 2496 16 16 1 1 r2182G156 r2182G157
private theorem r2182S2528N32 : Budget r2182Packed 2182 r2182Den 2528 32 2 := @join r2182Packed 2182 r2182Den 2528 16 16 1 1 r2182G158 r2182G159
private theorem r2182S2560N32 : Budget r2182Packed 2182 r2182Den 2560 32 2 := @join r2182Packed 2182 r2182Den 2560 16 16 1 1 r2182G160 r2182G161
private theorem r2182S2592N32 : Budget r2182Packed 2182 r2182Den 2592 32 2 := @join r2182Packed 2182 r2182Den 2592 16 16 1 1 r2182G162 r2182G163
private theorem r2182S2624N32 : Budget r2182Packed 2182 r2182Den 2624 32 2 := @join r2182Packed 2182 r2182Den 2624 16 16 1 1 r2182G164 r2182G165
private theorem r2182S2656N32 : Budget r2182Packed 2182 r2182Den 2656 32 3 := @join r2182Packed 2182 r2182Den 2656 16 16 1 2 r2182G166 r2182G167
private theorem r2182S2688N20 : Budget r2182Packed 2182 r2182Den 2688 20 1 := @join r2182Packed 2182 r2182Den 2688 16 4 1 0 r2182G168 r2182G169
private theorem r2182S2304N64 : Budget r2182Packed 2182 r2182Den 2304 64 6 := @join r2182Packed 2182 r2182Den 2304 32 32 4 2 r2182S2304N32 r2182S2336N32
private theorem r2182S2368N64 : Budget r2182Packed 2182 r2182Den 2368 64 4 := @join r2182Packed 2182 r2182Den 2368 32 32 2 2 r2182S2368N32 r2182S2400N32
private theorem r2182S2432N64 : Budget r2182Packed 2182 r2182Den 2432 64 4 := @join r2182Packed 2182 r2182Den 2432 32 32 2 2 r2182S2432N32 r2182S2464N32
private theorem r2182S2496N64 : Budget r2182Packed 2182 r2182Den 2496 64 4 := @join r2182Packed 2182 r2182Den 2496 32 32 2 2 r2182S2496N32 r2182S2528N32
private theorem r2182S2560N64 : Budget r2182Packed 2182 r2182Den 2560 64 4 := @join r2182Packed 2182 r2182Den 2560 32 32 2 2 r2182S2560N32 r2182S2592N32
private theorem r2182S2624N64 : Budget r2182Packed 2182 r2182Den 2624 64 5 := @join r2182Packed 2182 r2182Den 2624 32 32 2 3 r2182S2624N32 r2182S2656N32
private theorem r2182S2304N128 : Budget r2182Packed 2182 r2182Den 2304 128 10 := @join r2182Packed 2182 r2182Den 2304 64 64 6 4 r2182S2304N64 r2182S2368N64
private theorem r2182S2432N128 : Budget r2182Packed 2182 r2182Den 2432 128 8 := @join r2182Packed 2182 r2182Den 2432 64 64 4 4 r2182S2432N64 r2182S2496N64
private theorem r2182S2560N128 : Budget r2182Packed 2182 r2182Den 2560 128 9 := @join r2182Packed 2182 r2182Den 2560 64 64 4 5 r2182S2560N64 r2182S2624N64
private theorem r2182S2304N256 : Budget r2182Packed 2182 r2182Den 2304 256 18 := @join r2182Packed 2182 r2182Den 2304 128 128 10 8 r2182S2304N128 r2182S2432N128
private theorem r2182S2560N148 : Budget r2182Packed 2182 r2182Den 2560 148 10 := @join r2182Packed 2182 r2182Den 2560 128 20 9 1 r2182S2560N128 r2182S2688N20
private theorem r2182S2304N404 : Budget r2182Packed 2182 r2182Den 2304 404 28 := @join r2182Packed 2182 r2182Den 2304 256 148 18 10 r2182S2304N256 r2182S2560N148
theorem r2182Part3 : Budget r2182Packed 2182 r2182Den 2304 404 28 := r2182S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
